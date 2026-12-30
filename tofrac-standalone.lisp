; Convert decimal number to fraction in lowest terms.

;; Disallow tricks like #.(exit) from allowing people to run arbitrary code.
(setf *read-eval* nil)

(defun myexit ()
   #+miser (miser-sys:exit)
   #-miser (exit))

(defun help () (format t "Print decimal numbers as fractions in lowest terms.~%") (myexit))

(defun read-float (str)
  (let ((res (read-from-string str)))
    (if (realp res)
        res
        nil)))

(defun doit (argv)
  (dolist (elt argv)
    (let ((val (read-float elt)))
      (if val
          (progn (princ (rationalize val)) (terpri))
          (format *error-output* "tofrac: ~G not a number.~%" elt)))))

(defun main (argv)
  (cond ((= (length argv) 0) (help))
        ((= (length argv) 1)
         (if (or (equal (car argv) "-h")
                 (equal (car argv) "--help"))
             (help)
             (doit argv)))
        (t (doit argv))))

(defun mymain ()
    #+clisp (main ext:*args*)
    #+sbcl  (main (cdr sb-ext:*posix-argv*))
    #+miser (main (cdr miser-sys:*command-line*))
    #-(or sbcl clisp miser) (error "Unsupported implementation"))

#+miser (miser-exe:save-executable "tofrac" :toplevel 'mymain :level 3)
