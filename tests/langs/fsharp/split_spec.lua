local tu = require('tests.utils')

local PATH = './tests/sample/index.fs'
local LANG = 'fsharp'
local MODE = 'split'

local data = {
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "list_expression", preset default',
    cursor = { 2, 15 },
    expected = { 4, 9 },
    result = { 1, 6 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "array_expression", preset default',
    cursor = { 12, 15 },
    expected = { 14, 19 },
    result = { 11, 16 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "brace_expression", preset default',
    cursor = { 22, 15 },
    expected = { 24, 29 },
    result = { 21, 26 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "anon_record_expression", preset default',
    cursor = { 32, 17 },
    expected = { 34, 38 },
    result = { 31, 35 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "record_type_defn", preset default',
    cursor = { 41, 18 },
    expected = { 43, 47 },
    result = { 40, 44 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "paren_expression", preset default',
    cursor = { 50, 14 },
    expected = { 52, 57 },
    result = { 49, 54 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "application_expression", preset default',
    cursor = { 60, 17 },
    expected = { 62, 67 },
    result = { 59, 64 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "generic_type", preset default',
    cursor = { 70, 16 },
    expected = { 72, 76 },
    result = { 69, 73 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "list_pattern", preset default',
    cursor = { 81, 8 },
    expected = { 86, 91 },
    result = { 80, 85 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "array_pattern", preset default',
    cursor = { 97, 9 },
    expected = { 102, 107 },
    result = { 96, 101 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "record_pattern", preset default',
    cursor = { 113, 8 },
    expected = { 117, 121 },
    result = { 112, 116 },
  },
}

local treesj = require('treesj')
local opts = {}
treesj.setup(opts)

describe('TreeSJ ' .. MODE:upper() .. ':', function()
  for _, value in ipairs(data) do
    tu._test_format(value, treesj)
  end
end)
