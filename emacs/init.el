;; Set variables
(setq custom-file "~/.config/emacs/custom.el")

;; Theme
; (load-theme 'gruber-darker t)
(load-theme 'gruber-darker t)

;; General Stuff
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(blink-cursor-mode -1)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(set-frame-font "JetBrains Mono 11")

;; Dashboard
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

(use-package dashboard
  :ensure t
  :config
  (setq dashboard-startup-banner 'logo        ; 'official, 'logo, a path to an image, or a number
        dashboard-center-content t
        dashboard-items '((recents   . 5)
                          (projects  . 5)
                          (bookmarks . 5)))
  (dashboard-setup-startup-hook))

;; Load Additional files
(load-file custom-file)
(load-file "~/.config/emacs/config.el")
