#lang racket/base
(provide bits-per-pixel texture-vram-bytes)

(define (bits-per-pixel fmt)
  (case fmt
    [(rgba8) 32.0]
    [(bc1) 4.0]
    [(bc3 bc7 astc-4x4) 8.0]
    [(astc-6x6) 3.56]
    [(astc-8x8) 2.0]
    [else 32.0]))

(define (texture-vram-bytes w h [fmt 'bc7] [mipmaps? #t])
  (define base (* w h (/ (bits-per-pixel fmt) 8.0)))
  (inexact->exact (ceiling (if mipmaps? (* base (/ 4.0 3.0)) base))))
