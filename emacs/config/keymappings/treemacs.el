;; -*- lexical-binding: t; -*-

;; pointless now, keeping around as vibes.
(defun toggle-or-open-treemacs ()
  (interactive)
  (if (eq (treemacs-current-visibility) 'visible)
      (treemacs-select-window)
    (treemacs)))


(evil-global-set-key 'normal (kbd "SPC e") #'treemacs-select-window)
(evil-global-set-key 'normal (kbd "SPC f f") #'project-find-file)

(evil-define-key
  'treemacs
  treemacs-mode-map
  (kbd "SPC e")
  #'(lambda ()
      (interactive)
      (evil-window-prev 0)))

(evil-define-key
  'treemacs
  treemacs-mode-map
  "a"
  #'mytreemacs-create)

(defun mytreemacs-create (name)
  (interactive "sName: ")
  (if (string-suffix-p "/" name)
      (make-directory name t)
    (write-region "" nil name)))

(evil-define-key
  'treemacs
  treemacs-mode-map
  "a"
  #'treemacs-create-file)

(evil-define-key
  'treemacs
  treemacs-mode-map
  (kbd "C-a")
  #'treemacs-create-dir)
