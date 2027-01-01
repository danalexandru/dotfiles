;;; -*- lexical-binding: t; -*-
;; This file will be used to configure Emacs to work with different programming laungages

;; Simp-C
;; Adding `/path/to/simpc` to load-path so `require` can find it
(add-to-list 'load-path "~/.config/emacs.local")
;; Importing simpc-mode
(require 'simpc-mode)
;; Automatically enabling simpc-mode on files with extensions like .h, .c, .cpp, .hpp
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))


;; Rust
(setq rust-indent-offset 4)

;; Go
(use-package go-mode :ensure t)
(add-to-list 'auto-mode-alist '("\\.go\\'" . go-mode))
(use-package eglot
  :ensure nil                          ; built in, nothing to install
  :hook (go-mode . eglot-ensure)
  :config
  ;; Optional: tune gopls
  (setq-default eglot-workspace-configuration
                '((:gopls . ((staticcheck . t)
                             (usePlaceholders . t))))))

;; Format and organize imports on save
(defun my/go-save-hooks ()
  (add-hook 'before-save-hook #'eglot-format-buffer nil t)
  (add-hook 'before-save-hook #'eglot-code-action-organize-imports nil t))
(add-hook 'go-mode-hook #'my/go-save-hooks)

;; Go uses real tabs
(add-hook 'go-mode-hook
          (lambda () (setq-local indent-tabs-mode t tab-width 4)))

;; (add-hook 'go-mode-hook #'eglot-ensure)

;; ;; keep real tabs (gofmt expects them), just control how wide they look
(add-hook 'go-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode t
                        tab-width 4)))

;; Markdown
(custom-set-faces
 '(markdown-header-face ((t (:inherit font-lock-function-name-face :weight bold))))
 '(markdown-header-face-1 ((t (:inherit markdown-header-face :height 1.6))))
 '(markdown-header-face-2 ((t (:inherit markdown-header-face :height 1.5))))
 '(markdown-header-face-3 ((t (:inherit markdown-header-face :height 1.4))))
 '(markdown-header-face-4 ((t (:inherit markdown-header-face :height 1.3))))
 '(markdown-header-face-5 ((t (:inherit markdown-header-face :height 1.2))))
 '(markdown-header-face-6 ((t (:inherit markdown-header-face :height 1.1)))))


;; Eglot
(setq eldoc-echo-area-use-multiline-p nil)   ; keep it to a single line

;; Trusted Projects
(setq trusted-content '("~/.config/emacs/" "~/.config/scripts" "~/Documents/Projects/" "~/Documents/Important/OnlineCourses" ))
