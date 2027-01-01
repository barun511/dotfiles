;; -*- lexical-binding: t; -*-
(setq custom-file (locate-user-emacs-file "config/custom.el"))
(load custom-file :no-error-if-file-is-missing)

(require 'package)
(package-initialize)

(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)

(set-frame-font "FiraCode Nerd Font" nil t)

;; I should configure this to run at a somewhat regular cadence.
;; (package-refresh-contents)

;; File specific loading things.
(load "~/.emacs.d/config/keymappings/general.el")

(load "~/.emacs.d/config/evil.el")

(load "~/.emacs.d/config/completions/vertico.el")
(load "~/.emacs.d/config/completions/corfu.el")

(load "~/.emacs.d/config/file-navigation/treemacs.el")
(load "~/.emacs.d/config/keymappings/treemacs.el")


;; Things below here are candidates to be moved into their own file.
(use-package modus-themes
  :ensure t
  :config
  (load-theme 'modus-vivendi-tinted :no-confirm-loading))






