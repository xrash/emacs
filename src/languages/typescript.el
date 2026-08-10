;;; -*- lexical-binding: t -*-
;; tree sitter grammar recipes
(add-to-list 'treesit-language-source-alist
             '(typescript
               "https://github.com/tree-sitter/tree-sitter-typescript"
               "master"
               "typescript/src"))

(add-to-list 'treesit-language-source-alist
             '(tsx
               "https://github.com/tree-sitter/tree-sitter-typescript"
               "master"
               "tsx/src"))

;; package.json marks the project root
(add-to-list 'my-project-root-markers "package.json")

;; lsp
(add-hook 'typescript-ts-mode-hook #'eglot-ensure)
(add-hook 'tsx-ts-mode-hook #'eglot-ensure)

;; associate suffixes with the major modes
(add-to-list 'auto-mode-alist '("\\.ts\\'"  . typescript-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))

;; oxfmt on save, the formatter itself is in src/oxfmt.el
(dolist (mode '(typescript-ts-mode tsx-ts-mode))
  (setf (alist-get mode apheleia-mode-alist) 'oxfmt)
  (add-hook (intern (format "%s-hook" mode)) #'apheleia-mode))

;; typescript 7 ships no tsserver.js, so typescript-language-server
;; cannot start; use the lsp built into ts 7's own tsc instead

(defun tsgo-lsp-contact (&rest _)
  (let* ((root (locate-dominating-file default-directory
				       "node_modules/.bin/tsc"))
         (tsc (if root (expand-file-name
			"node_modules/.bin/tsc" root) "tsc")))
    (list tsc "--lsp" "--stdio")))

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(((typescript-ts-mode :language-id
				      "typescript")
                  (tsx-ts-mode :language-id
			       "typescriptreact"))
                 . tsgo-lsp-contact))

  ;; tsgo registers workspace/didChangeConfiguration dynamically even
  ;; though eglot declines it, so eglot warns on every connect; accept
  ;; the registration as a no-op
  (cl-defmethod eglot-register-capability
    (_server (_method (eql workspace/didChangeConfiguration)) _id &rest _)
    nil))
