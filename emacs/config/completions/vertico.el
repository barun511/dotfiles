;; -*- lexical-binding: t; -*-
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode))

(use-package vertico-posframe
  :ensure t
  :after (vertico)
  :init
  (vertico-posframe-mode))
