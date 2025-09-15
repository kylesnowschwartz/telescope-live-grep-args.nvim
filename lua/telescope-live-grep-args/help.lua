-- SPDX-FileCopyrightText: 2025 Michael Weimann <mail@michael-weimann.eu>
--
-- SPDX-License-Identifier: MIT

local M = {}

-- Track state
local help_win = nil
local help_buf = nil

-- Simple help content
local help_content = [[
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                             TELESCOPE LIVE GREP ARGS HELP                           │
└─────────────────────────────────────────────────────────────────────────────────────┘

🔍 QUICK START
  foo bar               Search for "foo bar" (auto-quoted)
  "foo bar" baz         Search for "foo bar" in directory "baz"
  --no-ignore foo       Search for "foo" ignoring ignore files
  "foo" --iglob **/test/**  Search for "foo" in any "test" directory

📝 AUTO-QUOTING BEHAVIOR
  • Simple terms without quotes/dashes are treated as single arguments
  • Disable with: auto_quoting = false in config
  • Override by starting with quotes (", ') or dashes (-)

🚩 COMMON FLAGS
  -i, --ignore-case     Case insensitive search
  -w, --word-regexp     Match whole words only
  -v, --invert-match    Show non-matching lines
  -F, --fixed-strings   Treat pattern as literal string (not regex)
  -S, --smart-case      Case insensitive unless pattern has uppercase
  -x, --line-regexp     Match entire line
  --no-ignore           Don't respect .gitignore, .ignore files
  --hidden              Search hidden files/directories

📁 FILE FILTERING
  -g GLOB               Include files matching glob pattern
  -g '!GLOB'            Exclude files matching glob pattern
  -t TYPE               Search only files of TYPE (js, py, rust, etc.)
  -T TYPE               Exclude files of TYPE
  --type-list           Show all available file types

  Examples:
  "search term" -g '*.js'           Only JavaScript files
  "search term" -g '!**/node_modules/**'  Exclude node_modules
  "search term" -tjava              Only Java files
  "search term" -Ttest              Exclude test files

🔍 CONTEXT OPTIONS
  -A NUM, --after-context NUM       Show NUM lines after match
  -B NUM, --before-context NUM      Show NUM lines before match
  -C NUM, --context NUM             Show NUM lines before and after match

  Examples:
  "error" -A3           Show 3 lines after each match
  "function" -B2 -A2    Show 2 lines before and after each match
  "TODO" -C5            Show 5 lines of context around each match

🎯 ADVANCED PATTERNS
  \b                    Word boundary
  ^                     Start of line
  $                     End of line
  .                     Any character
  .*                    Any characters (greedy)
  \d                    Any digit
  \w                    Word character
  [abc]                 Character class

  Examples:
  "\bfoo\b"             Match "foo" as whole word
  "^function"           Lines starting with "function"
  "console\.log"        Literal "console.log" (escape the dot)

⚡ TELESCOPE-SPECIFIC SHORTCUTS
  <C-k>                 Quote current prompt
  ?                     Toggle this help (configurable)

💡 PRACTICAL EXAMPLES
  "TODO"                            Find all TODOs
  "function.*async" -tjson         Find async functions, JS/TS only
  "import.*from" -g '*.{js,ts}'    Find ES6 imports
  "console.log" -g '!**/dist/**'   Find console.log, exclude dist
  "\berror\b" -i -A3               Case-insensitive "error" + 3 lines
  "class.*Test" --hidden           Find test classes, include hidden files

🔄 COMBINING OPTIONS
  You can combine multiple flags: "search" -i -w -A2 -g '*.py' --hidden

📚 MORE INFORMATION
  • Full ripgrep guide: https://github.com/BurntSushi/ripgrep/blob/master/GUIDE.md
  • Press ? to toggle this help
  • Press <Esc> or q to close and return to search

]]

function M.show_help()
  -- Create buffer
  help_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(help_buf, 0, -1, false, vim.split(help_content, "\n"))
  vim.api.nvim_buf_set_option(help_buf, "modifiable", false)
  vim.api.nvim_buf_set_option(help_buf, "buftype", "nofile")
  vim.api.nvim_buf_set_option(help_buf, "filetype", "telescope-help")

  -- Calculate window size and position
  local width = math.floor(vim.o.columns * 0.4)
  local height = math.floor(vim.o.lines * 0.9)
  local row = math.floor(vim.o.lines * 0.05)
  local col = math.floor(vim.o.columns * 0.6)

  -- Open floating window without taking focus to keep telescope open
  help_win = vim.api.nvim_open_win(help_buf, false, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    border = "rounded",
    title = " Ripgrep Help ",
    title_pos = "center",
    style = "minimal",
  })

  vim.api.nvim_win_set_option(help_win, "wrap", true)
  vim.api.nvim_win_set_option(help_win, "cursorline", true)

  -- Set up simple keymaps to close
  local close_and_return = function()
    M.close_help()
  end

  vim.keymap.set("n", "q", close_and_return, { buffer = help_buf, silent = true })
  vim.keymap.set("n", "<Esc>", close_and_return, { buffer = help_buf, silent = true })
  vim.keymap.set("n", "?", close_and_return, { buffer = help_buf, silent = true })
end

function M.close_help()
  if help_win and vim.api.nvim_win_is_valid(help_win) then
    vim.api.nvim_win_close(help_win, true)
  end
  if help_buf and vim.api.nvim_buf_is_valid(help_buf) then
    vim.api.nvim_buf_delete(help_buf, { force = true })
  end

  help_win = nil
  help_buf = nil
end

function M.toggle_help()
  if help_win and vim.api.nvim_win_is_valid(help_win) then
    M.close_help()
  else
    M.show_help()
  end
end

function M.is_help_open()
  return help_win ~= nil and vim.api.nvim_win_is_valid(help_win)
end

return M
