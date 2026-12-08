Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758454;
	b=ztalSriqOvtEJ2YObaLtE36Vji3UAJoAdA5dWLcWvgonC+vidKIU9v6R7XVNsm4shnlK
	 w4WLA+d6UqBxchhhZbez9FVRWxeCUa9EsUu2tFYWig4vEFykC87f7nkUGBI7eGn68i8ep
	 4tXw8emyT9gacH+Y6hjqrHmkQ3iwH43URbQoHeR0RFIYGL+OkqdZ5mI+JbxYHnI2P4Tuu
	 8sBjB3l3ZSrls6GU9zF4yfEI6xejnBFK2ohA9ontohNbXpPyQqQyg6Lqyo5lKd4Bg0arb
	 oXvkect6cvMNfyEMD1tW5O8GKstQz6A8BVHLoEh5SC7h5m3gcjwB6WNbF1iOIt/CGkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FmQT/CFL7ajCa7WOIDv7wbozT0bZ7ZCzrUGQjg5zNE4=;
	b=cXyn16k6kLx64n+OE2Tx0X3JtO3Bq80F3slvhxIGioKQ6BI99CQ4NEyDEiXj7APt+dgh
	 Fz1iBkUb85pfaYyl7JAWWC8wEefVjMGmnSSovCzGTjP08TpXrKWVDIINzl+zUA69H9hy2
	 0cD0mINSolnTN6hMpJWJTMw3gQbzCXIKQNp4Z+AyBVfZSPxAf3SB6QN4bloCcwg6na5Vv
	 fuderkqSdzmyj5mJzesfWywtnVhZoQKhR/VEk+6p14NpEEs90cxoF7LknRmzm5g2md0Rz
	 J0LuMi7gLK2Nf/Pz9iBwLJ8DPK/dD0cd0UaU5NOovz3KopQmWe3tt6LsAb0GpmuoWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaVt5U6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5134A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaVt5U6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D715D1F00A04;
	Tue,  8 Dec 2026 19:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758453;
	bh=FmQT/CFL7ajCa7WOIDv7wbozT0bZ7ZCzrUGQjg5zNE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NaVt5U6G/zHBlrjI/ftI5jv+lyHPelXI3Jj3xVIWjjkVsdutCd+TWyTCWovHoF2j4
	 9tMKrC185S7G2R0MuP7z+hh5WZNbrSBg+h4WX+GA99rEgHQl8z3RclfOOEvtAA0Q/H
	 BLb8sdCcyKKiUmPif0P/M5AhEZHxxmKeuF3wbIt17ckkXqZjdaUfc4FonX/JNy04U7
	 HN1VbWNUuGRRQQ3qYMWjcJjqT9afuBRG2NJLL/BzQtxnwFznQYZu2qoS8sQ7v3cPtc
	 gRE4CIMOPu+aP5/vviUzlOvWD7zpMxMECs0AuKHt0JslZnkWOibu2J52aSPh3HfGBP
	 rUnNuCsdQjJjA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Anuj Gupta <anuj20.g@samsung.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/5] block: add a BIO_MAX_SIZE constant and use it
Date: Tue,  8 Dec 2026 14:34:07 -0500
Message-ID: <20261208193352.3547890-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208193352.3547890-1-sashal@kernel.org>
References: <2026120848-retake-prize-6a37@gregkh>
 <20261208193352.3547890-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Christoph Hellwig <hch@lst.de>

[ Upstream commit fa0bdd45d7e3703826ea75f5fe3359865d75c319 ]

Currently the only constant for the maximum bio size is BIO_MAX_SECTORS,
which is in units of 512-byte sectors, but a lot of user need a byte
limit.

Add a BIO_MAX_SIZE constant, redefine BIO_MAX_SECTORS in terms of it, and
switch all bio-related uses of UINT_MAX for the maximum size to use the
symbolic names instead.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Martin K. Petersen <martin.petersen@oracle.com>
Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Anuj Gupta <anuj20.g@samsung.com>
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: f6ce3d09d648 ("block: fix discard alignment for non-power-of-two granularities")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bio.c               | 10 +++++-----
 block/blk-lib.c           |  9 ++++-----
 block/blk-merge.c         |  8 ++++----
 include/linux/blk_types.h |  3 ++-
 4 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index addb13a7d3654..4f65462525761 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -898,7 +898,7 @@ static inline bool bio_full(struct bio *bio, unsigned len)
 {
 	if (bio->bi_vcnt >= bio->bi_max_vecs)
 		return true;
-	if (bio->bi_iter.bi_size > UINT_MAX - len)
+	if (bio->bi_iter.bi_size > BIO_MAX_SIZE - len)
 		return true;
 	return false;
 }
