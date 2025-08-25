;; VR Content Registry Contract
;; Manages content registration, quality verification, and metadata

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-CONTENT-NOT-FOUND (err u101))
(define-constant ERR-INVALID-QUALITY-SCORE (err u102))
(define-constant ERR-CONTENT-ALREADY-EXISTS (err u103))

;; Data Variables
(define-data-var next-content-id uint u1)

;; Data Maps
(define-map content-registry
  { content-id: uint }
  {
    creator: principal,
    ipfs-hash: (string-ascii 64),
    title: (string-utf8 100),
    description: (string-utf8 500),
    category: (string-ascii 20),
    quality-score: uint,
    created-at: uint,
    verified: bool
  }
)

(define-map creator-content
  { creator: principal }
  { content-ids: (list 100 uint) }
)

(define-map content-stats
  { content-id: uint }
  {
    downloads: uint,
    ratings-count: uint,
    average-rating: uint
  }
)

;; Public Functions

;; Register new VR content
(define-public (register-content (ipfs-hash (string-ascii 64)) (title (string-utf8 100)) (description (string-utf8 500)) (category (string-ascii 20)))
  (let ((content-id (var-get next-content-id)))
    (asserts! (> (len ipfs-hash) u0) ERR-INVALID-QUALITY-SCORE)
    (asserts! (> (len title) u0) ERR-INVALID-QUALITY-SCORE)

    (map-set content-registry
      { content-id: content-id }
      {
        creator: tx-sender,
        ipfs-hash: ipfs-hash,
        title: title,
        description: description,
        category: category,
        quality-score: u0,
        created-at: block-height,
        verified: false
      }
    )

    (map-set content-stats
      { content-id: content-id }
      {
        downloads: u0,
        ratings-count: u0,
        average-rating: u0
      }
    )

    (let ((creator-contents (default-to { content-ids: (list) } (map-get? creator-content { creator: tx-sender }))))
      (map-set creator-content
        { creator: tx-sender }
        { content-ids: (unwrap! (as-max-len? (append (get content-ids creator-contents) content-id) u100) ERR-INVALID-QUALITY-SCORE) }
      )
    )

    (var-set next-content-id (+ content-id u1))
    (ok content-id)
  )
)

;; Verify content quality (admin only)
(define-public (verify-content (content-id uint) (quality-score uint))
  (let ((content (unwrap! (map-get? content-registry { content-id: content-id }) ERR-CONTENT-NOT-FOUND)))
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (<= quality-score u100) ERR-INVALID-QUALITY-SCORE)

    (map-set content-registry
      { content-id: content-id }
      (merge content { quality-score: quality-score, verified: true })
    )
    (ok true)
  )
)

;; Update content statistics
(define-public (update-content-stats (content-id uint) (new-rating uint))
  (let ((stats (unwrap! (map-get? content-stats { content-id: content-id }) ERR-CONTENT-NOT-FOUND)))
    (asserts! (<= new-rating u5) ERR-INVALID-QUALITY-SCORE)
    (asserts! (> new-rating u0) ERR-INVALID-QUALITY-SCORE)

    (let ((new-count (+ (get ratings-count stats) u1))
          (total-rating (+ (* (get average-rating stats) (get ratings-count stats)) new-rating)))
      (map-set content-stats
        { content-id: content-id }
        {
          downloads: (+ (get downloads stats) u1),
          ratings-count: new-count,
          average-rating: (/ total-rating new-count)
        }
      )
    )
    (ok true)
  )
)

;; Read-only Functions

(define-read-only (get-content (content-id uint))
  (map-get? content-registry { content-id: content-id })
)

(define-read-only (get-content-stats (content-id uint))
  (map-get? content-stats { content-id: content-id })
)

(define-read-only (get-creator-content (creator principal))
  (map-get? creator-content { creator: creator })
)

(define-read-only (get-next-content-id)
  (var-get next-content-id)
)
