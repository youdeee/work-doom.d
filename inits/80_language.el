;;; -*- lexical-binding: t; -*-

(setq js2-basic-offset 2
      css-indent-offset 2
      js-indent-level 2
      typescript-indent-level 2
      read-process-output-max (* 1024 1024))

(after! js2-mode
  (add-hook! 'js2-mode-hook
    (defun my-js2-no-line-break-h ()
      (setq-local electric-layout-rules '((?\{ . after) (?\} . before))))))

(after! smartparens-javascript
  (sp-with-modes sp--javascript-modes
    (sp-local-pair "<" nil :actions :rem)))

(after! web-mode
  (setq web-mode-markup-indent-offset 2
        web-mode-css-indent-offset 2
        web-mode-code-indent-offset 2
        web-mode-comment-style 2
        web-mode-script-padding 2
        web-mode-block-padding 2
        web-mode-enable-block-faces t
        web-mode-enable-heredoc-fontification t
        web-mode-attr-indent-offset 2
        web-mode-attr-value-indent-offset 2
        web-mode-enable-auto-closing t)
  (add-hook! 'web-mode-hook
    (setq-local indent-tabs-mode nil)))

(after! cc-mode
  (map! :map c-mode-base-map
        ";" nil))

(after! elixir-mode
  (sp-local-pair 'elixir-mode "do" nil :actions :rem)
  (sp-local-pair 'elixir-mode "do " nil :actions :rem)
  (sp-local-pair 'elixir-ts-mode "do" nil :actions :rem)
  (sp-local-pair 'elixir-ts-mode "do " nil :actions :rem))

;; dart-ts-mode のクエリは UserNobody14/tree-sitter-dart 前提。Doom 既定の
;; ast-grep フォーク（2024 アーカイブ）だと keyword/definition/type が
;; treesit-query-error になり、ハイライト全体が落ちる。
(after! treesit
  (setf (alist-get 'dart treesit-language-source-alist)
        '("https://github.com/UserNobody14/tree-sitter-dart")))
