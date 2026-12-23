# Simsalavim

A Neovim configuration built on [LazyVim](https://www.lazyvim.org), tuned for Ruby on Rails and web work.

## What you get

- LazyVim defaults with the [Catppuccin](https://github.com/catppuccin/nvim) Mocha colorscheme
- Ruby: `ruby-lsp`, RuboCop formatting, ERB tooling, RSpec through [neotest](https://github.com/nvim-neotest/neotest) (`bundle exec rspec`)
- JSON, Markdown and Tailwind CSS support, Prettier formatting
- GitHub Copilot through Neovim's native inline completion, and Copilot Chat
- [Harper](https://writewithharper.com) grammar checking
- `mini.surround` and `dial.nvim`

It also differs from stock LazyVim in a few opinionated ways:

- the system clipboard is not synced with yanks (use the `"+` register)
- the mouse is disabled
- the `s` key keeps its Vim meaning (flash.nvim does not take it over)
- format on save is off for `*.text.erb` and Slidev `slides.md` files

## Requirements

- macOS or Linux
- Neovim >= 0.12
- Git >= 2.19
- a C compiler and `tree-sitter-cli` (for Treesitter parsers)
- `ripgrep`, `fd`, `fzf`, `lazygit`
- Node.js (for Copilot)
- a [Nerd Font](https://www.nerdfonts.com) in your terminal (optional, for icons)

`bootstrap` installs all of these but the compiler and the font when [Homebrew](https://brew.sh) is available.

## Install

```sh
git clone https://github.com/filippoliverani/simsalavim.git ~/.simsalavim
~/.simsalavim/bootstrap
nvim
```

`bootstrap` links `~/.simsalavim/nvim` to `~/.config/nvim` (or `$XDG_CONFIG_HOME/nvim`).
An existing config is moved to `nvim.backup.<timestamp>` next to it, never deleted.
Set `SIMSALAVIM_PATH` to clone somewhere else.

The first `nvim` run installs the plugins at the versions pinned in `nvim/lazy-lock.json`, then Mason installs the language servers and formatters.
Run `:LspCopilotSignIn` once to sign in to Copilot, and `:checkhealth` if something looks off.

To try it without touching your current config:

```sh
git clone https://github.com/filippoliverani/simsalavim.git ~/.simsalavim
ln -s ~/.simsalavim/nvim ~/.config/simsalavim
NVIM_APPNAME=simsalavim nvim
```

## Update

```sh
~/.simsalavim/bootstrap
```

Then `:Lazy restore` inside Neovim to match the pinned plugin versions, or `:Lazy update` to move ahead of them.

## Customize

Fork the repository and point `REPO_URL` in `bootstrap` to your fork.

| Path                           | Holds                                         |
| ------------------------------ | --------------------------------------------- |
| `nvim/lua/config/options.lua`  | Vim options and LazyVim globals               |
| `nvim/lua/config/keymaps.lua`  | keymaps                                       |
| `nvim/lua/config/autocmds.lua` | autocommands                                  |
| `nvim/lua/plugins/*.lua`       | plugin specs, one file per plugin or concern  |
| `nvim/lazyvim.json`            | enabled LazyVim extras (manage with `:LazyExtras`) |

Drop the Copilot extras from `nvim/lazyvim.json` if you don't use Copilot.

## Uninstall

```sh
rm ~/.config/nvim
rm -rf ~/.simsalavim ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
```

## Contributing

Issues and pull requests are welcome. Before opening a pull request, run what CI runs:

```sh
stylua --check nvim
shellcheck bootstrap
```

## License

[MIT](LICENSE). The files under `nvim/` started from the [LazyVim starter](https://github.com/LazyVim/starter), licensed under [Apache 2.0](nvim/LICENSE).
