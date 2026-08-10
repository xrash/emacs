;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(go
               "https://github.com/tree-sitter/tree-sitter-go"
               "master"
               "src"))

;; go.mod marks the project root
(add-to-list 'my-project-root-markers "go.mod")

;; lsp
(add-hook 'go-ts-mode-hook #'eglot-ensure)

;; associate the suffix with the major mode
(add-to-list 'auto-mode-alist '("\\.go\\'"  . go-ts-mode))

;; go indents with real tabs, display them 4 columns wide instead of 8
(add-hook 'go-ts-mode-hook (lambda () (setq-local tab-width 4)))

;; one indent step is one tab, default is 8 columns which is two tabs at this width
(setq go-ts-indent-offset 4)

;; gofmt on save, apheleia already maps go-ts-mode to gofmt
(add-hook 'go-ts-mode-hook #'apheleia-mode)
