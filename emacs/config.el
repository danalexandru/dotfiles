;;; -*- lexical-binding: t; -*-
; General config
(ido-mode 1)                         ; Enable ido
(ido-everywhere 1)                   ; Enable ido everywhere (separate package make sure to install it
(savehist-mode 1)                    ; Remembers command history across sessions
(fido-vertical-mode 1)               ; Or (icomplete-vertical-mode 1) for a less opinionated version
(setq completions-sort 'historical)  ; Rank M-x commands based on previous usage


;; Better M-x
(use-package marginalia
  :ensure t
  :init (marginalia-mode 1))
(set-face-attribute 'marginalia-documentation nil
                    :foreground "#d79921" :slant 'normal)   ;; gruvbox yellow color
                    ;; :foreground "#cc8c3c" :slant 'normal)    ;; gruber-darker comments color

;; Delete annoying `M-x compile` text
(setq compile-command "")


;; Evil-Mode
(use-package evil
  :demand t
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil     ; must be set BEFORE evil loads
        evil-undo-system 'undo-redo)
  :config
  (evil-mode 1))

(use-package evil-collection
  :ensure t
  :after evil
  :config
  (evil-collection-init)
  (with-eval-after-load 'evil
  (dolist (mode '(term-mode vterm-mode eshell-mode shell-mode))
    (evil-set-initial-state mode 'emacs))))


;; Evil Comments
(use-package evil-commentary
  :ensure t
  :after evil
  :config
  (evil-commentary-mode 1))


;; Dired Config
(require 'dired-x)
(setq dired-listing-switches "-al --group-directories-first")
(setq dired-kill-when-opening-new-dired-buffer t   ; don't pile up a buffer per directory you visit
      dired-dwim-target t                          ; with two windows, copy/move targets the other one
      dired-listing-switches "-alh")               ; human-readable sizes
(setq dired-omit-files "^\\.[^.]\\|\\`#\\|~\\'")
(add-hook 'dired-mode-hook #'dired-omit-mode)


;; Others
(use-package rainbow-delimiters
  :ensure t
  :hook ((prog-mode . rainbow-delimiters-mode)
         (inferior-ess-mode . rainbow-delimiters-mode)))

;; Tabs
(setq-default indent-tabs-mode nil   ; use spaces instead of tabs
              tab-width 4)           ; display/stop width

(setq evil-shift-width 4)            ; what >> and << use

(setq tab-always-indent 'complete)   ; TAB indents(with-eval-after-load 'evil
(with-eval-after-load 'evil
  (evil-define-key 'insert 'global (kbd "TAB") #'tab-to-tab-stop))


;; Which Key
(use-package which-key
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 0.3))


;; Projectile
(use-package projectile
  :diminish projectile-mode
  :config (projectile-mode +1)
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :init
  ;; NOTE: Set this to the folder where you keep your Git repos!
  (when (file-directory-p "~/Documents/Projects")
    (setq projectile-project-search-path '("~/Documents/Projects")))
  (setq projectile-switch-project-action #'projectile-dired))


;; Dashboard
(use-package dashboard
  :ensure t
  :config
  (setq dashboard-startup-banner 'logo        ; 'official, 'logo, a path to an image, or a number
        dashboard-center-content t
        dashboard-project-backend 'projectile
        dashboard-items '((recents   . 5)
                          (projects  . 5)
                          (bookmarks . 5)))
  (dashboard-setup-startup-hook))
