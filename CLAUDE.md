# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is telescope-live-grep-args.nvim, a Neovim extension for telescope.nvim that enables passing arguments to grep commands (primarily ripgrep). It's written in Lua and follows standard Neovim plugin conventions.

## Development Commands

### Testing
- `make test` - Run all tests using plenary.nvim test runner
  - Requires plenary.nvim to be cloned as a sibling directory
  - Uses headless Neovim with minimal configuration in `scripts/minimal_init.vim`

### Linting and Formatting
- `make lint` - Run both luacheck and stylua checks
- `make lint:luacheck` - Run luacheck for code quality
- `make lint:stylua` - Check code formatting with stylua
- `luacheck .` - Manual luacheck execution
- `stylua --check .` - Manual stylua format check
- `stylua .` - Auto-format code with stylua

### Code Style Standards
- 120 character line limit
- 2-space indentation
- Double quotes preferred for strings
- Unix line endings
- Requires formatted with `sort_requires.enabled = true`

## Architecture Overview

### Core Components

1. **Main Extension** (`lua/telescope/_extensions/live_grep_args.lua`)
   - Entry point that registers the telescope extension
   - Handles configuration merging and theme application
   - Creates telescope picker with dynamic command generation
   - Manages mappings and additional arguments

2. **Prompt Parser** (`lua/telescope-live-grep-args/prompt_parser.lua`)
   - Parses user input into grep arguments and search terms
   - Handles quoted strings, escaped characters, and auto-quoting
   - Core logic for interpreting complex search patterns like `"foo bar" --iglob **/test/**`

3. **Actions Module** (`lua/telescope-live-grep-args/actions/`)
   - `init.lua` - Main actions interface
   - `quote_prompt.lua` - Action to quote current prompt and add suffixes
   - Provides mappable functions for common workflows

4. **Shortcuts Module** (`lua/telescope-live-grep-args/shortcuts.lua`)
   - Pre-built functions for common search patterns
   - Includes word under cursor, visual selection variants
   - Both current buffer and project-wide versions

5. **Helpers Module** (`lua/telescope-live-grep-args/helpers.lua`)
   - Utility functions shared across modules

### Key Design Patterns

- **Dynamic Command Generation**: Commands are built on-the-fly based on parsed user input
- **Extension Architecture**: Follows telescope.nvim's extension pattern with setup/exports
- **Configurable Auto-quoting**: Automatically treats simple input as single arguments unless they start with quotes or dashes
- **Flexible Argument Passing**: Supports both static and dynamic additional arguments via functions or tables

### Testing Structure

- Tests located in `tests/specs/`
- Primary focus on `prompt_parser_spec.lua` testing argument parsing logic
- Uses plenary.nvim's testing framework
- Tests cover both auto-quoting enabled/disabled scenarios

### Configuration Integration

- Extends telescope.nvim's built-in `live_grep` functionality
- Accepts all standard telescope options plus extension-specific ones
- Supports theme integration and custom mappings
- Respects telescope's `vimgrep_arguments` configuration

## Development Notes

- The plugin requires telescope.nvim as a dependency
- Designed for ripgrep primarily but should work with other grep-compatible tools
- Uses vim.tbl_* functions for table operations following Neovim conventions
- Follows SPDX licensing headers (MIT license)
