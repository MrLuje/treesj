local tu = require('tests.utils')

local PATH = './tests/sample/index.fs'
local LANG = 'fsharp'
local MODE = 'join'

local data = {
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "list_expression", preset default',
    cursor = { 6, 2 },
    expected = { 1, 2 },
    result = { 4, 5 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "array_expression", preset default',
    cursor = { 16, 2 },
    expected = { 11, 12 },
    result = { 14, 15 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "brace_expression", preset default',
    cursor = { 26, 4 },
    expected = { 21, 22 },
    result = { 24, 25 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "anon_record_expression", preset default',
    cursor = { 36, 4 },
    expected = { 31, 32 },
    result = { 34, 35 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "record_type_defn", preset default',
    cursor = { 45, 4 },
    expected = { 40, 41 },
    result = { 43, 44 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "paren_expression", preset default',
    cursor = { 54, 2 },
    expected = { 49, 50 },
    result = { 52, 53 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "application_expression", preset default',
    cursor = { 64, 2 },
    expected = { 59, 60 },
    result = { 62, 63 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "generic_type", preset default',
    cursor = { 74, 2 },
    expected = { 69, 70 },
    result = { 72, 73 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "list_pattern", preset default',
    cursor = { 88, 4 },
    expected = { 80, 81 },
    result = { 86, 87 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "array_pattern", preset default',
    cursor = { 104, 4 },
    expected = { 96, 97 },
    result = { 102, 103 },
  },
  {
    path = PATH,
    mode = MODE,
    lang = LANG,
    desc = 'lang "%s", node "record_pattern", preset default',
    cursor = { 119, 4 },
    expected = { 112, 113 },
    result = { 117, 118 },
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
