;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(yaml
               "https://github.com/tree-sitter-grammars/tree-sitter-yaml"
               "master"
               "src"))

;; associate the suffix with the major mode
(add-to-list 'auto-mode-alist '("\\.ya?ml\\'" . yaml-ts-mode))
