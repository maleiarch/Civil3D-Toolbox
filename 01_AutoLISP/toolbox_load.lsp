;;; toolbox_load.lsp
;;; Loads the Civil3D Toolbox plugins from the 06_Releases folder.
;;; Civil 3D 2027.
;;;
;;; After loading:
;;;   BATCHCLEAN   opens the Batch Cleanup window
;;;   LETTERS      places letters from a picked point
;;;   TOOLBOXLOAD  loads the plugins again, or asks for the folder
;;;                if it has not been found yet

;; To add a plugin, add its file name here.
(setq tbx:plugins '("BatchCleanup.dll" "Letters.dll"))

;; Add a closing backslash to a folder path if it has none.
(defun tbx:slash (dir)
  (if (member (substr dir (strlen dir) 1) '("\\" "/"))
    dir
    (strcat dir "\\")
  )
)

;; Return dir, with a closing backslash, if it holds the first plugin.
(defun tbx:check (dir)
  (if (and dir
           (/= dir "")
           (findfile (strcat (tbx:slash dir) (car tbx:plugins)))
      )
    (tbx:slash dir)
  )
)

;; Find the plugin folder: first the remembered one, then 06_Releases
;; next to this file's folder, then the support file search path.
(defun tbx:find (/ self dll)
  (setq self (findfile "toolbox_load.lsp")
        dll  (findfile (car tbx:plugins))
  )
  (cond
    ((tbx:check (getenv "Civil3DToolboxDir")))
    ;; "if", not "and": in AutoLISP "and" returns T, not the folder.
    ((if self
       (tbx:check
         (strcat (tbx:slash (vl-filename-directory self))
                 "..\\06_Releases"
         )
       )
     )
    )
    ((if dll (tbx:check (vl-filename-directory dll))))
  )
)

;; Ask for the folder by picking the first plugin, and remember it.
(defun tbx:ask (/ file dir)
  (setq file (getfiled (strcat "Select " (car tbx:plugins) " in 06_Releases")
                       (car tbx:plugins)
                       "dll"
                       0
             )
  )
  (if (and file (setq dir (tbx:check (vl-filename-directory file))))
    (setenv "Civil3DToolboxDir" dir)
  )
  dir
)

;; Load every plugin from dir.
(defun tbx:load (dir / path)
  (foreach name tbx:plugins
    (if (setq path (findfile (strcat dir name)))
      (command "_.NETLOAD" path)
      (princ (strcat "\nCivil3D Toolbox: " name " not found in " dir))
    )
  )
  ;; The blackboard is shared by all drawings in this session.
  (vl-bb-set 'tbx:done T)
)

(defun c:TOOLBOXLOAD (/ dir)
  (if (setq dir (cond ((tbx:find)) ((tbx:ask))))
    (tbx:load dir)
    (princ "\nCivil3D Toolbox: plugin folder not found. Nothing loaded.")
  )
  (princ)
)

;; Load once per session, and never open a dialog on startup.
(if (not (vl-bb-ref 'tbx:done))
  ((lambda (dir)
     (if dir
       (tbx:load dir)
       (princ "\nCivil3D Toolbox: run TOOLBOXLOAD to choose the plugin folder.")
     )
   )
    (tbx:find)
  )
)
(princ)
