;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(json
               "https://github.com/tree-sitter/tree-sitter-json"
               "master"
               "src"))

;; js-json-mode indents via this, default is 4
(setq js-indent-level 2)
