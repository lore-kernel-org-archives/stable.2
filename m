Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746656;
	b=vTk9tVjIp1EOlfKVH6oxh42JDP1oVVxvd/zdNStUq/6vAgmR23tMDQv7bIDlrTsd7LXL
	 Wnyo0RK0OskVdu5qFyhycGAepNpXTb+3wfHsPUH8+ykutv3rFxmNUqOKz/5W3Jfu3q40H
	 MXs/CcypKCo+57YXC6eUlBWAA2cQ/wRndD4SprfGozZyQaq5jn0+BHtlS+XH60ANnSsMu
	 rofve1JioDFa3GzUwhsMQHq2yOBIyFmOz95mcVeDDaOnfUPRSaustB9ShivBUoYFCzQBy
	 qLZF3hcyHTMUKIHIZ7G6na7a0fwXUeSkbuGsY3dzloTqJ8XvlfavHtTko7oEO4ivvVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zs169OZm4DzYfOV2i1m8r42M+J2OVMCdF2SA5otg7m8=;
	b=tPNhmNH1DGTT2o/7WlImGvo8HeG7OpnTbIq+13fFLVYW4Pl4LJwlbs0dDj6Qb1liKfY/
	 hEepCOzNku+4yi+uQ2tT/KPfrukU2yw4S5G5aT7OchFfC2k58W2nJfR/PFAPRa+UzGC5T
	 JOHz9VZhLTNMIKLLhj6CwSOgHfcI/ihF1JTNEZC0qIAbP1Zn8XC0vmGr0QXBOUWqiHbRn
	 7mOCUNmRabGkgqTANwv17QdzSHG+09rOL86DBzxlu9BGHdKZ9Th2hCMFfcAYcqgRp1sEd
	 ifgK5Mgbiz2zNjlVS9rg75g01SkD+ufJHutBrN3iF0unDqAFk+RKoxy4JjeiOQPK80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds+1EVmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94869606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds+1EVmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61951F00936;
	Tue,  8 Dec 2026 16:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746656;
	bh=Zs169OZm4DzYfOV2i1m8r42M+J2OVMCdF2SA5otg7m8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ds+1EVmViTQKpVZtp2GmBBAK+Esp4mxQY80kRp6fYG2vAqHdlnugkUJ5/HjBS88HQ
	 tg3gCYWLwaP6z9H4wglPoHxcipVK0qpe2W2XNBmDx19swv/I+gDUdbKpC6kHAMOpiR
	 w5seD2Bfa8bdGFS1Sj2rQmmYOoq2YjkKTDVbXp7qTghefrfxh8uB8U62g9Y4vNoDPB
	 SAxB3iRwL3V2PX6CtWD4wF6f6nAbKlxhNRgLZgAZQ4PPL5QidR3O5S93lzwikPY9R0
	 WfbanTAVNU40DuMshrdz+b7H7898qYEa6qFSNA+PLKr3mGIjUqz0c7VPMc9p6chpVr
	 YH+ZxUMO0sa2w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] block: remove bio_add_zone_append_page
Date: Tue,  8 Dec 2026 11:17:33 -0500
Message-ID: <20261208161659.2782908-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120754-deviator-growing-f23f@gregkh>
References: <2026120754-deviator-growing-f23f@gregkh>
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
index 14aefb1905454..58ba8ce4325b7 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1023,39 +1023,6 @@ int bio_add_pc_page(struct request_queue *q, struct bio *bio,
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
index b6613dcd40f9c..f25f53c5e6de9 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -559,6 +559,7 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	u16 status = NVME_SC_SUCCESS;
 	unsigned int total_len = 0;
 	struct scatterlist *sg;
+	u32 data_len = nvmet_rw_data_len(req);
 	struct bio *bio;
 	int sg_cnt;
 
@@ -566,6 +567,13 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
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
@@ -598,20 +606,17 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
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
index 089008d1d21ef..2576c3b1fa61b 100644
--- a/include/linux/bio.h
+++ b/include/linux/bio.h
@@ -495,8 +495,6 @@ bool __must_check bio_add_folio(struct bio *bio, struct folio *folio,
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

