Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745928;
	b=FXubASvym/Q35GGgCHh4AxIgcFo7EuKHCWr5LHwbQ9quDXEDRVAz6Oo0fMruDmvtbQOJ
	 l8TV2NafCtrrlzcZ0sy+aYlSv9aCpDo4WUj5vC4JKRN4RynpFRiT/I6v16Coh//gwbRNU
	 wtMkng5cNDEIEM9Vlroa8VaAnnxRz1aPh4RAFK+HYyTa/LB7zIc5JZ8J0xB6Gxr35g/Cd
	 SQcSWxp6MnA9WlYUZUiqqyNMCCnK+6z9f0jpnD5iTD2TxUQ/O7IHxRb2mNcsfxMM1beey
	 NKjXzRiSyB3y7qxxzorZqIcuGZubwKRxjYxPEc6mw4wg21v5YlTNivd9whck3zGRNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m3oWNvJNrXZV2TRT6YOtISg50fZyTyM7I4LPgD5+EAg=;
	b=X3nlQ5V+zqYu530DgHiEmaO8ZE6s0XSO0/RREomr9j6E1b0yhkAOatkObU1P117EH3bw
	 WjK45a6QoXp2b0z7vwH9uxtAukhQq2gAoFLJHdWcfbdziRe3NMkmLhqSlIem4k79l8hLH
	 nQe9G108U+1iefd9oBbsFBhNUsWpaDLUnFQuriJdP+vVD8NnKCB2C64VX3e0GHX9inkO1
	 jdh7vdghOJGyPro11VROplAJF+Q9u6WkI3OU3+pWs5LS2x8aQAdzomoLVTrXSISs+LEmw
	 LvmLCv5lQrqw1bUpcOSyDPxEX20qzrTCYLowcdakmiLGgEZr0JkObhsHZ9M0PbD3AiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZcTn1RR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9B5606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZcTn1RR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759231F0092B;
	Tue,  8 Dec 2026 16:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745928;
	bh=m3oWNvJNrXZV2TRT6YOtISg50fZyTyM7I4LPgD5+EAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mZcTn1RR90LVIk7Y6//4hdWIHQfelHlYS1jQUY0KJFIX124eSjlTXty9nTqarRwwO
	 SV8QeszsEgx385xh+Gv92fHQW0r679nJKCprVvETxezCoqwFNNPGBb+R3TFh53ykMO
	 HXim7zNCFRkTalitHOnlxjuZHgZ/4vKmBX1CjZvNh++4KUAkWYIDHC4Q6Fch+0dW5S
	 YeUs0DpCII8YJnBwWYpbqiRYnO4GxIfWS3f2GDM7RIdqTuroiR3B5wUe1/b+lFWBiQ
	 4Y7vjdgC5S3uLyLm7wvlieQzcgpz1B7UP2Os5f03BnKZZNa9FR499EJgH3+Bxkmn9F
	 ndJ5dPBvw4kPg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] block: remove bio_add_zone_append_page
Date: Tue,  8 Dec 2026 11:05:25 -0500
Message-ID: <20261208160452.2729426-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120753-clay-twiddle-5e6d@gregkh>
References: <2026120753-clay-twiddle-5e6d@gregkh>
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

[ Upstream commit f187b9bf1a639090893c31030ddb60f9beae23f0 ]

This is only used by the nvmet zns passthrough code, which can trivially
just use bio_add_pc_page and do the sanity check for the max zone append
limit itself.

All future zoned file systems should follow the btrfs lead and let the
upper layers fill up bios unlimited by hardware constraints and split
them to the limits in the I/O submission handler.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Link: https://lore.kernel.org/r/20241030051859.280923-3-hch@lst.de
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: 7c1b4ba4988f ("nvmet: bound zone append to BIO_MAX_VECS segments")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bio.c               | 33 ---------------------------------
 drivers/nvme/target/zns.c | 21 +++++++++++++--------
 include/linux/bio.h       |  2 --
 3 files changed, 13 insertions(+), 43 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index a081e2ddf9cf8..2b1c88b49bd50 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1064,39 +1064,6 @@ int bio_add_pc_page(struct request_queue *q, struct bio *bio,
 }
 EXPORT_SYMBOL(bio_add_pc_page);
 