@@ -1095,7 +1095,7 @@ int bio_add_page(struct bio *bio, struct page *page,
 
 	if (WARN_ON_ONCE(bio_flagged(bio, BIO_CLONED)))
 		return 0;
-	if (bio->bi_iter.bi_size > UINT_MAX - len)
+	if (bio->bi_iter.bi_size > BIO_MAX_SIZE - len)
 		return 0;
 
 	if (bio->bi_vcnt > 0) {
@@ -1121,7 +1121,7 @@ void bio_add_folio_nofail(struct bio *bio, struct folio *folio, size_t len,
 {
 	unsigned long nr = off / PAGE_SIZE;
 
-	WARN_ON_ONCE(len > UINT_MAX);
+	WARN_ON_ONCE(len > BIO_MAX_SIZE);
 	__bio_add_page(bio, folio_page(folio, nr), len, off % PAGE_SIZE);
 }
 
@@ -1144,7 +1144,7 @@ bool bio_add_folio(struct bio *bio, struct folio *folio, size_t len,
 {
 	unsigned long nr = off / PAGE_SIZE;
 
-	if (len > UINT_MAX)
+	if (len > BIO_MAX_SIZE)
 		return false;
 	return bio_add_page(bio, folio_page(folio, nr), len, off % PAGE_SIZE) > 0;
 }
@@ -1270,7 +1270,7 @@ static int __bio_iov_iter_get_pages(struct bio *bio, struct iov_iter *iter)
 	 * the iov data will be picked up in the next bio iteration.
 	 */
 	size = iov_iter_extract_pages(iter, &pages,
-				      UINT_MAX - bio->bi_iter.bi_size,
+				      BIO_MAX_SIZE - bio->bi_iter.bi_size,
 				      nr_pages, extraction_flags, &offset);
 	if (unlikely(size <= 0))
 		return size ? size : -EFAULT;
diff --git a/block/blk-lib.c b/block/blk-lib.c
index 797e195d90275..d018150dbd129 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -32,7 +32,7 @@ static sector_t bio_discard_limit(struct block_device *bdev, sector_t sector)
 	 * Align the bio size to the discard granularity to make splitting the bio
 	 * at discard granularity boundaries easier in the driver if needed.
 	 */
-	return round_down(UINT_MAX, discard_granularity) >> SECTOR_SHIFT;
+	return round_down(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT;
 }
 
 int __blkdev_issue_discard(struct block_device *bdev, sector_t sector,
@@ -119,8 +119,7 @@ static sector_t bio_write_zeroes_limit(struct block_device *bdev)
 {
 	sector_t bs_mask = (bdev_logical_block_size(bdev) >> 9) - 1;
 
-	return min(bdev_write_zeroes_sectors(bdev),
-		(UINT_MAX >> SECTOR_SHIFT) & ~bs_mask);
+	return min(bdev_write_zeroes_sectors(bdev), BIO_MAX_SECTORS & ~bs_mask);
 }
 
 static int __blkdev_issue_write_zeroes(struct block_device *bdev,
@@ -311,8 +310,8 @@ int blkdev_issue_secure_erase(struct block_device *bdev, sector_t sector,
 	int ret = 0;
 
 	/* make sure that "len << SECTOR_SHIFT" doesn't overflow */
-	if (max_sectors > UINT_MAX >> SECTOR_SHIFT)
-		max_sectors = UINT_MAX >> SECTOR_SHIFT;
+	if (max_sectors > BIO_MAX_SECTORS)
+		max_sectors = BIO_MAX_SECTORS;
 	max_sectors &= ~bs_mask;
 
 	if (max_sectors == 0)
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 1aa2085e1cde4..049e606ca6f82 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -96,13 +96,13 @@ static inline bool req_gap_front_merge(struct request *req, struct bio *bio)
 }
 
 /*
- * The max size one bio can handle is UINT_MAX becasue bvec_iter.bi_size
- * is defined as 'unsigned int', meantime it has to be aligned to with the
+ * The maximum size that a bio can fit has to be aligned down to the
  * logical block size, which is the minimum accepted unit by hardware.
  */
 static unsigned int bio_allowed_max_sectors(const struct queue_limits *lim)
 {
-	return round_down(UINT_MAX, lim->logical_block_size) >> SECTOR_SHIFT;
+	return round_down(BIO_MAX_SIZE, lim->logical_block_size) >>
+			SECTOR_SHIFT;
 }
 
 static struct bio *bio_split_discard(struct bio *bio,
@@ -446,7 +446,7 @@ unsigned int blk_recalc_rq_segments(struct request *rq)
 
 	rq_for_each_bvec(bv, rq, iter)
 		bvec_split_segs(&rq->q->limits, &bv, &nr_phys_segs, &bytes,
-				UINT_MAX, UINT_MAX);
+				UINT_MAX, BIO_MAX_SIZE);
 	return nr_phys_segs;
 }
 
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index b8ef39ca3d74f..accaae3915442 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -325,7 +325,8 @@ struct bio {
 };
 
 #define BIO_RESET_BYTES		offsetof(struct bio, bi_max_vecs)
-#define BIO_MAX_SECTORS		(UINT_MAX >> SECTOR_SHIFT)
+#define BIO_MAX_SIZE		UINT_MAX /* max value of bi_iter.bi_size */
+#define BIO_MAX_SECTORS		(BIO_MAX_SIZE >> SECTOR_SHIFT)
 
 /*
  * bio flags
-- 
2.53.0

