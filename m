Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198991;
	b=Mm2a7S8VVQ+0LP7RPnqMVkrLdLyRn5F2oljoEMu1qdebAdi+wO6Bw7/4pH1Q28zcp1As
	 81r3+96mIdcYvjWKNIaGVyv4dk0oqjzwm/JLr8vTD8jD3LRXzT63NFRMyU4+IMuhV6lJa
	 h82kfmjooEdbphKGYnfr0uZCdnq6Z2oWeqJlbuKFmYKH4x77cD7MaeOUd8qofBu1JFutq
	 GbrtIXys6Wo/8Xzc8Gwvr1QNSSJEA00Nk3iZsumZoQ91b70VsHcrrIbuswJ9hoLLkTHv7
	 k8c/dXuM8n74/71P/aeVM7/u0y1GB4JKUsSrvlXLAJGcCgV0nt+l0k/130iW4nx1fIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198991;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Date:Message-Id:Mime-Version:
	 X-Mailer:Content-Type:From:Subject:Content-Transfer-Encoding:
	 X-Lms-Return-Path:X-Original-From;
	bh=AA7cmKZS5nzzU5doAllxiFoAOAkZTrS9uKoZEcRfkuQ=;
	b=FACA4J8LXgc4qc5XgnrPdmuSCSIbDyDRlOGCjcqWryd7tVjCFbOuBqzVOGKW4RQtHQH0
	 Sg2++APTM5ffzzSyH4Qcz6GQSJbwli5DTILHOwLPWocDqGSKV4iMwZkCDG84scDS3nxsB
	 i3rNugw4q3IZ37A1QRNM980SkRSzXHquJI5IdtES2nKj2n3bmj/Z0SHiEhjAgxm/wSI+x
	 bNl+Tg1S9HvtsNBEj3b8x9n69hlzBogVkaiFU2nb+Ff1R/FlF3w6gIT+8Rwc+k/Ff/Ovd
	 slQ16et8SmIY+m+PZkogsmp1+ND9NxUBSni6NfKZIu02hATNHKo1KTJhBsbhUZ9lblA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UQtVJmHA;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FE0606A327
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FE0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UQtVJmHA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796198983; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=AA7cmKZS5nzzU5doAllxiFoAOAkZTrS9uKoZEcRfkuQ=;
 b=UQtVJmHAQ0xgABB7z+hv0vBhjGHiXZ84zUImwsv6KvExng6NFFJp3Fa6FE+aQWXmscKxFT
 a0WwxdUJcSlbF1IqR5/GUx2/Uvi86BRzN5LWyPaOsb75vAZjH0ww/AneZBBv4RqUv2Np5q
 Bl/poskG0DCy06CMyGEP8xQyLZGy9lDockdlrCWUNF3djMxB/xDVDuoWwwJlTnafFosbq/
 lxUE8ithQrK5Chs83h3dp4NO0vxQekiKTYoWWnj+ANPJwDVFnvM7vlMkemUcyBVJa8AZQz
 OVx7sdIizCPXpGpLCv5ZCihMSzrwH6sedeKcZyziGCBhUrUZQw1l+96Gw0033w==
To: "Jens Axboe" <axboe@kernel.dk>
Cc: "Eric Biggers" <ebiggers@kernel.org>, <linux-block@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>, <stable@vger.kernel.org>
Date: Wed,  2 Dec 2026 08:09:30 +0000
Message-Id: <20261202080930.1338801-1-changfengnan@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
From: "Fengnan Chang" <changfengnan@bytedance.com>
Subject: [PATCH v2] blk-crypto: clear REQ_POLLED on software-encrypted write bios
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b0fd245+9982a1+vger.kernel.org+changfengnan@bytedance.com>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>

blk-crypto-fallback encrypts a write into new bios and completes the
source bio from their endio callback. The submitter only polls the
source bio, which is never queued to hardware and never gets a cookie.
If the encrypted bios inherit REQ_POLLED and land on a poll queue,
nothing polls them, and the write stalls until the request times out.

Let the encrypted bios use interrupt completion. Reads are not
affected: the source bio itself is submitted and decrypted after it
completes.

Reproduced with io_uring IOPOLL O_DIRECT writes to an fscrypt-encrypted
ext4 file (mounted with -o inlinecrypt) on a null_blk device with poll
queues: every write failed with -ETIMEDOUT after the request timeout.
With this change the writes complete and read back correctly.

Fixes: 3e08773c3841 ("block: switch polling to be bio based")
Cc: stable@vger.kernel.org
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 block/blk-crypto-fallback.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/blk-crypto-fallback.c b/block/blk-crypto-fallback.c
index 12e0b487e23ab..be6aee3d1e9d0 100644
--- a/block/blk-crypto-fallback.c
+++ b/block/blk-crypto-fallback.c
@@ -177,8 +177,10 @@ static struct bio *blk_crypto_alloc_enc_bio(struct bio *bio_src,
 	struct page **pages;
 	struct bio *bio;
 
-	bio = bio_alloc_bioset(bio_src->bi_bdev, nr_segs, bio_src->bi_opf,
-			GFP_NOIO, &enc_bio_set);
+	/* The submitter can only poll the source bio. */
+	bio = bio_alloc_bioset(bio_src->bi_bdev, nr_segs,
+			       bio_src->bi_opf & ~REQ_POLLED, GFP_NOIO,
+			       &enc_bio_set);
 	if (bio_flagged(bio_src, BIO_REMAPPED))
 		bio_set_flag(bio, BIO_REMAPPED);
 	bio->bi_private		= bio_src;
-- 
2.39.5