-/**
- * bio_add_zone_append_page - attempt to add page to zone-append bio
- * @bio: destination bio
- * @page: page to add
- * @len: vec entry length
- * @offset: vec entry offset
- *
- * Attempt to add a page to the bio_vec maplist of a bio that will be submitted
- * for a zone-append request. This can fail for a number of reasons, such as the
- * bio being full or the target block device is not a zoned block device or
- * other limitations of the target block device. The target block device must
- * allow bio's up to PAGE_SIZE, so it is always possible to add a single page
- * to an empty bio.
- *
- * Returns: number of bytes added to the bio, or 0 in case of a failure.
- */
-int bio_add_zone_append_page(struct bio *bio, struct page *page,
-			     unsigned int len, unsigned int offset)
-{
-	struct request_queue *q = bdev_get_queue(bio->bi_bdev);
-	bool same_page = false;
-
-	if (WARN_ON_ONCE(bio_op(bio) != REQ_OP_ZONE_APPEND))
-		return 0;
-
-	if (WARN_ON_ONCE(!bdev_is_zoned(bio->bi_bdev)))
-		return 0;
-
-	return bio_add_hw_page(q, bio, page, len, offset,
-			       queue_max_zone_append_sectors(q), &same_page);
-}
-EXPORT_SYMBOL_GPL(bio_add_zone_append_page);
-
 /**
  * __bio_add_page - add page(s) to a bio in a new segment
  * @bio: destination bio
diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 0b0ee555d78b5..90eb3337c9c4a 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -554,6 +554,7 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	u16 status = NVME_SC_SUCCESS;
 	unsigned int total_len = 0;
 	struct scatterlist *sg;
+	u32 data_len = nvmet_rw_data_len(req);
 	struct bio *bio;
 	int sg_cnt;
 
@@ -561,6 +562,13 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (data_len >
+	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (!req->sg_cnt) {
 		nvmet_req_complete(req, 0);
 		return;
@@ -593,20 +601,17 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 		bio->bi_opf |= REQ_FUA;
 
 	for_each_sg(req->sg, sg, req->sg_cnt, sg_cnt) {
-		struct page *p = sg_page(sg);
-		unsigned int l = sg->length;
-		unsigned int o = sg->offset;
-		unsigned int ret;
+		unsigned int len = sg->length;
 
-		ret = bio_add_zone_append_page(bio, p, l, o);
-		if (ret != sg->length) {
+		if (bio_add_pc_page(bdev_get_queue(bio->bi_bdev), bio,
+				sg_page(sg), len, sg->offset) != len) {
 			status = NVME_SC_INTERNAL;
 			goto out_put_bio;
 		}
-		total_len += sg->length;
+		total_len += len;
 	}
 
-	if (total_len != nvmet_rw_data_len(req)) {
+	if (total_len != data_len) {
 		status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
 		goto out_put_bio;
 	}
diff --git a/include/linux/bio.h b/include/linux/bio.h
index 104a68749ab1e..e6a74423a0004 100644
--- a/include/linux/bio.h
+++ b/include/linux/bio.h
@@ -434,8 +434,6 @@ bool __must_check bio_add_folio(struct bio *bio, struct folio *folio,
 				size_t len, size_t off);
 extern int bio_add_pc_page(struct request_queue *, struct bio *, struct page *,
 			   unsigned int, unsigned int);
-int bio_add_zone_append_page(struct bio *bio, struct page *page,
-			     unsigned int len, unsigned int offset);
 void __bio_add_page(struct bio *bio, struct page *page,
 		unsigned int len, unsigned int off);
 void bio_add_folio_nofail(struct bio *bio, struct folio *folio, size_t len,
-- 
2.53.0

