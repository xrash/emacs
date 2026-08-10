;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(rust
               "https://github.com/tree-sitter/tree-sitter-rust"
               "master"
               "src"))

;; Cargo.toml marks the project root
(add-to-list 'my-project-root-markers "Cargo.toml")

;; lsp
(add-hook 'rust-ts-mode-hook #'eglot-ensure)

;; associate the suffix with the major mode
(add-to-list 'auto-mode-alist '("\\.rs\\'"  . rust-ts-mode))

;; rustfmt on save, apheleia already maps rust-ts-mode to rustfmt
(add-hook 'rust-ts-mode-hook #'apheleia-mode)
