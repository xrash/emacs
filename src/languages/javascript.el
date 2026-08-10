;;; -*- lexical-binding: t -*-
;; package.json marks the project root
(add-to-list 'my-project-root-markers "package.json")

;; js-mode and js-ts-mode indent via this, default is 4
(setq js-indent-level 2)

;; oxfmt on save, the formatter itself is in src/oxfmt.el
(dolist (mode '(js-mode js-ts-mode js-jsx-mode))
  (setf (alist-get mode apheleia-mode-alist) 'oxfmt)
  (add-hook (intern (format "%s-hook" mode)) #'apheleia-mode))
