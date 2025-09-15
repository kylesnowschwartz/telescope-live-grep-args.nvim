-- SPDX-FileCopyrightText: 2025 Michael Weimann <mail@michael-weimann.eu>
--
-- SPDX-License-Identifier: MIT

local help = require("telescope-live-grep-args.help")

-- Return a function that telescope can call
return function()
  return function(prompt_bufnr)
    help.toggle_help()
  end
end
