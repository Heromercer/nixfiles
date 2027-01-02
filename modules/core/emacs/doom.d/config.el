(map! :after centaur-tabs
      :map centaur-tabs-mode-map
      :n "H" #'centaur-tabs-backward
      :n "L" #'centaur-tabs-forward)

(map! :after dirvish
      :map dirvish-mode-map
      :n "y" #'dirvish-yank-menu
      :v "y" #'dirvish-yank-menu)

(custom-set-faces!
  '(dirvish-hl-line :background "#2a2e45" :foreground unspecified :weight bold :extend t))

(setq doom-theme 'doom-moonlight)
;; (setq catppuccin-flavor 'macchiato)
(setq doom-user-dir (expand-file-name "~/.nixfiles/modules/core/emacs/doom.d/"))
;; (setq doom-font (font-spec :family "JetBrains Mono" :size 16))
(setq doom-font (font-spec :family "Maple Mono NF CN" :size 15))

(setq org-directory "~/Documents/org/")
(setq org-modern-table-vertical 1)
(setq org-modern-table t)
(setq org-log-into-drawer t)
(add-hook 'org-mode-hook #'hl-todo-mode)


(custom-theme-set-faces!
  ;; 'catppuccin
  'doom-moonlight
  '(org-level-1 :inherit outline-1 :height 1.6)
  '(org-level-2 :inherit outline-2 :height 1.5)
  '(org-level-3 :inherit outline-3 :height 1.4)
  '(org-level-4 :inherit outline-4 :height 1.3)
  '(org-level-5 :inherit outline-5 :height 1.2)
  '(org-level-6 :inherit outline-6 :height 1.1)
  '(org-level-7 :inherit outline-7 :height 1.0)
  '(org-level-8 :inherit outline-8 :height 1.0)
  '(org-document-title :height 1.7 :bold t :underline nil))

(after! org
  (setq org-agenda-files '("~/Documents/org/agenda/agenda.org")))

(defun org-agenda-open-hook()
  (olivetti-mode))

(add-hook 'org-agenda-mode-hook 'org-agenda-open-hook)

(setq org-roam-directory "~/Documents/org/")

(after! org-roam
  (setq org-roam-capture-templates
        '(
          ("d" "default" plain
           "%?"
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)

          ("l" "programming language" plain
           "* Characteristics\n\n- Family: %?\n- Inspired by: \n\n* Reference:\n\n"
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)

          ("b" "book")

          ("bb" "book" plain
           (file "~/Documents/org/templates/bookTemplate.org")
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)

          ("bc" "book chapter" plain
           (file "~/Documents/org/templates/bookChapterTemplate.org")
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)

          ("c" "contact" plain
           (file "~/Documents/org/templates/contactTemplate.org")
           :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)

          ("a" "anime" plain
           (file "~/Documents/org/templates/animeTemplate.org")
           :if-new (file+head "~/Documents/org/anime/%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :empty-lines-before 1
           :unnarrowed t)
          )
        )
  )

;; function for chapter character template
(defun my/org-capture-character-list ()
  "Repeatedly prompt for character names until blank input, return as org bullets."
  (let (names name)
    (while (not (string-empty-p
                 (setq name (string-trim (read-string "Character name (blank to finish): ")))))
      (push name names))
    (if names
        (mapconcat (lambda (n) (concat "- " n)) (nreverse names) "\n")
      "- ")))

(use-package! websocket
  :after org-roam)

(use-package! org-roam-ui
  :after org-roam ;; or :after org
  ;;         normally we'd recommend hooking orui after org-roam, but since org-roam does not have
  ;;         a hookable mode anymore, you're advised to pick something yourself
  ;;         if you don't care about startup time, use
  ;;  :hook (after-init . org-roam-ui-mode)
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start nil))

(after! stripspace
  (setq stripspace-only-if-initially-clean nil
        stripspace-restore-column t))

(add-hook! '(prog-mode-hook text-mode-hook conf-mode-hook)
           #'stripspace-local-mode)

(after! vertico-posframe
  (setq vertico-posframe-poshandler #'posframe-poshandler-frame-center
        vertico-posframe-width 120
        vertico-posframe-border-width 2
        vertico-posframe-parameters '((left-fringe . 8)
                                      (right-fringe . 8))))

(add-hook 'doom-first-input-hook #'vertico-posframe-mode)

(custom-set-faces!
  '(vertico-posframe-border :background "#b4befe"))

(setq display-line-numbers-type t)


(setq confirm-kill-emacs nil)

;; (setq initial-buffer-choice ') change if you want to change emacs start screen

(after! apheleia
  (setf (alist-get 'nixfmt apheleia-formatters) '("nixfmt"))
  (setf (alist-get 'nix-mode apheleia-mode-alist) 'nixfmt)
  (setf (alist-get 'nix-ts-mode apheleia-mode-alist) 'nixfmt))

(remove-hook 'doom-first-input-hook #'evil-snipe-mode)

(defun input-hanzi ()
  (interactive)
  (set-input-method "pyim"))

(defun input-pinyin ()
  (interactive)
  (set-input-method "chinese-sisheng"))

(map! :leader
      (:prefix ("l" . "language")
       :desc "Hanzi input"  "h" #'input-hanzi
       :desc "Pinyin input" "p" #'input-pinyin))
