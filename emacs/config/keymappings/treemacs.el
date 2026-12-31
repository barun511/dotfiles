(defun toggle-or-open-treemacs ()
  (interactive)
  (if (eq (treemacs-current-visibility) 'visible)
      (treemacs-select-window)
    (treemacs)))


(evil-global-set-key 'normal (kbd "SPC e") #'toggle-or-open-treemacs)

(evil-define-key
  'treemacs
  treemacs-mode-map
  (kbd "SPC e")
  #'(lambda ()
      (interactive)
      (evil-window-prev 0)))
