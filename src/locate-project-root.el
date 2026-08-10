;;; -*- lexical-binding: t -*-
;; files that mark a project root, each language adds its own in src/languages/
(defvar my-project-root-markers '(".git"))

(defun my-project-try-root (dir)
  (when-let ((root
              (locate-dominating-file
               dir
               (lambda (dir)
                 (seq-some (lambda (marker)
                             (file-exists-p (expand-file-name marker dir)))
                           my-project-root-markers)))))
    (cons 'transient root)))

(add-hook 'project-find-functions #'my-project-try-root)
