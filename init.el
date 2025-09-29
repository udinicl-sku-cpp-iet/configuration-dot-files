(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(modus-vivendi))
 '(package-selected-packages '(counsel rust-mode)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )



(setq inhibit-startup-screen t)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(column-number-mode)
(global-display-line-numbers-mode)
(show-paren-mode)
(electric-pair-mode 1)

;;gestire il folding del codice
(require 'hideshow) 
(add-hook 'c-mode-hook 'hs-minor-mode)
(add-hook 'c++-mode-hook 'hs-minor-mode)
(define-key hs-minor-mode-map (kbd "C-c C-h") 'hs-toggle-hiding)



(push '(fullscreen . maximized) default-frame-alist)
(set-frame-font "Source Code Pro" nil t)
(set-face-attribute 'default nil :height 200)

;;con package install installa counsel
(ivy-mode 1)
(setq ivy-wrap t)
(global-set-key "\C-s" 'swiper)

;;TUTTO CIO CHE RIGUARDA VTERM
;;HO USATO DIRETTAMENTE GIT CLONE DA GITHUB
(add-to-list 'load-path "~/.emacs.d/emacs-libvterm")
(require 'vterm)
(add-hook 'vterm-mode-hook (lambda() (display-line-numbers-mode -1)))
(add-hook 'vterm-mode-hook
          (lambda ()
            (define-key vterm-mode-map (kbd "C-c C-k") 'vterm-copy-mode)))
(add-hook 'vterm-copy-mode-hook
          (lambda ()
            (define-key vterm-copy-mode-map (kbd "C-c C-k") 'vterm-copy-mode)))

(require 'rust-mode)



