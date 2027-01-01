;;; -*- lexical-binding: t; -*-
;; KeyBindings

;; Copy / Paste
(global-set-key (kbd "C-S-c") 'ignore)
(global-set-key (kbd "C-S-c") 'kill-ring-save)
(global-set-key (kbd "C-S-v") 'yank)


;; Zoom In and Out
(global-set-key (kbd "C-+") 'text-scale-increase)
(global-set-key (kbd "C-_") 'text-scale-decrease)


;; Fast Movement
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

(with-eval-after-load 'evil
  (evil-define-key 'normal 'global
    (kbd "C-j") #'my-next-line-3
    (kbd "C-k") #'my-previous-line-3
    "J" #'ignore
    "K" #'ignore))

;; IBuffer
(global-set-key (kbd "C-x b") #'switch-to-buffer)
(global-set-key (kbd "C-x C-b") #'ibuffer)

;; Make ESC quit prompts
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

;; Indenting blocks of text using tab (in Evil Mode)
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


;; Custom Fullscreen fn
(defun my/toggle-fullscreen ()
  "Toggle fullscreen reliably."
  (interactive)
  (set-frame-parameter
   nil 'fullscreen
   (if (eq (frame-parameter nil 'fullscreen) 'fullboth) nil 'fullboth)))


(global-set-key (kbd "<f11>") #'my/toggle-fullscreen)

;; Dired
(with-eval-after-load 'dired
  (evil-define-key 'normal dired-mode-map
    (kbd "C-o") #'dired-display-file            ; Preview without leaving dired
    (kbd "h")     #'dired-up-directory          ; Go back one directory
    (kbd "l")     #'dired-find-file             ; Open file / enter directory
    (kbd "A")     #'dired-create-empty-file     ; Create an empty file
    (kbd ".")     #'dired-omit-mode))           ; Toggle Hidden files


;; Compilation Mode
(with-eval-after-load 'evil
  (evil-define-key 'normal 'global
    (kbd "\\ c c") #'compile
    (kbd "\\ c r") #'recompile))

