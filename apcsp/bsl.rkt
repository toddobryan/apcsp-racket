#lang racket/base
;; The module language behind #lang apcsp/bsl: htdp/bsl plus private/extras.rkt,
;; and local from ISL. htdp/bsl's mixed is renamed OneOf.
;; Where the two export the same name, the extras win.
(require (for-syntax racket/base)
         (except-in lang/htdp-beginner rational? integer? image? eof-object?
                    Rational Integer Natural mixed)
         (only-in lang/htdp-beginner [mixed OneOf])
         "private/extras.rkt"
         (only-in lang/htdp-intermediate local))
(provide (all-from-out lang/htdp-beginner "private/extras.rkt"
                       lang/htdp-intermediate)
         mixed)

;; Leaving mixed unbound is not enough: htdp/bsl's signature parser matches an
;; unbound identifier by name, so (mixed ...) would still work in a signature.
;; The error names only the identifier: inside a signature the rest of the form
;; has already been expanded into htdp/bsl's internals.
(define-syntax (mixed stx)
  (define id (syntax-case stx () [(id . _) #'id] [id #'id]))
  (raise-syntax-error #f "use OneOf instead" id))
