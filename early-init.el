;;; -*- lexical-binding: t -*-
;; no garbage collection while starting up, back to the default once started
(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold 800000)))
