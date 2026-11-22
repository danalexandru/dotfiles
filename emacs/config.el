;; General config
(ido-mode 1)                         ; enable ido
(ido-everywhere 1)                   ; enable ido everywhere (separate package make sure to install it
(fido-vertical-mode 1)               ; or (icomplete-vertical-mode 1) for a less opinionated version
(savehist-mode 1)                    ; remembers command history across sessions
(global-hl-line-mode 1)              ; enable colorling to highlight line cursor is on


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
  :after evil
  :config
  (evil-collection-init))


;; Evil Comments
(use-package evil-commentary
  :ensure t
  :after evil
  :config
  (evil-commentary-mode 1))


;; Tabs
(setq-default indent-tabs-mode nil   ; use spaces instead of tabs
              tab-width 4)           ; display/stop width

(setq evil-shift-width 4)            ; what >> and << use

(setq tab-always-indent 'complete)   ; TAB indents(with-eval-after-load 'evil
(with-eval-after-load 'evil
  (evil-define-key 'insert 'global (kbd "TAB") #'tab-to-tab-stop))


;; KeyBindings
;; ;; Copy / Paste
(global-set-key (kbd "C-S-c") 'ignore)
(global-set-key (kbd "C-S-c") 'kill-ring-save)
(global-set-key (kbd "C-S-v") 'yank)


;; ;; Fast Movement
(defun my-next-line-3 ()
  "Move cursor down three lines."
  (interactive)
  (next-line 3)
  (scroll-up 3))  ; The '3' is passed as the argument to next-line


(defun my-previous-line-3 ()
  "Move cursor up three lines."
  (interactive)
  (previous-line 3)
  (scroll-down 3))  ; The '3' is passed as the argument to previous-line

;; (global-set-key (kbd "C-j") 'my-next-line-3)
;; (global-set-key (kbd "C-k") 'my-previous-line-3)

(with-eval-after-load 'evil
  (evil-define-key '(normal visual) 'global
    (kbd "C-j") #'my-next-line-3
    (kbd "C-k") #'my-previous-line-3
    "J" #'ignore
    "K" #'ignore))

;; ;; IBuffer
(global-set-key (kbd "C-x C-b") #'ibuffer)

;; ;; Make ESC quit prompts
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

;; ;; Indenting blocks of text using tab (in Evil Mode)
(defun my/evil-shift-left-visual ()
  (interactive)
  (evil-shift-left (region-beginning) (region-end))
  (evil-normal-state)
  (evil-visual-restore))

(defun my/evil-shift-right-visual ()
  (interactive)
  (evil-shift-right (region-beginning) (region-end))
  (evil-normal-state)
  (evil-visual-restore))

(with-eval-after-load 'evil
  (evil-define-key 'visual 'global
    (kbd ">") #'my/evil-shift-right-visual
    (kbd "<") #'my/evil-shift-left-visual))

