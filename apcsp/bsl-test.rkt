#lang racket/base
;; Tests for #lang apcsp/bsl: the number signatures accept only what the
;; matching predicates accept, so Rational agrees with rational? and so on.
;; Remember that BSL reads 2.0 as exact; only #i literals and results like
;; (sqrt 2) are inexact.
(require rackunit
         (only-in deinprogramm/signature/signature
                  apply-signature exn:fail:contract:signature?)
         (only-in "bsl.rkt"
                  Rational Integer Natural Real Number
                  rational? integer? natural?))

(define (accepts? sig val)
  (with-handlers ([exn:fail:contract:signature? (lambda (e) #f)])
    (apply-signature sig val)
    #t))

(define samples (list 0 3 -3 1/3 -1/3 #i2.0 #i-2.0 #i0.5 (sqrt 2) +i))

(test-case "Rational matches rational?"
  (for ([x samples])
    (check-equal? (accepts? Rational x) (rational? x) (format "~v" x))))

(test-case "Integer matches integer?"
  (for ([x samples])
    (check-equal? (accepts? Integer x) (integer? x) (format "~v" x))))

(test-case "Natural matches natural?"
  (for ([x samples])
    (check-equal? (accepts? Natural x) (natural? x) (format "~v" x))))

(test-case "the exact number signatures reject inexact numbers"
  (check-false (accepts? Rational (sqrt 2)))
  (check-false (accepts? Integer #i2.0))
  (check-false (accepts? Natural #i3.0)))

(test-case "Real and Number still accept inexact numbers"
  (check-true (accepts? Real (sqrt 2)))
  (check-true (accepts? Real #i2.0))
  (check-true (accepts? Number (sqrt 2)))
  (check-true (accepts? Number +i)))
