;;; -*- lexical-binding: t -*-
(require 'package)

;; add other repositories to packages archives list
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; :defer t loads a package on first use instead of at startup

;; eglot is the lsp client
;; loaded at startup, deferred it makes the first lsp file slow to open
(use-package eglot
  :ensure t)

;; eglot renders lsp hover docs with gfm-view-mode from this package
;; without it the echo area shows the raw ```typescript fence instead of the type
(use-package markdown-mode
  :ensure t
  :defer t)

;; completion ui
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 1)
  (corfu-auto-delay 0.1))

;; formatter on save, each language picks its formatter in src/languages/
(use-package apheleia
  :ensure t)
