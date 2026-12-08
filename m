Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692852;
	b=TF+8HsfurGwJgf/aV/z19+lZxy4Qb07ftk46uINpNkyVeUPJl3Y83xDY42bySnT68fIl
	 i2MO5QpSgSa93Tf9pCAHD3qaSoZxNlAnu/wmM72RLuFeCxOC3ckAIW/N4mYEi2NfsvGCr
	 XO/OLfCY9DTBxZVZHBkux1RI/nwfPzUngGiWRCirIfJ0NcKDxjzyxJ7vv5vHBGtUSSZto
	 RT3eFYf87/SMjKuad4oE6BTKXyKhtbgn3gPGZxUmI7wbpqtUEmZV/pzD8h4fwdlAb8LLk
	 GmHqNw8cPj07q1yqtiNr2y4AMJAhjEzsf/2B7szWqkUDBrZk8IgEQgqk2a+RpgEm+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692852;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ojDJnlpTITpizXrDgMLvLBWhUOMmpJzH4HjzxekyQTM=;
	b=pzGLEHZRVvjouFuBL9Jy8OKpY5Bqpe+UcwjB0EUZXSTybx6MAqcxmQpLqmknu1auAZR3
	 eEfWJxlstI4KSTFqpzfjsdhF4J0Qtu7D+VINXhlMKQmXV1pvHWl4Phj4jbSzmhcb5Y9aO
	 JbP+/q85IWV4ne/QY4VbJ5vkaDf84qhhTbJkl+5ibCXQOsBWwCncPEs1pcu26JcH+Ms/5
	 fvoahNm2SbIzxWUffcZmPNbryWR1X0y5V1rPqlbBOCAXSajEezHClZNV0CDMKwLla5hYB
	 ZJkg0KYAuDqT60pD9G6LsEngjaTTNOGXjcuaRm9u3HuUQDQpAWNEr+4sc9BfWGBl6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mG6Lv+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E91606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mG6Lv+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B02B1F0092B;
	Tue,  8 Dec 2026 01:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692851;
	bh=ojDJnlpTITpizXrDgMLvLBWhUOMmpJzH4HjzxekyQTM=;
	h=Subject:To:Cc:From:Date;
	b=0mG6Lv+QBKQMkGFJmc18ty9F46QHI30u5ziN8yPbPi5CeATB/OS6iLKmzGOCqegEN
	 Ww+AVxgk5GCz9XgNHCrFmwbCt2/DNj+Jb415RgIL8Ld7nCNrEHzbRP8+IljHlXoXX+
	 m/SUTXFovYld9LDmKl8gAeL9Wa+CnvSeqKExNnBQ=
Subject: FAILED: patch "[PATCH] block: fix discard alignment for non-power-of-two" failed to apply to 6.12-stable tree
To: dennylin0707@gmail.com,axboe@kernel.dk,hch@infradead.org,hch@lst.de,mtsai@redhat.com,usama.arif@linux.dev
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:20:47 +0900
Message-ID: <2026120847-unbuckled-liberty-6b39@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f6ce3d09d6480b56e357336ac080952f9525eab0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120847-unbuckled-liberty-6b39@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f6ce3d09d6480b56e357336ac080952f9525eab0 Mon Sep 17 00:00:00 2001
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 20 Nov 2026 10:17:58 +0000
Subject: [PATCH] block: fix discard alignment for non-power-of-two
 granularities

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

diff --git a/block/blk-lib.c b/block/blk-lib.c
index 688bc67cbf73..e98aa4837079 100644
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
 	/*
-	 * Make sure subsequent bios start aligned to the discard granularity if
-	 * it needs to be split.
+	 * Align the bio size to the discard granularity to make splitting the
+	 * bio at discard granularity boundaries easier in the driver if needed.
+	 *
+	 * If the current sector is not aligned, shorten the range so that the
+	 * next one is aligned.
 	 */
-	if (granularity_aligned_sector != sector)
-		return granularity_aligned_sector - sector;
-
-	/*
-	 * Align the bio size to the discard granularity to make splitting the bio
-	 * at discard granularity boundaries easier in the driver if needed.
-	 */
-	return round_down(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT;
+	div_u64_rem(sector, discard_granularity >> SECTOR_SHIFT,
+		    &unaligned_sectors);
+	return (rounddown(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT) -
+		unaligned_sectors;
 }
 
 struct bio *blk_alloc_discard_bio(struct block_device *bdev,

