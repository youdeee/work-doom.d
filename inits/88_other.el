;;; -*- lexical-binding: t; -*-

(setq frame-title-format (format "%%f @%s" (system-name))
      indent-line-function #'indent-relative-first-indent-point
      hippie-expand-try-functions-list
      '(try-expand-all-abbrevs
        try-expand-dabbrev
        try-expand-list
        try-expand-dabbrev-from-kill
        try-expand-dabbrev-all-buffers
        try-complete-file-name-partially
        try-complete-file-name
        try-complete-lisp-symbol-partially
        try-complete-lisp-symbol))

(setq-default tab-width 2
              indent-tabs-mode nil)

(cua-mode +1)
(setq cua-enable-cua-keys nil)

(use-package! whitespace
  :init
  (setq whitespace-style '(face trailing tabs space-mark tab-mark)
        whitespace-display-mappings
        '((tab-mark ?\t [?\u00BB ?\t] [?\\ ?\t])
          (space-mark ?\x3000 [?\□])))
  :hook (doom-first-buffer . global-whitespace-mode)
  :config
  (setq whitespace-style (cl-set-difference whitespace-style '(lines lines-tail))))

(after! migemo
  (setq migemo-dictionary "/opt/homebrew/share/migemo/utf-8/migemo-dict")
  (when (process-live-p migemo-process)
    (delete-process migemo-process)
    (setq migemo-process nil))
  (migemo-init))

(after! avy
  (setq avy-all-windows nil)
  (custom-set-faces!
    '(avy-lead-face :background "#000000" :foreground "#7FFF00" :weight bold)
    '(avy-lead-face-0 :background "#000000" :foreground "#7FFF00" :weight bold)
    '(avy-lead-face-2 :background "#000000" :foreground "#7FFF00" :weight bold)
    '(avy-background-face :foreground "#5a5b5a" :background "0c0d0e")))

(after! avy-migemo
  (defadvice! my/avy-generic-jump-drop-style-a (fn regex window-flip &rest rest)
    :around #'avy--generic-jump
    (when (and rest (symbolp (car rest)))
      (setq rest (cdr rest)))
    (apply fn regex window-flip rest))
  (avy-migemo-mode 1))

(use-package! dmacro
  :init
  (setq dmacro-key (kbd "C-z"))
  :config
  (global-dmacro-mode 1))

(custom-set-faces!
  '(mode-line :background "#476375")
  '(mode-line-inactive :background "#2e2e2e")
  '(hl-line :underline "SteelBlue4")
  '(doom-modeline-buffer-modified :background "#da1001")
  `(corfu-current :background ,(face-background 'region nil t) :extend t))

;; dape 同梱の flutter 設定は modes が dart-mode のみ。:lang dart +tree-sitter で
;; 実際に開かれるのは dart-ts-mode なので対象に加える。
(after! dape
  (let ((flutter-config (alist-get 'flutter dape-configs)))
    (when flutter-config
      (plist-put flutter-config 'modes '(dart-mode dart-ts-mode)))))

(after! hl-todo
  (setq hl-todo-keyword-faces
        '(("HOLD" . "#d0bf8f")
          ("TODO" . "#cc9393")
          ("NEXT" . "#dca3a3")
          ("THEM" . "#dc8cc3")
          ("PROG" . "#7cb8bb")
          ("OKAY" . "#7cb8bb")
          ("DONT" . "#5f7f5f")
          ("FAIL" . "#8c5353")
          ("DONE" . "#afd8af")
          ("FIXME" . "#cc9393")
          ("XXX" . "#cc9393")
          ("XXXX" . "#cc9393")
          ("???" . "#cc9393"))))

(after! corfu
  (setq corfu-preselect 'first))

(use-package! sticky
  :config
  (use-sticky-key ?\; sticky-alist:en))
