# My emacs configuration

Clone this repository to `~/emacs` and then make a symlink to `~/.emacs.d`:

```
$ git clone git@github.com:xrash/emacs.git
$ ln -s ~/emacs ~/.emacs.d
```

Emacs will load `~/.emacs.d/early-init.el`, then `~/.emacs.d/init.el`, and that will load everything else.

Each language has its own file in `src/languages/`. To disable a language, comment out its `load` line in `init.el`.

## Install

```
$ npm install -g typescript
$ go install golang.org/x/tools/gopls@latest
$ rustup component add rust-analyzer
$ sudo pacman -S odin ols odinfmt just just-lsp
$ emacs
M-: (mapc #'treesit-install-language-grammar '(typescript tsx go markdown markdown-inline json bash rust odin yaml just))
```

- The first `emacs` start installs the packages from GNU ELPA and MELPA.
- `M-:` builds the tree-sitter grammars, it needs `git` and a C compiler.
- `gopls` lands in `~/go/bin`, which must be on the PATH.
- TypeScript uses the language server built into TypeScript 7's `tsc`: the project's `node_modules/.bin/tsc` first, the global one otherwise.

## How it works

Each file type opens in its own major mode:

- **TypeScript**: `typescript-ts-mode` for `.ts`, `tsx-ts-mode` for `.tsx`. Language server `tsc --lsp`, formatter `oxfmt`.
- **JavaScript**: `js-mode` for `.js`, `js-jsx-mode` for `.jsx`. Indent of 2 spaces, formatter `oxfmt`, no language server.
- **Go**: `go-ts-mode` for `.go`. Language server `gopls`, formatter `gofmt`, tabs shown 4 columns wide.
- **Rust**: `rust-ts-mode` for `.rs`. Language server `rust-analyzer`, formatter `rustfmt`.
- **Odin**: `odin-ts-mode` for `.odin`. Language server `ols`, formatter `odinfmt`, tabs shown 4 columns wide.
- **Markdown**: `md-ts-mode` for `.md`. Highlighting only.
- **YAML**: `yaml-ts-mode` for `.yml` and `.yaml`. Highlighting only.
- **JSON**: `js-json-mode` for `.json`. Indent of 2 spaces.
- **Just**: `just-ts-mode` for `justfile`, `.justfile`, `Justfile` and `.just` modules. Language server `just-lsp`, formatter `just --fmt`.

These minor modes do the rest:

- **eglot**: the LSP client. It starts the language server named above, one per project, and gives completion, go to definition (`M-.`), flymake and eldoc. The project root is the nearest folder with `.git`, `go.mod`, `Cargo.toml`, `package.json` or `ols.json`.
- **flymake**: shows the language server's errors and warnings in the buffer. `C-c !` lists all of them.
- **eldoc**: shows the type or signature at point in the echo area. `C-c .` opens the full docs in a buffer.
- **corfu**: the completion popup, on in every buffer. It opens by itself after 1 character and 0.1 seconds.
- **apheleia**: runs the formatter named above on save. `oxfmt` runs only when the project has `node_modules/.bin/oxfmt`, otherwise nothing is formatted.
- **windmove**: `Alt` + arrow keys move to the window in that direction.
- **column-number-mode**: the mode line shows the column next to the line number.
