Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757601;
	b=wSt+aoJ1D5Jbfbuu3KrVyY0bhSj2y3jq0ZjTfSnk1xwWs6wDIv0vEx9y1tH41wmCpEgk
	 yxdR1uvzI5n1W6yqeKSWE1P7BUAmnQsyDyicL6VUgTFcL1NwBZ/S7hpZHeV3b1FbqRKI4
	 tWaMtjM0Fivhg12i5GWWIemFxUx0RO5Oq3T7yPQ6jIOVqq8pq0KjbyoHG2jIDW6oDjlxN
	 JvcNl9C1o8XO9opKJ6FbOAQZ6p/TIusqqVOIQauR+OQ18utvFEcu1vAqvjGG9g3am+wV6
	 bP2ByNkoqeziFaEMXSoVig4gUfZPTYM8fNgiM1fsyhY7/1c3WmPL2qlk0amILxT/Yaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lA8/wBZxzJYas6/9qs4CKr7P1Q2kGF4W6gf9/NkzQOg=;
	b=Sgrg6fnFqUi+71vud0sb/0j8gaea4ofBa6TM4aZ/bIzqaibr6P2o6X4MUuHlIZ4jNQ/6
	 xJ5vpWAPoTdfPGmG+6pN5NilMCveiwEPQyNQtPEL68PraYsLaZUEZXKEIqSnb00cdvMAZ
	 3a22gGH4AGYHh9AiWCnaNea5gr3PRCP+rY5qv205Tet7R8GcLCGrfd1y1FmPJ/eGKjp+m
	 KWvB5N60mQOu2cxabD7Vl9AgW1e5U7i2e1dbII0w86mpp9/QYXu4r3NwbYQbxV5IKhAf8
	 1CqMHufAapwM4dVaoWY0UIxemj+VSNLmAie9kI44D0QiIsBxJTm9SQln1YG6sefFbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG7oXMOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D00606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG7oXMOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51DCC1F00A04;
	Tue,  8 Dec 2026 19:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757601;
	bh=lA8/wBZxzJYas6/9qs4CKr7P1Q2kGF4W6gf9/NkzQOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YG7oXMOc8BTYd4YUnpVGtd79H0zime0K2KVrLdtS7c8CvmOHrRqGAr/bqFAExSnbv
	 ykGBpRz48RGAtIY9m/BSFPXv6t0BZ92uvP2uyz9A5OMilMNE+2Yhq+BckHaMLirNWe
	 3Sc7d30JJHbPasNo1axirVZuyhTLuXmPhgu+o6mRmS+HA+AxD2E2/altXyFTVNYBD+
	 pISCHfhsJTQbxyswg9ZryXTscbxDxDJ6hW8ogM088uuY9uQ1X1248HX0yHpDNnxl7Q
	 vP6c3EbVfAGqDX/WHrKxi7XJV58LpMM3iqso0m4Mhnw40VTLs30zyeLC0O4TeIdOl5
	 wpDQehr0wS9JQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] block: fix discard alignment for non-power-of-two granularities
Date: Tue,  8 Dec 2026 14:19:57 -0500
Message-ID: <20261208191950.3511664-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208191950.3511664-1-sashal@kernel.org>
References: <2026120847-unbuckled-liberty-6b39@gregkh>
 <20261208191950.3511664-1-sashal@kernel.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

[ Upstream commit f6ce3d09d6480b56e357336ac080952f9525eab0 ]

bio_discard_limit() uses round_up() and round_down(), which require a
power-of-two alignment. However, discard_granularity need not be a power
of two. For example, dm-thin supports data block sizes that are arbitrary
multiples of 64 KiB and advertises the block size as its granularity.

With a 192 KiB granularity, discarding one complete block at offset
384 KiB is split into 128 KiB and 64 KiB bios. Neither covers a complete
thin block, so dm-thin ignores both and the mapping remains allocated.

Use div_u64_rem() to find the starting sector's remainder without
modifying the sector. Round the maximum bio size down with rounddown()
and subtract the remainder so that the next bio starts on a granularity
boundary. This handles non-power-of-two granularities and avoids a small
initial bio when a large discard starts at an unaligned sector.

When discard is unsupported or disabled, discard_granularity can be zero.
Return BIO_MAX_SECTORS in that case so the existing bio submission checks
can handle unsupported discard requests without dividing by zero.

Fixes: 9b15d109a6b2 ("block: improve discard bio alignment in __blkdev_issue_discard()")
Reported-by: Ming-Hung Tsai <mtsai@redhat.com>
Link: https://lore.kernel.org/r/CALjSBEvjbiGDVewuapWKhGDtaxZwcn4=22raUiBEOyj22rY7-g@mail.gmail.com
Suggested-by: Christoph Hellwig <hch@infradead.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Tested-by: Usama Arif <usama.arif@linux.dev>
Link: https://patch.msgid.link/20261120101758.45513-1-dennylin0707@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-lib.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/block/blk-lib.c b/block/blk-lib.c
index dd34079f82bb5..46801aa9e23c4 100644
--- a/block/blk-lib.c
+++ b/block/blk-lib.c
@@ -3,6 +3,7 @@
  * Functions related to generic helpers functions
  */
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/bio.h>
 #include <linux/blkdev.h>
@@ -13,26 +14,25 @@
 static sector_t bio_discard_limit(struct block_device *bdev, sector_t sector)
 {
 	unsigned int discard_granularity = bdev_discard_granularity(bdev);
-	sector_t granularity_aligned_sector;
+	u32 unaligned_sectors;
+
+	if (!discard_granularity)
+		return BIO_MAX_SECTORS;
 
 	if (bdev_is_partition(bdev))
 		sector += bdev->bd_start_sect;
 
-	granularity_aligned_sector =
-		round_up(sector, discard_granularity >> SECTOR_SHIFT);
-
-	/*
-	 * Make sure subsequent bios start aligned to the discard granularity if
-	 * it needs to be split.
-	 */
-	if (granularity_aligned_sector != sector)
-		return granularity_aligned_sector - sector;
-
 	/*
-	 * Align the bio size to the discard granularity to make splitting the bio
-	 * at discard granularity boundaries easier in the driver if needed.
+	 * Align the bio size to the discard granularity to make splitting the
+	 * bio at discard granularity boundaries easier in the driver if needed.
+	 *
+	 * If the current sector is not aligned, shorten the range so that the
+	 * next one is aligned.
 	 */
-	return round_down(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT;
+	div_u64_rem(sector, discard_granularity >> SECTOR_SHIFT,
+		    &unaligned_sectors);
+	return (rounddown(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT) -
+		unaligned_sectors;
 }
 
 struct bio *blk_alloc_discard_bio(struct block_device *bdev,
-- 
2.53.0

