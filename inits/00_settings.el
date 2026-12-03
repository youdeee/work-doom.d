;;; -*- lexical-binding: t; -*-

(when (eq system-type 'darwin)
  (setq mac-command-modifier 'meta
        mac-option-modifier 'super
        mac-right-option-modifier 'super
        ns-command-modifier 'meta
        ns-alternate-modifier 'super
        ns-right-option-modifier 'super))

;; IME プレフィックスキー対策は Karabiner 側（japanese_eisuu 送出）で実施。
;; sis パッケージは cl-defstruct 未 require のバグでロード時エラーになるため不採用。
(after! wdired
  (setq wdired-allow-to-change-permissions t))

(after! dired
  (setq delete-by-moving-to-trash t
        ;; diredを2つのウィンドウで開いている時に、デフォルトの移動orコピー先をもう一方のdiredで開いているディレクトリにする
        dired-dwim-target t
        ;; ディレクトリを再帰的にコピーする
        dired-recursive-copies 'always
        ;; diredバッファでC-sした時にファイル名だけにマッチするように
        dired-isearch-filenames t)
  (map! :map dired-mode-map
        "e" #'wdired-change-to-wdired-mode))

(use-package! generic-x
  :demand t)

(setq mouse-drag-copy-region t
      save-interprogram-paste-before-kill t
      yank-pop-change-selection t
      set-mark-command-repeat-pop t
      mark-ring-max 32
      kill-ring-max 1000
      tab-always-indent 'complete
      confirm-kill-processes nil
      confirm-kill-emacs nil)

(add-to-list 'safe-local-variable-values
             '(flycheck-emacs-lisp-load-path . inherit))

;; (defadvice! my/kill-emacs-hook-identify-a (orig hook)
;;   "Name the failing `kill-emacs-hook' function in the quit prompt and a log file."
;;   :around #'run-hook-query-error-with-timeout
;;   (if (not (eq hook 'kill-emacs-hook))
;;       (funcall orig hook)
;;     (run-hook-wrapped
;;      hook
;;      (lambda (fun)
;;        (condition-case err
;;            (funcall fun)
;;          (error
;;           (let ((name (if (symbolp fun) fun 'lambda))
;;                 (log (expand-file-name "kill-emacs-hook-error.log" doom-cache-dir)))
;;             (with-temp-file log
;;               (insert (format "FAILED: %S\nERROR: %S\nHOOKS: %S\n"
;;                               name err kill-emacs-hook)))
;;             (unless (y-or-n-p-with-timeout
;;                      (format "Error in %s: %s; continue?" name err)
;;                      5 t)
;;               (signal (car err) (cdr err))))))
;;        nil))))

;; (after! persp-mode
;;   (setq persp-auto-save-num-of-backups 10))

;; (after! savehist
;;   (defun my/savehist-take-proper (value)
;;     "Return a proper-list prefix of VALUE, dropping a non-list tail."
;;     (let (out)
;;       (while (consp value)
;;         (push (car value) out)
;;         (setq value (cdr value)))
;;       (when value
;;         (message "savehist: dropped non-list tail %S" value))
;;       (nreverse out)))

;;   (add-hook! 'savehist-save-hook :depth -100
;;     (defun my/savehist-sanitize-h ()
;;       "Drop non-list savehist values so `savehist-save' cannot signal listp errors."
;;       (unless (proper-list-p kill-ring)
;;         (setq kill-ring
;;               (cl-remove-if-not #'stringp (my/savehist-take-proper kill-ring))))
;;       (when (boundp 'register-alist)
;;         (setq register-alist
;;               (cl-loop for elt in (my/savehist-take-proper register-alist)
;;                        if (consp elt) collect elt
;;                        else do (message "savehist: skip register entry %S" elt))))
;;       (setq savehist-additional-variables
;;             (my/savehist-take-proper savehist-additional-variables))
;;       (setq savehist-minibuffer-history-variables
;;             (cl-loop for sym in (my/savehist-take-proper
;;                                  savehist-minibuffer-history-variables)
;;                      if (not (symbolp sym))
;;                      do (message "savehist: skip non-symbol %S" sym)
;;                      else if (or (not (boundp sym))
;;                                  (proper-list-p (symbol-value sym)))
;;                      collect sym
;;                      else do (message "savehist: skip %S (value %S)"
;;                                       sym (symbol-value sym)))))))

(after! recentf
  (setq recentf-max-menu-items 500))

(defvar my/savehist-kill-ring-max-chars 2000
  "savehist に保存する kill-ring 要素の最大文字数。
これを超える要素（巨大な誤コピーや警告メッセージなど）は保存対象からのみ
除外する。実行中セッションの kill-ring 自体はそのまま。")

(defun my/savehist-trim-kill-ring-for-save-h ()
  "savehist 保存直前だけ、長すぎる kill-ring 要素を間引く。
doom-savehist-unpropertize-variables-h（文字列化）の後に走らせるため
depth 90 で登録する。"
  (setq-local kill-ring
              (seq-filter (lambda (s) (<= (length s) my/savehist-kill-ring-max-chars))
                           kill-ring)))

(after! savehist
  (add-hook 'savehist-save-hook #'my/savehist-trim-kill-ring-for-save-h 90))

;; Rails+Vite の frontend/ や Phoenix の assets/ のように、実際の言語プロジェクト
;; ルート（package.json / mix.exs）が git ルートより深いモノレポ構成では、
;; typescript-language-server が node_modules を見つけられず初期化に失敗する。
;; Eglot は project-current 実行中だけ eglot-lsp-context を t に束縛するので、
;; その文脈でだけネストしたルートを返す。projectile / project.el の通常の
;; プロジェクトルート（= git ルート）はいじらない。これにより検索・ファイル検索・
;; プロジェクト切り替え等はすべて assets/ 上でも git ルート基準になる。
(defvar my/eglot-project-markers '("package.json" "mix.exs" ".git")
  "Eglot 用にプロジェクトルートとみなすマーカー。最も近いものが勝つ。")

(defun my/eglot-nested-project (dir)
  "Eglot 文脈でのみ、DIR から最も近い言語プロジェクトルートを返す。"
  (when (bound-and-true-p eglot-lsp-context)
    (when-let* ((root (locate-dominating-file
                       dir
                       (lambda (d)
                         (seq-some (lambda (f)
                                     (file-exists-p (expand-file-name f d)))
                                   my/eglot-project-markers)))))
      (cons 'projectile (file-name-as-directory (expand-file-name root))))))

(add-hook 'project-find-functions #'my/eglot-nested-project -50)

(remove-hook 'doom-first-buffer-hook #'ws-butler-global-mode)

;; FVM のパスを Emacs の exec-path と PATH に追加（~ は展開しないと素通りする）
(let ((fvm-bin (expand-file-name "~/fvm/default/bin")))
  (add-to-list 'exec-path fvm-bin)
  (setenv "PATH" (concat fvm-bin ":" (getenv "PATH"))))
