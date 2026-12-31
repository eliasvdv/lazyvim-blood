# lazyvim-blood

[Blood](https://github.com/anomalyco/blood) language support for [LazyVim](https://www.lazyvim.org), like its built-in `lang.*` extras.

This is an unofficial community plugin, not made by the Blood or LazyVim projects.

## Install

You need LazyVim, a C compiler and the `tree-sitter` CLI (to build the parser), and [`blood`](https://blood-lang.org) on your `PATH` (for the language server). Tested with Neovim 0.12.

In `lua/config/lazy.lua`, add the line after LazyVim's own import and before your plugins:

```lua
spec = {
  { "LazyVim/LazyVim", import = "lazyvim.plugins" },
  { "eliasvdv/lazyvim-blood", import = "blood.lazyvim" },
  { import = "plugins" },
},
```

Restart Neovim. The parser installs itself the first time.

## What you get

- Tree-sitter highlighting and folds
- Indentation and `//` comment toggling
- `blood lsp`: diagnostics, hover, go to definition, symbols
- A red blood drop icon for `.blood` files

## Limits

- `blood lsp` needs a project, so a lone `.blood` file without a `package.blood` or `workspace.blood` above it gets no diagnostics. `blood new NAME` creates a project.
- `blood lsp` doesn't support completion, rename, references or formatting yet.
- Blood is pre-alpha and its syntax still changes. The parser revision is pinned in `lua/blood/lazyvim.lua` to match the queries here, which are from Blood v0.0.28.

## Credits

`ftdetect/`, `ftplugin/`, `indent/`, `queries/` and `lua/blood/indent.lua` are copied unchanged from [`editors/nvim`](https://github.com/anomalyco/blood/tree/v0.0.28/editors/nvim) in the Blood repository. The parser is [tree-sitter-blood](https://github.com/anomalyco/tree-sitter-blood).

MIT licensed, see [LICENSE](LICENSE).
