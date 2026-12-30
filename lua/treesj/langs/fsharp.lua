local lang_utils = require('treesj.langs.utils')

local if_penultimate = lang_utils.helpers.if_penultimate

---Flatten right-recursive F# `tuple_expression` nodes into `tsj`'s direct children.
---@param tsj TreeSJ
local function flatten_tuple(tsj)
  local children = {}
  local function collect(node)
    for child in node:iter_children() do
      if child:type() == 'tuple_expression' then
        collect(child)
      else
        child._parent = tsj
        table.insert(children, child)
      end
    end
  end
  collect(tsj)
  tsj:update_children(children)
end

local semi_list_preset = lang_utils.set_preset_for_list({
  both = {
    separator = ';',
    last_separator = false,
  },
  split = {
    separator = '',
    format_tree = function(tsj)
      tsj:remove_child(';')
    end,
  },
  join = {
    space_in_brackets = true,
    force_insert = ';',
    no_insert_if = { if_penultimate },
  },
})

local hidden_semi_list_preset = lang_utils.set_preset_for_list({
  both = {
    separator = '',
    last_separator = false,
  },
  join = {
    space_in_brackets = true,
    force_insert = ';',
    no_insert_if = { if_penultimate },
  },
})

local hidden_semi_non_bracket_preset = lang_utils.set_preset_for_non_bracket({
  both = {
    separator = '',
    last_separator = false,
  },
  join = {
    space_in_brackets = true,
    force_insert = ';',
    no_insert_if = { if_penultimate },
  },
})

local tuple_container_preset = lang_utils.set_preset_for_args({
  both = {
    format_tree = flatten_tuple,
  },
  join = {
    space_in_brackets = false,
  },
})

return {
  list_expression = semi_list_preset,
  array_expression = semi_list_preset,

  brace_expression = {
    target_nodes = { 'field_initializers' },
  },
  anon_record_expression = {
    target_nodes = { 'field_initializers' },
  },
  field_initializers = lang_utils.merge_preset(
    hidden_semi_non_bracket_preset,
    {
      both = {
        enable = function(tsn)
          local parent = tsn:parent()
          return parent ~= nil and parent:type() ~= 'with_field_expression'
        end,
      },
    }
  ),

  record_type_defn = {
    target_nodes = { 'record_fields' },
  },
  record_fields = hidden_semi_non_bracket_preset,

  list_pattern = hidden_semi_list_preset,
  array_pattern = hidden_semi_list_preset,
  record_pattern = hidden_semi_list_preset,

  paren_expression = lang_utils.merge_preset(tuple_container_preset, {
    both = {
      enable = function(tsn)
        for child in tsn:iter_children() do
          if child:type() == 'tuple_expression' then
            return true
          end
        end
        return false
      end,
    },
  }),
  application_expression = lang_utils.merge_preset(tuple_container_preset, {
    both = {
      shrink_node = { from = '(', to = ')' },
      enable = function(tsn)
        local has_open = false
        local has_tuple = false
        for child in tsn:iter_children() do
          local t = child:type()
          if t == '(' then
            has_open = true
          elseif t == 'tuple_expression' then
            has_tuple = true
          end
        end
        return has_open and has_tuple
      end,
    },
  }),

  generic_type = {
    target_nodes = { 'type_attributes' },
  },
  type_attributes = lang_utils.set_preset_for_non_bracket({
    both = {
      separator = ',',
      last_separator = false,
    },
    join = {
      space_in_brackets = false,
    },
  }),
}
