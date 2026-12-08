Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758823;
	b=5jPkYvK3J+c4F6hdvGnTuwWfy+DB+jEdb8CFwalAhPkxpwJFg7jxCed+j11/f+moKMDk
	 nNYEUiuVH56QQ8kTR3tnS0jjyfyFaHx01YFQXC+nPcOFMk6UBBS7FdPiUYToAImBjEFb5
	 J2i8hFFteW5sKhKlMw2e2SGXwqsy1DUaCpAlkPdBSjFeTd0OIZxFFVhSucepQlYVCZddF
	 jl9FTcMPbjsu9KstNjLFPw7mFCzfc1yfUdLeHjdaV6pUdPW1b++N+BJ8nBsxKWyDMQJKE
	 8AU1JkyJ57XsQDIVqgRIC83kH9N9Cns7uqyxy7ufaK1WdHOg9niSaLHIk57+qVZNSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tul1oiy+hNRRLDHnl5JVB5idYs43wgIwKaRPlsbMstU=;
	b=voGLXiNhnuig5G8vKKTd9scva4mpqULOg+MgUZaf3Uvhfg80hsgrASpCOZvKXQrUGLZ/
	 RZgtYc7ktoLAEgrtZQNm6nX2ZgW0p8wLS4/7G/0wh0TVbJXBfH3fSIOD/NlLU//tVC9ST
	 hgS4suCI5zT5fYshEZRKOz6KlPR15GDtQ6k8g6dxB9kbus/aEkFy61/KwjvHstqEjCkMD
	 bZDh3hHtk2wCyHML4UdZd2OhLPHkSkOpu8h120KOiA4ZAFFpt7dQIf/UTIQFov/breFm2
	 G3wukKbI0tzMFzkwMSCpZHCcXGvX3r0QKyaxLHRpT+C3oaijWS4dbD8KyzOfNbeVfog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXeaIvt8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F120B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXeaIvt8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9309F1F0092B;
	Tue,  8 Dec 2026 19:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758822;
	bh=tul1oiy+hNRRLDHnl5JVB5idYs43wgIwKaRPlsbMstU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZXeaIvt8wUSeoSC1sNE54ZgDvoXp5cLsGV6+ruXrdakQPKWQn61grsTJR5gW7ICdy
	 3H6eP/84ZuKkoZUA2yBDbYPpHXYRf7ht2jAEvGm1dUymQ00YVxyo/alDPHqSr0vFM1
	 s0Zrq7RAn4vEBMlbRzQ31dAXQ8WYNaUcKNN/vSSTFLyp9b43sk7+LyUBXpGID8nl68
	 fQ55AEJBaZSLSGY6QH6gDXGAQkFxfJRacX3r/Of5rMED9RC0KQM+60QK8A84w57H+c
	 tlDe+EEFWDq/nEAokgCbMn1eD2BNORpLNyvKY+sL/Lgsz8o4vsnhljSB1voydxkTZ3
	 pmesadGC89hqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] block: fix discard alignment for non-power-of-two granularities
Date: Tue,  8 Dec 2026 14:40:20 -0500
Message-ID: <20261208194004.3580003-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120849-flatworm-shine-313c@gregkh>
References: <2026120849-flatworm-shine-313c@gregkh>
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
[ sashal: Retained UINT_MAX in bio_discard_limit() in place of the equivalent BIO_MAX_SIZE. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-lib.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/block/blk-lib.c b/block/blk-lib.c
index e59c3069e8351..39c21afbb032c 100644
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
-	return round_down(UINT_MAX, discard_granularity) >> SECTOR_SHIFT;
+	div_u64_rem(sector, discard_granularity >> SECTOR_SHIFT,
+		    &unaligned_sectors);
+	return (rounddown(UINT_MAX, discard_granularity) >> SECTOR_SHIFT) -
+		unaligned_sectors;
 }
 
 int __blkdev_issue_discard(struct block_device *bdev, sector_t sector,
-- 
2.53.0

