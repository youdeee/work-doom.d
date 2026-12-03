;;; -*- lexical-binding: t; -*-

(use-package! open-junk-file
  :commands (open-junk-file)
  :config
  (setq open-junk-file-find-file-function #'find-file))

(defun open-memo-junk ()
  (interactive)
  (setq open-junk-file-format "~/memo/%Y/%m/%Y-%m-%d-%H%M%S.")
  (open-junk-file))

(defun open-0sec-memo ()
  (interactive)
  (setq open-junk-file-format "~/memo/0sec/%Y/%m/%d/%Y-%m-%d-%H%M%S.md")
  (open-junk-file))

(defun my/consult-ripgrep-junk ()
  "Search ~/memo.
+default/search-* と同じ +vertico-file-search 経路に通すことで、
rg 引数の調整を 89_global-keys.el の advice 一箇所に集約する。"
  (interactive)
  (+vertico/project-search nil nil (expand-file-name "~/memo")))
