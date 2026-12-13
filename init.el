;;; init.el --- -*- lexical-binding: t; -*-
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

(setq treesit-language-source-alist
      '((c     "https://github.com/tree-sitter/tree-sitter-c")
        (cpp   "https://github.com/tree-sitter/tree-sitter-cpp")
        (cmake "https://github.com/uyha/tree-sitter-cmake")))

(dolist (lang '(c cpp cmake))
  (unless (treesit-language-available-p lang)
    (treesit-install-language-grammar lang)))

(setq major-mode-remap-alist
      '((c-mode     . c-ts-mode)
        (c++-mode   . c++-ts-mode)
        (cmake-mode . cmake-ts-mode)))

(setq treesit-font-lock-level 4)

(use-package clang-format
  :ensure t
  :hook ((c-mode c++-mode c-ts-mode c++-ts-mode) . clang-format-on-save-mode))

(use-package company
  :ensure t
  :hook (after-init . global-company-mode)
  :config
  (setq company-minimum-prefix-length 1
        company-idle-delay 0.1))

(use-package eglot
  :ensure nil
  :hook ((c-mode c++-mode c-ts-mode c++-ts-mode) . eglot-ensure)
  :bind (:map eglot-mode-map
              ("C-c r" . eglot-rename)
              ("C-c a" . eglot-code-actions))
  :config
  (setq eglot-autoshutdown t                    ; close clangd with last buffer
        eglot-events-buffer-config '(:size 0))  ; disable log JSON-RPC

  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode c-ts-mode c++-ts-mode)
                 . ("clangd"
                    "--background-index"
                    "--clang-tidy"
                    "--header-insertion=never"
                    "--completion-style=detailed"
                    "-j=4"))))

(use-package multiple-cursors
  :ensure t
  :bind (("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)
         ("C-c C->" . mc/mark-all-like-this-dwim)
         ("C-S-c C-S-c" . mc/edit-lines)
         ("C-S-<mouse-1>" . mc/add-cursor-on-click)))

(use-package cmake-mode
  :ensure t)

(setq ediff-window-setup-function 'ediff-setup-windows-plain)

(setq LaTeX-indent-level 2)

(setq ispell-program-name "hunspell")
(setq ispell-dictionary "ru_RU")
(add-hook 'text-mode-hook 'flyspell-mode)
(add-hook 'LaTeX-mode-hook 'flyspell-mode)

(repeat-mode 1)
