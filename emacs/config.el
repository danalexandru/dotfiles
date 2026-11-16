;; Evil-Mode
(use-package evil :demand t)
(evil-mode 1)

;; Evil Comments
(use-package evil-commentary
  :ensure t
  :after evil
  :config
  (evil-commentary-mode 1))

;; Simp-C
;; Adding `/path/to/simpc` to load-path so `require` can find it
(add-to-list 'load-path "~/.config/emacs.local")
;; Importing simpc-mode
(require 'simpc-mode)
;; Automatically enabling simpc-mode on files with extensions like .h, .c, .cpp, .hpp
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))


;; KeyBindings
;; ;; Copy / Paste
(global-set-key (kbd "C-S-c") 'undefined)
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
    (kbd "C-k") #'my-previous-line-3))

;; ;; IBuffer
(global-set-key (kbd "C-x C-b") #'ibuffer)


;; go
;; (require 'lsp-mode)
;; (add-hook 'go-mode-hook #'lsp-deferred)

;; ;; Set up before-save hooks to format buffer and add/delete imports.
;; ;; Make sure you don't have other gofmt/goimports hooks enabled.
;; (defun lsp-go-install-save-hooks ()
;;   (add-hook 'before-save-hook #'lsp-format-buffer t t)
;;   (add-hook 'before-save-hook #'lsp-organize-imports t t))
;; (add-hook 'go-mode-hook #'lsp-go-install-save-hooks)

;; (require 'project)

;; (defun project-find-go-module (dir)
;;   (when-let ((root (locate-dominating-file dir "go.mod")))
;;     (cons 'go-module root)))

;; (cl-defmethod project-root ((project (head go-module)))
;;   (cdr project))

;; (add-hook 'project-find-functions #'project-find-go-module)
