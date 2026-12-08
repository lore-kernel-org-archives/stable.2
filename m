Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758455;
	b=PSXVJUroW9j2XAFpVUoUuvrwFMRybF6lU+iPQdx8aLlrFaZprbI2VnegphE3fG+SgYwN
	 BMYdkrif4k2ZQCGlQ6eQXYZZLDjvhrGdDbSNQwtgXtHNIerokPxeLXFMz3+mtAXhArJ0y
	 NaZSX41CUOLsf08jneAx87aKk0tOhzXMw4aWOMySs0/BE+msWt15YJ8Meu1uyxCb3lkcW
	 Wv46bKJ8zYbF6U8HkdWwr4S+giWt//+HF+CGpbe+SWXKQzbWfQVaJOXBqbwee1DAz8hnx
	 whcePnWiOWGzRHNSmD0AtoBWSr+t69oV6I+J0Q3xlYAJOg1wkXfNHkB/sfn8/g+poCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=APnniQibW+DGt2n8s+Mgbt19gtkEzDsi3Blabi9uZqU=;
	b=0ZStQxStEhFCh5PwfQb3I/3mC5rhrO1I8oxyghhc+i0HXrZleDQPDsB24mWzsjbWxAwa
	 XsifZuvOC3vVLDeTHc1o1XMokvqmFMFWuaNGOD/aT1kHV6SX7lX4TmjHEEgaHPdIlZXvt
	 9Usa2gNYgmwPifmgnRkXHcWj9hn8FEvgrX2zGeW3lesx4G9x7C6kn52mM2oC8YyDwcX1i
	 ZfxySWOYBYzMI9BYy2VL54baBmX3Oc+2D0IHugJd8Fsn/KZy+ZNXvKVPb5mAzA4lNEhz0
	 V2ROVHKkMglzTPBIg5ANT66fUDA8+skRcJVhZRuSo0ZTfo1gUsmsPUzmjOHBZn8rpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHfhwq4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CCC606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHfhwq4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0831F0092B;
	Tue,  8 Dec 2026 19:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758455;
	bh=APnniQibW+DGt2n8s+Mgbt19gtkEzDsi3Blabi9uZqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lHfhwq4sGUHTs/CWU2akkfC5R+g/e7lKKBy0R9OalC6urlZuvxqz+bn8vnavjK+x1
	 fTmhBTeuFRB4oqrtQwZI/s+nf6hMzRfFVg/7Z6QCQ5itVFjrqYw98SRO55fidMRxai
	 uVM+gGnM1ylu5mes3c3Bf0JcZZ2oLPmJqiCSrlHZTLoVI6X2HjkfNsJ1ZQLDcDNNDb
	 fd1RxBw50hM2xfaaLsKM/hjKmCLOt78qYYF4WpeaTGYMOKvWb8VG8IqWy84eOr81xm
	 o/kyrbrF1+9QoErfxAUVk8hojmTLy+5jU7bhtg3M9W0Vs4WFMMFmHg0oxbL2MlFmwo
	 54fwIgSNiwv0g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 5/5] block: fix discard alignment for non-power-of-two granularities
Date: Tue,  8 Dec 2026 14:34:08 -0500
Message-ID: <20261208193352.3547890-5-sashal@kernel.org>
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
index d018150dbd129..363246fd75e3c 100644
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
 
 int __blkdev_issue_discard(struct block_device *bdev, sector_t sector,
-- 
2.53.0

