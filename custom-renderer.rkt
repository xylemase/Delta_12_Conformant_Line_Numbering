#lang racket
(require scribble/render
         scribble/html-render
         scribble/manual
         scribble/core)

(provide render)

(define (render doc dest)
  (parameterize
      ([current-render-part-number
        (lambda (nums)
          ;; Join section numbers with ".", then append a trailing period
          (string-append (string-join (map number->string nums) ".") "."))])
    (render-doc doc dest)))
