;; General config
(ido-mode 1)                         ; enable ido
(ido-everywhere 1)                   ; enable ido everywhere (separate package make sure to install it
(savehist-mode 1)                    ; remembers command history across sessions
(fido-vertical-mode 1)               ; or (icomplete-vertical-mode 1) for a less opinionated version


;; ;; Ivy Mode
;; (use-package ivy
;;   :ensure t
;;   :demand t
;;   :diminish
;;   :bind (("C-s" . swiper)
;;          :map ivy-minibuffer-map
;;          ("TAB" . ivy-alt-done)
;;          ("C-l" . ivy-alt-done)
;;          ("C-j" . ivy-next-line)
;;          ("C-k" . ivy-previous-line)
;;          :map ivy-switch-buffer-map
;;          ("C-k" . ivy-previous-line)
;;          ("C-l" . ivy-done)
;;          ("C-d" . ivy-switch-buffer-kill)
;;          :map ivy-reverse-i-search-map
;;          ("C-k" . ivy-previous-line)
;;          ("C-d" . ivy-reverse-i-search-kill))
;;   :config
;;   (ivy-mode 1))

;; (use-package counsel
;;   :ensure t
;;   :after ivy
;;   :bind (("M-x" . counsel-M-x)
;;          ;; ("C-x b" . counsel-ibuffer)
;;          ;; ("C-x C-f" . counsel-find-file)
;;          :map minibuffer-local-map
;;          ("C-r" . counsel-minibuffer-history))
;;   :config
;;   (setq ivy-initial-inputs-alist nil)) ; don't start searches with ^

(use-package ivy-rich
  :ensure t
  :after (ivy counsel)
  :config
  (ivy-rich-mode 1))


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
