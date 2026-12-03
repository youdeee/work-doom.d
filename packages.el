;; -*- no-byte-compile: t; -*-
;;; $DOOMDIR/packages.el

;; To install a package with Doom you must declare them here and run 'doom sync'
;; on the command line, then restart Emacs for the changes to take effect -- or
;; use 'M-x doom/reload'.


;; To install SOME-PACKAGE from MELPA, ELPA or emacsmirror:
;(package! some-package)

;; To install a package directly from a remote git repo, you must specify a
;; `:recipe'. You'll find documentation on what `:recipe' accepts here:
;; https://github.com/raxod502/straight.el#the-recipe-format
;(package! another-package
;  :recipe (:host github :repo "username/repo"))

;; If the package you are trying to install does not contain a PACKAGENAME.el
;; file, or is located in a subdirectory of the repo, you'll need to specify
;; `:files' in the `:recipe':
;(package! this-package
;  :recipe (:host github :repo "username/repo"
;           :files ("some-file.el" "src/lisp/*.el")))

;; If you'd like to disable a package included with Doom, you can do so here
;; with the `:disable' property:
;(package! builtin-package :disable t)

;; You can override the recipe of a built in package without having to specify
;; all the properties for `:recipe'. These will inherit the rest of its recipe
;; from Doom or MELPA/ELPA/Emacsmirror:
;(package! builtin-package :recipe (:nonrecursive t))
;(package! builtin-package-2 :recipe (:repo "myfork/package"))

;; Specify a `:branch' to install a package from a particular branch or tag.
;; This is required for some packages whose default branch isn't 'master' (which
;; our package manager can't deal with; see raxod502/straight.el#279)
;(package! builtin-package :recipe (:branch "develop"))

;; Use `:pin' to specify a particular commit to install.
;(package! builtin-package :pin "1a2b3c4d5e")


;; Doom's packages are pinned to a specific commit and updated from release to
;; release. The `unpin!' macro allows you to unpin single packages...
;(unpin! pinned-package)
;; ...or multiple packages
;(unpin! pinned-package another-pinned-package)
;; ...Or *all* packages (NOT RECOMMENDED; will likely break things)
;(unpin! t)

(package! open-junk-file)
(package! easy-kill)
(package! helm) ; helm-show-kill-ring のみ。:completion helm / helm-mode は使わない
;; (package! helm-ag) ; Vertico/consult-ripgrep に移行
;; (package! helm-projectile) ; projectile-find-file (C-c p f) に移行
(package! smart-newline)
(package! smartrep)
(package! sticky)
;; (package! helm-swoop) ; consult-line (C-c s b) に移行
;; (package! lsp-dart)
;; (package! yaml-mode) ; :lang yaml に移行
;; (package! undo-tree)
;; (package! switch-window) ; :ui window-select (ace-window) に移行
(package! zoom-window)
;; (package! hl-todo) ; :ui hl-todo に移行
;; (package! csv-mode) ; :lang data に移行
;; (package! origami) ; :editor fold (C-c C-f C-f) に移行
;; (package! rainbow-mode) ; :lang web が css-mode-hook で有効化

;; Doom 同梱 pin の dart-ts-mode は "dynamic" を匿名トークンとしてクエリするため、
;; 現行 UserNobody14 grammar で keyword 全体が落ちる。上流の除去済み版へ更新。
(package! dart-ts-mode :pin "e4a32507ace42953d882bb12f8def0935a424b66")

(package! denote)
(package! consult-denote)
(package! dmacro)
