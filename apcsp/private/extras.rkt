#lang racket
(require deinprogramm/signature/signature-syntax
         deinprogramm/signature/signature
         deinprogramm/signature/signature-english
         mzlib/pconvert
         2htdp/image
         2htdp/universe
         lang/posn
         rackunit
         (only-in picturing-programs
                  flip-main flip-other
                  rotate-cw rotate-ccw rotate-180
                  crop-top crop-bottom crop-left crop-right
                  pic:bloch pic:book pic:calendar pic:hacker
                  pic:hieroglyphics pic:scheme-logo pic:stick-figure))

(print-boolean-long-form #f)
(abbreviate-cons-as-list #t)


(provide ε
         sin-deg cos-deg tan-deg
         Rational Integer Natural
         Image Color
         Mode XPlace YPlace Angle PulledPoint
         SideCount StepCount Posn Pen PenStyle PenCap PenJoin
         MouseEvent PadEvent KeyEvent
         (rename-out [exact-rational? rational?]
                     [exact-integer? integer?]
                     [exact-nonnegative-integer? natural?])
         read eof-object?
         (all-from-out 2htdp/image 2htdp/universe picturing-programs))


(define ε 0.000000000001)

(define (exact-rational? x)
  (and (rational? x) (exact? x)))

; htdp/bsl's versions accept inexact numbers; these match rational?, integer?,
; and natural? as renamed above.
(define Rational (signature Rational (predicate exact-rational?)))
(define Integer (signature Integer (predicate exact-integer?)))
(define Natural (signature Natural (predicate exact-nonnegative-integer?)))

(define (sin-deg degrees)
  (sin (degrees->radians degrees)))

(define (cos-deg degrees)
  (cos (degrees->radians degrees)))

(define (tan-deg degrees)
  (tan (degrees->radians degrees)))

; deinprogramm/sdp/image.rkt
(define Image (signature Image (predicate image?)))
(define Color (signature Color (predicate image-color?)))
(define Mode (signature Mode (predicate mode?)))
(define YPlace (signature YPlace (predicate y-place?)))
(define XPlace (signature XPlace (predicate x-place?)))
(define Angle (signature Angle (predicate angle?)))
(define PulledPoint (signature PulledPoint (predicate pulled-point?)))
(define SideCount (signature SideCount (predicate side-count?)))
(define StepCount (signature StepCount (predicate step-count?)))
(define Posn (signature Posn (predicate real-valued-posn?)))
(define Pen (signature Pen (predicate pen?)))
(define PenStyle (signature PenStyle (predicate pen-style?)))
(define PenCap (signature PenCap (predicate pen-cap?)))
(define PenJoin (signature PenJoin (predicate pen-join?)))
; deinprogramm/sdp/universe.rkt
(define MouseEvent
  (signature MouseEvent
             (enum "button-down" "button-up" "drag" "move" "enter" "leave")))
(define PadEvent
  (signature PadEvent
             (enum "left" "right" "up" "down" "w" "s" "a" "d" " " "shift" "rshift")))

(define KeyEvent (signature KeyEvent (predicate key-event?)))
