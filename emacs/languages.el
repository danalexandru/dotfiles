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
;; (add-hook 'go-mode-hook #'eglot-ensure)

;; ;; keep real tabs (gofmt expects them), just control how wide they look
(add-hook 'go-mode-hook
          (lambda ()
            (setq-local indent-tabs-mode t
                        tab-width 4)))



