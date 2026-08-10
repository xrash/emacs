;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipes
(add-to-list 'treesit-language-source-alist
             '(markdown "https://github.com/tree-sitter-grammars/tree-sitter-markdown"
                        "split_parser" "tree-sitter-markdown/src"))

(add-to-list 'treesit-language-source-alist
             '(markdown-inline "https://github.com/tree-sitter-grammars/tree-sitter-markdown"
                               "split_parser" "tree-sitter-markdown-inline/src"))

;; markdown mode, will have native markdown-ts-mode in emacs 31
(use-package md-ts-mode
  :ensure t
  :defer t)

;; associate the suffix with the major mode
(add-to-list 'auto-mode-alist '("\\.md\\'"  . md-ts-mode))
