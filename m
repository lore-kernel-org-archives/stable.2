Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758450;
	b=FbXRyqLllHdmSVMQ7mlmBwMJbcEk/Qrs6AMOiXPEAd3HHKII8paGUGOHpAy9KHKxOw/r
	 mNvmnbZCoiez4AJEqYiX1CJvFC8TylPaVyYPdc8hI20H1noXPZe/jSQogOFGH6FHX/TzN
	 mtZrVQrspnp/dY7Z/EMeb82mWe0Wd06PO9ifVULK3h/xUCHePBuBQUzBmFLahZa33Ry8R
	 WIabPFBZuicQgws+hrHT/RcyJ24e/DO0NCcIMskvaGh/AP16bf7UZ/cCpUZ96ggKfSaqL
	 0tpffQtXefxiVDgaEKwl20hANLD9j3nvaX2RwS77U2ff8l/lJn9fS6ZSttuoV98KdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4nu+ZTs1RGw+ps1y6MdEmZv69egC3PcLsfaMs8E9Bsg=;
	b=aiR84zBpSbB+tlk0Xi5qxXASrNEnmNZhb6BJWtqqjNdlVqaSmm/BJXUA8nv0PWb83Vk9
	 f7+QGlNNgKmbDfxUr+37prp7hefcjfatvuZvBByWNhj47FsP4M9YYMenbsmh8TKIJuNzu
	 7+kTYoyC3aJw/XYvRFCzNCPmK8ho/Gjz8BdY7AOX5r8ai7Xb00Q+3VLihNHtiQ8pagc58
	 43XSQ68UIOeqOk3zqgswX419T0vKOl55vLz5SBwfhAt7n4F/QhKEwoYxpmUGvtoaUh7wE
	 Cv8b8/0di4bf5Zlt03qinX8O9umifD6uILBD4X+NoKAx24wORvmwwiO4i3vvNmU9YQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsS4fLQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AF0606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsS4fLQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86CCA1F00936;
	Tue,  8 Dec 2026 19:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758450;
	bh=4nu+ZTs1RGw+ps1y6MdEmZv69egC3PcLsfaMs8E9Bsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XsS4fLQy+l+2d3LmaicnkDMINwKaTR/LHKoXkpKvd1wNDOCeae7bm7zCjWaWbLq1b
	 SpMte91YZt97yDjmqErAJCih9cELZ0G2/b8CMu0ikvUZ265WuBCSAi4gS4vplJjRf/
	 YlCSd1UvN4MQBR3R40wQhwCFH2H5yYsz8wWY1Fy71qcW/x6N4ZmPhqQlKR2KAaQP3H
	 mCbR5k+xZ3o24HlK3kQTvIsDI3jvVToFo1a1XEZq6yEHZ3vlXM24lbH7Lk1xt+nmOg
	 OzhK8vZdMgFZjAogh+4SkYKXJa1plYmi9qn7rbe9N+XynWSPOWXl3jBFD4nRgi7u17
	 IcNq9RQCrmX5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Keith Busch <kbusch@kernel.org>,
	Ming Lei <ming.lei@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/5] block: cleanup __blkdev_issue_write_zeroes
Date: Tue,  8 Dec 2026 14:34:04 -0500
Message-ID: <20261208193352.3547890-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120848-retake-prize-6a37@gregkh>
References: <2026120848-retake-prize-6a37@gregkh>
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

From: Keith Busch <kbusch@kernel.org>

[ Upstream commit 76a27e1b53b94b5a23c221434146fda3e9d8d8e0 ]

Use min to calculate the next number of sectors like everyone else.

Reviewed-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Link: https://lore.kernel.org/r/20240223155910.3622666-3-kbusch@meta.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: f6ce3d09d648 ("block: fix discard alignment for non-power-of-two granularities")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-lib.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/block/blk-lib.c b/block/blk-lib.c
index e59c3069e8351..4b59396f3c87a 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -120,31 +120,28 @@ static int __blkdev_issue_write_zeroes(struct block_device *bdev,
 		struct bio **biop, unsigned flags)
 {
 	struct bio *bio = *biop;
-	unsigned int max_write_zeroes_sectors;
+	unsigned int max_sectors;
 
 	if (bdev_read_only(bdev))
 		return -EPERM;
 
-	/* Ensure that max_write_zeroes_sectors doesn't overflow bi_size */
-	max_write_zeroes_sectors = bdev_write_zeroes_sectors(bdev);
+	/* Ensure that max_sectors doesn't overflow bi_size */
+	max_sectors = bdev_write_zeroes_sectors(bdev);
 
-	if (max_write_zeroes_sectors == 0)
+	if (max_sectors == 0)
 		return -EOPNOTSUPP;
 
 	while (nr_sects) {
+		unsigned int len = min_t(sector_t, nr_sects, max_sectors);
+
 		bio = blk_next_bio(bio, bdev, 0, REQ_OP_WRITE_ZEROES, gfp_mask);
 		bio->bi_iter.bi_sector = sector;
 		if (flags & BLKDEV_ZERO_NOUNMAP)
 			bio->bi_opf |= REQ_NOUNMAP;
 
-		if (nr_sects > max_write_zeroes_sectors) {
-			bio->bi_iter.bi_size = max_write_zeroes_sectors << 9;
-			nr_sects -= max_write_zeroes_sectors;
-			sector += max_write_zeroes_sectors;
-		} else {
-			bio->bi_iter.bi_size = nr_sects << 9;
-			nr_sects = 0;
-		}
+		bio->bi_iter.bi_size = len << SECTOR_SHIFT;
+		nr_sects -= len;
+		sector += len;
 		cond_resched();
 	}
 
-- 
2.53.0

