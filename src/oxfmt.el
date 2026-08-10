;;; -*- lexical-binding: t -*-
;; oxfmt for apheleia, used by typescript and javascript

;; the oxfmt installed in the project, if any
(defun oxfmt-project-program ()
  (when-let* ((root (locate-dominating-file default-directory "node_modules/.bin/oxfmt")))
    (expand-file-name "node_modules/.bin/oxfmt" root)))

;; without a project oxfmt, format nothing
(defun oxfmt-skip-p ()
  (and (eq (alist-get major-mode apheleia-mode-alist) 'oxfmt)
       (not (oxfmt-project-program))))

(setf (alist-get 'oxfmt apheleia-formatters)
      '((oxfmt-project-program) "--stdin-filepath" filepath))
(add-to-list 'apheleia-skip-functions #'oxfmt-skip-p)
