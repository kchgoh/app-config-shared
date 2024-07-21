;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; base package config first

(require 'package)
; co: if need to have custom package repos
(add-to-list 'package-archives
  '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; machine specific

;; defaults
(setq my-font-name "-PfEd-DejaVu Sans Mono-normal-normal-normal-*-12-*-*-*-m-0-iso10646-1")
(setq my-frame-height 50)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; general appearence and behaviour

;;(setq auto-save-default nil)
;;time (sec) to save
(setq auto-save-timeout 300)
;;new characters to save
(setq auto-save-interval 1000)
(setq make-backup-files nil)

(setq column-number-mode t)
(setq-default cursor-type 'bar)

;; syntax highlighting for some basic file types
(require 'generic)
(require 'generic-x)

(setq frame-title-format "emacs - %f")

(set-face-foreground 'highlight "white")
(set-face-background 'highlight "blue")
(set-face-foreground 'region "cyan")
(set-face-background 'region "blue")
(set-face-foreground 'secondary-selection "skyblue")
(set-face-background 'secondary-selection "darkblue")
(set-foreground-color "grey")
(set-background-color "black")
(set-cursor-color "green")
(set-mouse-color "green")
; make obvious which window is active
(set-face-foreground 'mode-line "light green")
(set-face-background 'mode-line "dark green")
(set-face-foreground 'mode-line-inactive "gray")

;; gui specific
(setq default-frame-alist
             '((vertical-scroll-bars)
               (top . 30)
               (left . 388)                             
               (width . 120)
               (background-color . "black")
               (foreground-color . "grey")
               (cursor-color     . "green")
               (mouse-color      . "green")
               (tool-bar-lines . 0)
               (menu-bar-lines . 1)
               (right-fringe)
               (left-fringe)))
(add-to-list 'default-frame-alist
	(cons 'height my-frame-height))
(add-to-list 'default-frame-alist
	(cons 'font my-font-name))

(setq window-min-height 3)
(setq window-min-width 2)

(setq-default tab-width 4)
(setq-default indent-tabs-mode nil)
;; disable "auto indent"
(when (fboundp 'electric-indent-mode) (electric-indent-mode -1))
;; true without arg means NOT soft wrap
(setq-default truncate-lines t)
;; line soft wrap on for split window
;(setq truncate-partial-width-windows nil)
;(setq-default fill-column 80)
(setq-default transient-mark-mode t)
(setq inhibit-startup-message t)
(tool-bar-mode -1)
(menu-bar-right-scroll-bar)
;; visible flash instead of audible bell
(setq visible-bell t)
(setq x-select-enable-clipboard t)
;; smooth scrolling
(setq redisplay-dont-pause t
	  scroll-margin 1
      scroll-step 1
      scroll-conservatively 10000
      scroll-preserve-screen-position 1)
(setq mouse-wheel-scroll-amount '(3 ((shift) . 3) ((control) . nil)))
(setq mouse-wheel-progressive-speed nil)
(setq interprogram-paste-function 'x-cut-buffer-or-selection-value)
(setq enable-recursive-minibuffers t)
(delete-selection-mode t)
(global-linum-mode t)
(setq linum-format "%d ")
(fset 'yes-or-no-p 'y-or-n-p)
; this may conflict with helm option
;(setq pop-up-windows nil)
;; some features opens in the next buffer window. force them to use current
(setq same-window-regexps (quote ("\\*rsh-[^-]*\\*\\(\\|<[0-9]*>\\)" "\\*telnet-.*\\*\\(\\|<[0-9]+>\\)" "^\\*rlogin-.*\\*\\(\\|<[0-9]+>\\)" "\\*info\\*\\(\\|<[0-9]+>\\)" "\\*gud-.*\\*\\(\\|<[0-9]+>\\)" "\\*Customiz.*\\*" "\\*Help.*\\*" "\\*Buffer.*\\*")))
(setq same-window-buffer-names (quote ("*shell*" "*eshell*" "*mail*" "*inferior-lisp*" "*ielm*" "*scheme*" "*Apropos*" "*Completions*" "*Help*" "*grep*" "*hgrep*" "*Calendar*") ))
;; default value excludes ".log", but i want it
(setq desktop-buffers-not-to-save "\\(^nn\\.a[0-9]+\\|(ftp)\\)$")


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; extra modes

;(autoload 'csharp-mode "csharp-mode" "C#" t)
;(if first-time
;	(setq auto-mode-alist (append '(("\\.cs$" . csharp-mode)) auto-mode-alist)))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; modes customisation

(setq c-default-style "bsd")	;; override default "gnu" style for indent etc
(setq c-basic-offset 4)			;; override default 8

(defun my-c-hook ()
  (define-key c-mode-map (kbd "C-c c") 'my-save-and-compile) ;; see later where this is defined
  (define-key c++-mode-map (kbd "C-c c") 'my-save-and-compile))

(add-hook 'c-mode-hook 'my-c-hook)
(add-hook 'c++-mode-hook 'my-c-hook)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; custom key bindings

;; define a my-mode minor mode with highest priority so my custom key won't get overriden

(defvar my-mode-map (make-sparse-keymap)
  "Keymap for `my-mode'.")

;;;###autoload
(define-minor-mode my-mode
  "A minor mode so that my key settings override annoying major modes."
  ; see http://emacs.stackexchange.com/q/16693/115
  :init-value t
  :lighter " my-mode"
  :keymap my-mode-map)

;;;###autoload
(define-globalized-minor-mode global-my-mode my-mode my-mode)

; The keymaps in `emulation-mode-map-alists' take precedence over `minor-mode-map-alist'
(add-to-list 'emulation-mode-map-alists `((my-mode . ,my-mode-map)))

; Turn off the minor mode in the minibuffer
(defun turn-off-my-mode ()
  "Turn off my-mode."
  (my-mode -1))
(add-hook 'minibuffer-setup-hook #'turn-off-my-mode)

(provide 'my-mode)


;; window movement keys
;; normally can use evil mode keys, but for some window want to stay in emacs mode,
;; then use these keys
;; move cursor among windows by [sft]+[arrow] keys
;;
(when (fboundp 'windmove-default-keybindings) (windmove-default-keybindings))
;; when used in terminal, above [sft] may not take effect. have to use below custom
(global-set-key (kbd "C-c <left>") 'windmove-left)
(global-set-key (kbd "C-c <right>") 'windmove-right)
(global-set-key (kbd "C-c <up>") 'windmove-up)
(global-set-key (kbd "C-c <down>") 'windmove-down)


(defun my-toggle-window-fixed ()
  "Toggle window as fixed - no auto replaced by another buffer, no split."
  (interactive)
  (let
    ((currwin (get-buffer-window (current-buffer)))
      (wasfixed (window-dedicated-p (get-buffer-window (current-buffer)))))
    (progn
      (set-window-dedicated-p currwin (not wasfixed))
      (setq window-size-fixed (not wasfixed))
      (message "Fixed set to %s" (not wasfixed)))))

(global-set-key (kbd "<f12>") 'my-toggle-window-fixed)


;; customise gdb layout
;;
;; to change tool panels at runtime, ensure it does not disrupt the layout by setting appropriate windows to fixed:
;; in the main window, set it to fixed (using my-toggle-window-fixed)
;; in the tool window we want to change, set it to not fixed
;; in the tool window, swap the buffer
;;
;; if using evil mode, should chnage to emacs mode for tool panels
;; that means evil mode window movement doesn't work. have to use "C-x o" to cycle through each.
;;
(defun my-set-gdb-layout(&optional c-buffer)
  (if (not c-buffer)
      (setq c-buffer (window-buffer (selected-window)))) ;; save current buffer

  ;; from http://stackoverflow.com/q/39762833/846686
  (set-window-dedicated-p (selected-window) nil) ;; unset dedicate state if needed
  (switch-to-buffer gud-comint-buffer)
  (delete-other-windows)

  (let* (
         (w-source (selected-window))
         (w-gdb (split-window w-source (floor(* 0.8 (window-body-height))) 'above))
         (w-breakpoints (split-window w-gdb nil 'right))
         (w-stack (split-window w-source (floor(* 0.7 (window-body-height))) 'below))
         (w-io (split-window w-stack (floor(* 0.4 (window-body-width))) 'right))
;         (w-shell (split-window w-stack (floor(* 0.4 (window-body-width))) 'right))
;         (w-locals (split-window w-gdb nil 'above)) ;; right middle bottom
;         (w-io (split-window w-source (floor(* 0.9 (window-body-height))) 'below))) ;; left bottom
        )
    (set-window-buffer w-io (gdb-get-buffer-create 'gdb-inferior-io))
    (set-window-dedicated-p w-io t)
    (set-window-buffer w-breakpoints (gdb-get-buffer-create 'gdb-breakpoints-buffer))
    (set-window-dedicated-p w-breakpoints t)
    (set-window-buffer w-stack (gdb-get-buffer-create 'gdb-stack-buffer))
    (set-window-dedicated-p w-stack t)
    (set-window-buffer w-gdb gud-comint-buffer)
    (set-window-dedicated-p w-gdb t)
;    (set-window-buffer w-shell "*shell*")
;    (set-window-dedicated-p w-shell t)
    
    (select-window w-source)
    (set-window-buffer w-source c-buffer)
))
(defadvice gdb (around args activate)
  "Change the way to gdb works."
  (setq global-config-editing (current-window-configuration)) ;; to restore: (set-window-configuration c-editing)
  (let (
        (c-buffer (window-buffer (selected-window))) ;; save current buffer
       )
    ad-do-it
    (my-set-gdb-layout c-buffer))
  )
(defadvice gdb-reset (around args activate)
  "Change the way to gdb exit."
  ad-do-it
  (set-window-configuration global-config-editing))


;; wrapper to make enlarge-window give prompts
;;
(defun my-resize-window-width (argsize)
  "Resize window width interactively"
  (interactive "nNew size:")
  (enlarge-window argsize t))
(defun my-resize-window-height (argsize)
  "Resize window height interactively"
  (interactive "nNew size:")
  (enlarge-window argsize))

(global-set-key (kbd "C-c w w") 'my-resize-window-width)
(global-set-key (kbd "C-c w h") 'my-resize-window-height)


;; custom keys for quick resize
;; C-<symbol> keys don't seem to work in terminal, so use normal keys.
;; put under my-mode as C mode already have these defined
;;
(define-key my-mode-map (kbd "C-c C-l") 'enlarge-window-horizontally)
(define-key my-mode-map (kbd "C-c C-k") 'enlarge-window)


(defun my-match-paren (&optional arg)
	"Go to the matching paren if on a paren."
	(interactive "p")
	(cond ((looking-back "\\s\(") (forward-list 1) (backward-char 1))
		((looking-at "\\s\)") (forward-char 1) (backward-list 1))
;;		(t (self-insert-command (or arg 1)))
	)
)
(global-set-key [(meta ?p)] 'my-match-paren)

(defun my-minimize-window ()
	"Minizie window vertically"
	(interactive)
	(shrink-window (- (window-height) window-min-height))
)
(global-set-key (kbd "C-c C-c _") 'my-minimize-window)

(defun my-minimize-window-horizontally ()
	"Minizie window horizontally"
	(interactive)
	(shrink-window-horizontally (- (window-width) window-min-width))
)
(global-set-key (kbd "C-c C-c |") 'my-minimize-window-horizontally)

(defun my-rename-file-and-buffer (new-name)
  "Renames both current buffer and file it's visiting to NEW-NAME."
  (interactive "sNew name: ")
  (let ((name (buffer-name))
    (filename (buffer-file-name)))
    (if (not filename)
    (message "Buffer '%s' is not visiting a file!" name)
      (if (get-buffer new-name)
      (message "A buffer named '%s' already exists!" new-name)
    (progn
      (rename-file name new-name 1)
      (rename-buffer new-name)
      (set-visited-file-name new-name)
      (set-buffer-modified-p nil))))))
(global-set-key (kbd "C-c C-f") 'my-rename-file-and-buffer)

(defun my-save-and-compile ()
  "Save current buffer and compile."
  (interactive "")
  (save-buffer 0)
  (compile "make -k"))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; plugin settings

;; uniquify - show parent dir instead of <1> <2> suffix for same name file
(require 'uniquify)
(setq uniquify-buffer-name-style 'forward)


;; ediff
(setq ediff-split-window-function 'split-window-horizontally)
(setq ediff-window-setup-function 'ediff-setup-windows-plain)


;; recentf - show recently used files (closed)
(require 'recentf)
(recentf-mode 1)
(setq recentf-max-menu-items 25)
; no need with helm-mini. let projectile use this binding
;(global-set-key "\C-c\ \C-r" 'recentf-open-files)


; shell- cap num lines to keep to comint-buffer-maximum-size
; needed as i normally use log tail in shell to see progress
(add-hook 'comint-output-filter-functions 'comint-truncate-buffer)


(require 'gud)
(setq gdb-show-main t)
; by default this keeps popping up in a new window even if you close. disable pop up
(setq gdb-display-io-nopopup t)
; keys in source code buffer
(defun my-gdb-kb ()
  "Keybindings in C/C++ source for GDB"
  (local-set-key (kbd "C-c b") 'gud-break)
  (local-set-key (kbd "C-c d") 'gud-remove)
  (local-set-key (kbd "C-c u") 'gud-print))
(add-hook 'c-mode-common-hook 'my-gdb-kb)
; keys in gdb buffer
(define-key gud-mode-map (kbd "<f5>") 'gud-step)
(define-key gud-mode-map (kbd "<f6>") 'gud-next)
(define-key gud-mode-map (kbd "<f7>") 'gud-finish)
(define-key gud-mode-map (kbd "<f8>") 'gud-cont)


(require 'helm)
; deprecated?
;(require 'helm-config)
;; co: i don't use
;(global-set-key (kbd "C-c h") 'helm-command-prefix)
(global-unset-key (kbd "C-x c"))
; override emacs' default
(global-set-key (kbd "M-x") 'helm-M-x)
(global-set-key (kbd "C-x C-f") 'helm-find-files)
; find in file (emacs occur is "M-s o", not friendly)
(global-set-key (kbd "C-c C-f") 'helm-occur)
; also includes recentf. to move to next section use "C-o"
(global-set-key (kbd "C-x b") 'helm-mini)
;; co: split within is not good if current window is already small
;(setq helm-split-window-in-side-p t)
; these have no effect in terminal mode
(setq helm-display-function #'helm-display-buffer-in-own-frame)
(setq helm-display-buffer-reuse-frame t)
(setq helm-use-undecorated-frame-option t)
; in terminal mode, just use full frame
(setq helm-full-frame t)
(setq helm-move-to-line-cycle-in-source t)
(setq helm-ff-file-name-history-use-recentf t)
(setq helm-echo-input-in-header-line t)
(helm-mode 1)
; add *hgrep* to same-window-buffer-names

;; co: no need for projectile for non-project specific editing
;(require 'projectile)
;(define-key projectile-mode-map (kbd "s-p") 'projectile-command-map)
;(define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)
;(projectile-mode +1)
;(setq projectile-completion-system 'helm)
;(helm-projectile-on)
;; map most commonly used ones, similar to Eclipse bindings
;(global-set-key (kbd "C-c C-h") 'helm-projectile-grep)
;(global-set-key (kbd "C-c C-r") 'helm-projectile-find-file)
;(define-key my-mode-map (kbd "C-c C-r") 'helm-projectile-find-file)
;; disable auto dedect. to add project manually, call projectile-add-known-project
;(setq projectile-track-known-projects-automatically nil)
;; if above still doesn't work, below is another workaround to pin the project
;(defvar my-projectile-main-project "/home/ken/foo")
;(defun my-use-main-project (&rest args)
;  "Skip calling `projectile-project-root' when there is a main project defined."
;  (when my-projectile-main-project
;    my-projectile-main-project))
;(advice-add #'projectile-project-root :before-until #'my-use-main-project)
;(add-to-list 'projectile-globally-ignored-directories ".idea")
;(add-to-list 'projectile-globally-ignored-files "libfoo*")


(setq evil-toggle-key "C-c v")
(setq evil-want-C-u-scroll t)
(require 'evil)
(evil-mode 1)
; keep search highlight until next search like vim
(evil-select-search-module 'evil-search-module 'evil-search)
; in terminal mode, prevent Esc being treated as Meta, which requires a delay before taking effect
; also need tmux setting: set -sg escape-time 0
(setq evil-esc-delay 0)
; doesn't work in terminal mode
;(setq evil-emacs-state-cursor '("yellow" bar))
;(setq evil-insert-state-cursor '("yellow" bar))
; bg and fg seem inverted, maybe due to terminal mode
(setq
  evil-normal-state-tag (propertize " <N> " 'face '((:foreground "DarkGoldenrod2" :background "black")))
  evil-emacs-state-tag (propertize " <E> " 'face '((:foreground "SkyBlue2" :background "black")))
  evil-insert-state-tag (propertize " <I> " 'face '((:foreground "chartreuse3" :background "black")))
  evil-replace-state-tag (propertize " <R> " 'face '((:foreground "chocolate" :background "black")))
  evil-motion-state-tag (propertize " <M> " 'face '((:foreground "plum3" :background "black")))
  evil-visual-state-tag (propertize " <V> " 'face '((:foreground "gray" :background "black")))
  evil-operator-state-tag (propertize " <O> " 'face '((:foreground "sandy brown" :background "black"))))



;; eshell
(setq eshell-prompt-function (lambda () (concat (getenv "USERNAME") " " (format-time-string "%e/%m %H:%M") " $ ")))
(setq eshell-save-history-on-exit t)
(defun eshell/clear ()
	"Type 'clear' in eshell to clear the eshell buffer."
	(interactive)
	(let ((inhibit-read-only t))
		(erase-buffer)
    (process-send-string nil "\n")))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; stuff added by Custom

; below commented out is added by custom, but just duplicating here for comparison if it doesn't work 
;(custom-set variables
;  '(package-selected-packages
;    (quote
;      (magit helm-ag helm-projectile projectile evil helm))))

(put 'upcase-region 'disabled nil)

(put 'dired-find-alternate-file 'disabled nil)

(put 'erase-buffer 'disabled nil)

