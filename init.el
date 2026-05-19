(setq custom-file "~/.emacs.d/custom.el")
(when (file-exists-p custom-file)
  (load-file custom-file))

(setq mac-command-modifier 'meta)
(setq mac-option-modifier nil)

(tool-bar-mode 0)
(scroll-bar-mode 0)
(desktop-save-mode 1)
(pixel-scroll-precision-mode 1)

(global-set-key (kbd "<C-wheel-up>") nil)
(global-set-key (kbd "<C-wheel-down>") nil)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(use-package clang-format
  :ensure t
  :hook ((c-mode c++-mode) . clang-format-on-save-mode))

(use-package company
  :ensure t
  :hook (after-init . global-company-mode)
  :config
  (setq company-minimum-prefix-length 1
        company-idle-delay 0.1))

(use-package lsp-mode
  :ensure t
  :hook ((c-mode c++-mode dart-mode) . lsp)
  :commands lsp
  :config
  (setq lsp-semantic-tokens-enable t
        lsp-completion-provider :capf
        lsp-diagnostics-provider :flymake
        lsp-clients-clangd-args
        '("--completion-style=detailed"
          "--header-insertion=never")))

(use-package lsp-ui
  :ensure t
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode))

(use-package lsp-dart
  :ensure t
  :hook (dart-mode . (lambda ()
                       (add-hook 'before-save-hook #'lsp-format-buffer nil 'local))))

(defun my/disable-flymake-cc ()
  (remove-hook 'flymake-diagnostic-functions 'flymake-cc t))
(add-hook 'c-mode-hook   #'my/disable-flymake-cc)
(add-hook 'c++-mode-hook #'my/disable-flymake-cc)

(use-package multiple-cursors
  :ensure t
  :bind (("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)
         ("C-c C->" . mc/mark-all-like-this-dwim)
         ("C-S-c C-S-c" . mc/edit-lines)
         ("C-S-<mouse-1>" . mc/add-cursor-on-click)))

(use-package cmake-mode
  :ensure t
  :hook (cmake-mode . (lambda ()
                        (setq indent-tabs-mode nil)
                        (setq cmake-tab-width 4))))

(setq ediff-window-setup-function 'ediff-setup-windows-plain)

(setq LaTeX-indent-level 2)

(setq ispell-program-name "hunspell")
(setq ispell-dictionary "ru_RU")
(add-hook 'text-mode-hook 'flyspell-mode)
(add-hook 'LaTeX-mode-hook 'flyspell-mode)
