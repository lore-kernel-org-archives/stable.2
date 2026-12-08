Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756774;
	b=eBS06ebag8dkYXZW0O5iZxM7xG86Obtnj5XPGOs03fL0HJwzKq5UTiMm7ncvQMNQ9vnS
	 J4FMR/Vzf60lOKYsCIG7LEUiZbTSsgoMOhKZhMuSu7rkKapoO7FURy7RISl1N65hhnIfA
	 2RgWqMefoG79FdP81pZeTcCAKpU0E+Zc10qJgQdnA81jYlrRBEufuNdzs/9WEPtKH8CO3
	 TQwT0gPcNZetBq7dXWcsb2xJlaJUDSE6SC7+GtBFJe/Met2FlRCK2mJemlhqw3skgNfQI
	 fOHrwywFIPugjlMYwVatIhutmPqsQOHVJGLYqkrmsUz1oV4+RlFoGC10GFAqMfO3tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AMtuJH0FMaRFcLDfPykA/8Ln6US/3RGgrqSZhna0HJA=;
	b=kiobxIv9hmufxGHDzDtJMq7OdLR7HKZHXv6MWpdvP0pfSC7fwUrjLV389+y3HNo1XvV9
	 3qqoHg6QKi00O8zYxGO9zNfgJWFZ6fyHGD7ycbXQEzu25geI2SXk3z5jEnaoWIKRSfsCI
	 uJB9X5452x9YYF6YQMpKIC8s8Jaj1FezJ2v29fxXqRZ47CHkJINV2ckZcOmCK1cVaWMBa
	 sigP5Ual71eCNvOt4+WIh4yDuOrsMEQr9nx+7mRBMAAKp+GCs2pk9zs56P1YAMeMdxwT9
	 zshYCJus+drt3zx7IQSuBwB0kHYkhlgcVbhFxgt51enG88WBEKZnCaawfz7DtAp6w6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpCyyP9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F757606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpCyyP9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215FB1F00A04;
	Tue,  8 Dec 2026 19:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756774;
	bh=AMtuJH0FMaRFcLDfPykA/8Ln6US/3RGgrqSZhna0HJA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MpCyyP9xOPwChVjnrzD5DQjr//sy5PnME+XL3jnhl/G1GWLbbuzKhxXuv6Ma1GIVO
	 1n1K2ni6mFGTIoZn0Ky2yF8Jcpwojs6UcPndoCL1tGYhRk2ejq363CpbyUBOuqFS+V
	 TFOrk98EyTvybf1BvdGMI+totMAFlEnVPJNIz6313DVxS+w8hYWCVcZm8s/GNLN1mM
	 y+zdjKMzospgjPI1ght7vF/wSHBX0AI0OAEU/OsjrMNaPoMWRcaci5wXdpjWC3GsIR
	 5FuyzbyAzUdkyApAqTsxNc/YYWz4lWOTXXhxAXXl6CUVtKgVaZKuSWnwDehJG188Su
	 SLcjQx8O3on4w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
	Ming-Hung Tsai <mtsai@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Usama Arif <usama.arif@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] block: fix discard alignment for non-power-of-two granularities
Date: Tue,  8 Dec 2026 14:06:10 -0500
Message-ID: <20261208190603.3453529-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190603.3453529-1-sashal@kernel.org>
References: <2026120846-fleshy-wrongdoer-9fdd@gregkh>
 <20261208190603.3453529-1-sashal@kernel.org>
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
index c51cb456df46c..3764186f48f3c 100644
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

