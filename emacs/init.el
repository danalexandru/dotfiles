;; Initialize packages
(package-initialize)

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
(blink-cursor-mode 0)
(ido-mode 1)
(ido-everywhere 1)
(fido-vertical-mode 1)   ; or (icomplete-vertical-mode 1) for a less opinionated version
(savehist-mode 1)        ; remembers command history across sessions

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(set-frame-font "JetBrains Mono 11")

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
  :after evil
  :config
  (evil-collection-init))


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
