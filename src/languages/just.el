;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipe
(add-to-list 'treesit-language-source-alist
             '(just
               "https://github.com/casey/tree-sitter-just"
               "main"
               "src"))

;; just major mode, its autoloads associate justfile, .justfile and Justfile
(use-package just-ts-mode
  :ensure t
  :defer t)

;; lsp
(add-hook 'just-ts-mode-hook #'eglot-ensure)

;; eglot knows no just server, point it at just-lsp
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs '(just-ts-mode . ("just-lsp"))))

;; associate the module suffix with the major mode, mod foo loads foo.just
(add-to-list 'auto-mode-alist '("\\.just\\'" . just-ts-mode))

;; just --fmt on save, apheleia knows no just formatter so teach it one
(setf (alist-get 'just apheleia-formatters)
      '("just" "--fmt" "--quiet" "--justfile" inplace))
(setf (alist-get 'just-ts-mode apheleia-mode-alist) 'just)
(add-hook 'just-ts-mode-hook #'apheleia-mode)
