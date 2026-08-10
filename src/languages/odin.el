;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(odin
               "https://github.com/tree-sitter-grammars/tree-sitter-odin"
               "master"
               "src"))

;; odin major mode, not on melpa so it is installed straight from github
;; package-vc clones through vc-git, which disable-clutter turns off
(let ((vc-handled-backends '(Git)))
  (use-package odin-ts-mode
    :vc (:url "https://github.com/Sampie159/odin-ts-mode" :rev :newest)
    :defer t))

;; ols.json marks the project root
(add-to-list 'my-project-root-markers "ols.json")

;; lsp
(add-hook 'odin-ts-mode-hook #'eglot-ensure)

;; associate the suffix with the major mode
(add-to-list 'auto-mode-alist '("\\.odin\\'" . odin-ts-mode))

;; odin indents with real tabs like go, display them 4 columns wide
(add-hook 'odin-ts-mode-hook (lambda () (setq-local tab-width 4)))

;; odinfmt on save, apheleia knows no odinfmt so teach it one
(setf (alist-get 'odinfmt apheleia-formatters) '("odinfmt" "-stdin"))
(setf (alist-get 'odin-ts-mode apheleia-mode-alist) 'odinfmt)
(add-hook 'odin-ts-mode-hook #'apheleia-mode)
