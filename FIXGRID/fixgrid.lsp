;;; ------------------------------------------------------------
;;; FIXGRID – Draw internal grid lines for electrical fixture layout
;;; Usage:
;;;   1) Run FIXGRID
;;;   2) Pick two opposite rectangle corners
;;;   3) Enter X points (>=1) and Y points (>=1)
;;;   4) Program doubles them to divisions and draws grid lines INSIDE
;;; Notes: Everything is created on the CURRENT layer
;;; ------------------------------------------------------------

(defun _ask>=1 (msg / v)
  (while
    (progn
      (setq v (getint (strcat "\n" msg " (>=1): ")))
      (or (null v) (< v 1))
    )
    (prompt "\nEnter an integer >= 1.")
  )
  v
)

(defun _mkline (p1 p2 lay)
  (entmake (list
    '(0 . "LINE")
    (cons 8 lay)
    (cons 10 p1)
    (cons 11 p2)
  ))
)

(defun c:FIXGRID (/ p1 p2 xmin xmax ymin ymax xpts ypts xdiv ydiv dx dy xi yi cl)
  (prompt "\nFIXGRID: Pick two opposite corners of the rectangle.")
  (setq p1 (getpoint "\nFirst corner: "))
  (if (not p1) (progn (prompt "\nCanceled.") (princ)))

  (setq p2 (getpoint "\nOpposite corner: "))
  (if (not p2) (progn (prompt "\nCanceled.") (princ)))

  ;; Bounds
  (setq xmin (min (car p1) (car p2)))
  (setq xmax (max (car p1) (car p2)))
  (setq ymin (min (cadr p1) (cadr p2)))
  (setq ymax (max (cadr p1) (cadr p2)))

  ;; Inputs (points) and convert to doubled divisions
  (setq xpts (_ask>=1 "How many X points?"))
  (setq ypts (_ask>=1 "How many Y points?"))
  (setq xdiv (* 2 xpts))
  (setq ydiv (* 2 ypts))

  ;; Step sizes
  (setq dx (/ (- (float xmax) (float xmin)) (float xdiv)))
  (setq dy (/ (- (float ymax) (float ymin)) (float ydiv)))

  (setq cl (getvar "CLAYER"))

  ;; Vertical grid lines (inside only)
  (setq xi 1)
  (while (< xi xdiv)
    (_mkline (list (+ xmin (* dx xi)) ymin 0.0)
             (list (+ xmin (* dx xi)) ymax 0.0)
             cl)
    (setq xi (1+ xi))
  )

  ;; Horizontal grid lines (inside only)
  (setq yi 1)
  (while (< yi ydiv)
    (_mkline (list xmin (+ ymin (* dy yi)) 0.0)
             (list xmax (+ ymin (* dy yi)) 0.0)
             cl)
    (setq yi (1+ yi))
  )

  (prompt (strcat
    "\nFIXGRID: Done. Grid created for "
    (itoa xpts) " x " (itoa ypts) " points (using "
    (itoa xdiv) " x " (itoa ydiv) " divisions) on layer \"" cl "\"."
  ))
  (princ)
)

(princ "\nCommand loaded: FIXGRID. Pick 2 corners, enter X/Y points; grid created on current layer.\n")
