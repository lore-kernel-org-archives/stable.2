Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758451;
	b=JxpMR91EE8oJt3dqJBBBCcCYhUyefblxkeizn2YvXqE4xPCrGQVBdmRRzMRHhl/oOhAZ
	 0jBunuGYDlMYJNnLR1u+LMhTwz6Qz5/9OLy1nS5jcCBe3SHsmS91pd7ijtj45zzFRyZ+5
	 pVHQW7ei+LRZakzIZOW30a1HPJfSz1sRBXRGv0Rn+k9ezbUmpR7WpO4hUgoFvWVUOJ/V+
	 Qy9tgWWWxAIn1rcYiPQu9dTd4OoTaO9bB31DiH55LXrR7nduP7QqLMuXHO/nSlNom5xs2
	 vxcUJUNUxD7xcTNdwiS9jC2L/G5oQQ9tOwmZuB4BErDVODIHCzTfdugZRXjPUHKkXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zA+py4Fut8HMBtualQVjMLcx5eZKc/zu64PKWVYS8c8=;
	b=e+zzoY2/pka93jdk1qDjmvNXiNZgp1wdI/cCKLe0m0CmCPeZZryG6sjgvscFFU/1OooH
	 V2SWdrSL2HZ+YL+VkRSb3g1vNbek8iqSEtKAYPChGa5QU5t8Axh/lTzEsatf1a1lk79UL
	 8EQSQgtr/ELsQi2e+rOSfT3Kpsq++1qCCnAsbre5UPnhixUZJlKo78POHcuExglYr/VBc
	 CLVPG1UB0QPi2J5uWwxqVPGFaxnDKdER9Jz1/+wjLn2+A+/vr9Y4aQcqKQKOMpXpGmcZ7
	 zRR82f0xJ9iuzSQ2hZnKOs5OC1VQ8DNtLIyRlGoSFPYGeqU/ethp9RGtozOksmPu0PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl5vyzg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1453606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl5vyzg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7551F00A06;
	Tue,  8 Dec 2026 19:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758451;
	bh=zA+py4Fut8HMBtualQVjMLcx5eZKc/zu64PKWVYS8c8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gl5vyzg0yixiLpm4/D5jT7B0F6ndApJte4F8wMoJ9K9U6jzADppRquUkvSjBZTzCd
	 BES+j8sOGJoj1hbuc+8Xaeg5PcKUWPm8wiNiN/1lPXVVL1tjvUwtfOJMcRnFo6d+25
	 3vX2UYclaBjM3S5qFD18WzsY+SJucc/YXLm6Y557N4ZylKNdOL4kbyV2lo5irhgqW5
	 RaUxTIQBtapbWfLWiP5qAvSQo8RKzQXwcOp3RnpnqcEMmqvmBJ1rNiSOosXpfREitm
	 q08sCXYGVRI7BjQ3Iu2TuMJO9aGeL2zYeNrgtC4eZ5gI1rrdq4I/Mnzm0UA0ltui6d
	 O2oOPqnu2TDuw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/5] block: factor out a blk_write_zeroes_limit helper
Date: Tue,  8 Dec 2026 14:34:05 -0500
Message-ID: <20261208193352.3547890-2-sashal@kernel.org>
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

[ Upstream commit 73a768d5f95533574bb8ace34eb683a88c40509e ]

Contrary to the comment in __blkdev_issue_write_zeroes, nothing here
checks for a potential bi_size overflow.  Add a helper mirroring
the secure erase code for the check.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Martin K. Petersen <martin.petersen@oracle.com>
Link: https://lore.kernel.org/r/20240701165219.1571322-6-hch@lst.de
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: f6ce3d09d648 ("block: fix discard alignment for non-power-of-two granularities")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-lib.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/block/blk-lib.c b/block/blk-lib.c
index 4b59396f3c87a..797e195d90275 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -115,24 +115,28 @@ int blkdev_issue_discard(struct block_device *bdev, sector_t sector,
 }
 EXPORT_SYMBOL(blkdev_issue_discard);
 
+static sector_t bio_write_zeroes_limit(struct block_device *bdev)
+{
+	sector_t bs_mask = (bdev_logical_block_size(bdev) >> 9) - 1;
+
+	return min(bdev_write_zeroes_sectors(bdev),
+		(UINT_MAX >> SECTOR_SHIFT) & ~bs_mask);
+}
+
 static int __blkdev_issue_write_zeroes(struct block_device *bdev,
 		sector_t sector, sector_t nr_sects, gfp_t gfp_mask,
 		struct bio **biop, unsigned flags)
 {
 	struct bio *bio = *biop;
-	unsigned int max_sectors;
 
 	if (bdev_read_only(bdev))
 		return -EPERM;
-
-	/* Ensure that max_sectors doesn't overflow bi_size */
-	max_sectors = bdev_write_zeroes_sectors(bdev);
-
-	if (max_sectors == 0)
+	if (!bdev_write_zeroes_sectors(bdev))
 		return -EOPNOTSUPP;
 
 	while (nr_sects) {
-		unsigned int len = min_t(sector_t, nr_sects, max_sectors);
+		unsigned int len = min_t(sector_t, nr_sects,
+				bio_write_zeroes_limit(bdev));
 
 		bio = blk_next_bio(bio, bdev, 0, REQ_OP_WRITE_ZEROES, gfp_mask);
 		bio->bi_iter.bi_sector = sector;
-- 
2.53.0

