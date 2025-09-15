-- SPDX-FileCopyrightText: 2025 Michael Weimann <mail@michael-weimann.eu>
--
-- SPDX-License-Identifier: MIT

local help = require 'telescope-live-grep-args.help'

describe('help module', function()
  after_each(function()
    -- Clean up any open help windows after each test
    help.close_help()
  end)

  describe('basic functionality', function()
    it('can show help window', function()
      help.show_help()
      assert.is_true(help.is_help_open())
    end)

    it('can close help window', function()
      help.show_help()
      assert.is_true(help.is_help_open())

      help.close_help()
      assert.is_false(help.is_help_open())
    end)

    it('can toggle help window', function()
      -- First toggle should open
      help.toggle_help()
      assert.is_true(help.is_help_open())

      -- Second toggle should close
      help.toggle_help()
      assert.is_false(help.is_help_open())
    end)

    it('is_help_open returns false when no window exists', function()
      assert.is_false(help.is_help_open())
    end)
  end)

  describe('window content', function()
    it('creates window with help content', function()
      help.show_help()

      -- We can't easily test the exact content in headless mode,
      -- but we can ensure the window was created successfully
      assert.is_true(help.is_help_open())
    end)
  end)
end)
