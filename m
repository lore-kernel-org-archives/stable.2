Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177048;
	b=eYCuxp+xwBmcEq/5/J0/HEp3ohFCUy0r0Mm7cMVx1Clq0VuAmhQEw9MtC1NhGSlpyCo2
	 8mJVwoIJeHsX0InxZGN9lSwNzeZPX9UpSH2vgMAPqZ0+8L9JCgbwUBr/PiXaTaY6cLkfN
	 wWAJqyKRt5Rqs3FG0G8D9Ih9V3UEQI50l8pRqFFFTqQGAG8Yw7Fzw4Db4WqjWSxiL44r4
	 thZGhmLrJYn49aLnWy2+JvPkgxSGboRSZBz/wP9iq4n51VKcXATNfncLEK8M8Qe3jJ6eL
	 yyOpnMHLeVJhCXiCwBhvuiLdUOnSzrXi4oDnV1lOhD6++LA9fs6Z0CXHS9WYcrPLNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
	b=akDN0a4wjnDV0mgWLbTUJTuDC4jff3vViLLv8SjfkcLX9KsOX/yghWUWHRdDqah3m+Qy
	 q3BHJAlKo2wqCgssqmZqSb/k8aBrsUGH0Bs86biuPSJEfdSA5fBaWlzY8fiaBTPqosgpQ
	 i9UpP/GKnwFAiat7Y4CfkBiDxT3widMvYbvSRmaxa7Pt8A3s4NjBYrryeHgFsV2JHIkWD
	 WcOKUB5fg+890bZKKg5BeY0is3dQqYGhJBJLrQOCrzmbDm2AZP3ikk6Pux7iRmERvyZK3
	 /FPs0Se/CM8LActum0qNj1ZaVMzm/1FSZ++9zwB+uQ/uMrjt4ukK96VbLIlrqBua4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5638606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5638606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrJp9mWK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-389abda70cbso3267237eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177047; x=1797781847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=ZrJp9mWK1rwhlacWgTuGlT2RQKVmf2OZa56afuyOrR4MXBP0d4dogsBlOGtNOuHnEe
         7Xjgd9ut9Gv0bQJpDuHf+MWm0KtjV9A57K2wr7Ha/HpOcDmSrKj0DPCCxhuOTiIE0TcI
         716wW/531BHFTq+S/1HgQSqhO/D0e6rVOsOHYpuSq+ySM5BciGsKSoSQtU6+iwWhhyRS
         7BuUeU8zJNTKf4vuMngOF9Rib+z6xjwO6V4u73HQ6gugv15CptUH8AhSreFV+7DnMFPt
         c2yJoVo6i+Vxev3PldOROFkuqXMUt9acUWCaKhW8S6+tsgV9zDz4QypXc15+4KUYPkbF
         uvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177047; x=1797781847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iz7IF4Zl1E7OJ372pi5ZU2ziogVBUk4H/Pljmz6Dyw=;
        b=BRIwaGuHH3/mVK+xYQFoNF1NKMoqUbhOqoj9eeaSeXPQE7h+f/PJFs4aDr/zR5hXYd
         N4mzAvNeqwkRbYNuK0OP/1TaqDfPFlNidN3pQqNwX5fvemgmrKBWuedztHC/plpUnG3m
         BvJ96azno9elKw6wioHQbi3rV18UpRvF57fxanKrNuRUKfRPHHynFm+SOrhJxGmoA7WJ
         SIIirfVnfip21RleJRy86ryXFTWB3jAM5XHhgnZJA6FA21gqFLpcviW9N3PQux6maRi5
         vEwDIyb1fZgGhavliSdV6gT8mq81/RVzZYuHnOGcPWwrjpfeytEz4HnMlUd1w/LTRNBk
         U68A==
X-Forwarded-Encrypted: i=1; AL+hErEk+eqiJjlPQmKnVQMt0wj8H46nLSZgUvEsPP5GwZwY0bSOXc+WiJB/t37cUO6PhHwknZ1kGq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdeQvHBwwUxfYK5zI3C7uNrSAwBmo9rIkeOPturjhfkzrPd/s2
	ClndQe8H2lOPHNcIsSzbFzMd/pmmW/rZn4Y9HJ/XjJpozo2X8oQj5jUW
X-Gm-Gg: AZFdTZf6VlGJ6aR/UvPfxeIKnCALhAOGd1aqXN9hBWNKXS/65G54f48XX+ms4ZPwPUR
	Qr+g5V0jwgo04pW3YIwAPYJndjFbvkN+RUrGNcwDhwnfr21KSdvWS4Uqo+ey77wciAaOHaSZB3l
	LJtgBMDJI8VOMac5jN9o62hDCvTEvDBH+JBGQtsQJLpcm/sWh6irYfS6RvJC0YvyJ9uWPmm1c9n
	C/I+X76Z6hGwvA6zyvfpI4xcmmSPjuUkN9JQckf4hbw6EjSPKyrsetm4+mmlEpGPtIgCMZ6fgyO
	A00DV6OLT2HPKsluN2IqserQjS4sMNYMsfHg7CWzzJHzHMvsVFOscRhfrv8iru619lPBe9WWJCk
	NSG4TDe3KtCWTpP2EnoGrQhtaj3UoC+gq1th64DxCvxe8CSevrdtYmueywbvoHfN7NIq6JrQFRB
	wsixc5pMlvgHbzF9VnDVGAvtsAYt63Qr+sp4kbjXqkU9tjQ+900km3dsc5q1iislppr7M0PDcwj
	NTOiVJLdDqB8S6mfPlgguqPeJ1ARIXzDIMPXw8JneEQd3QH/1fM4MLrI0fyt8NigvSCl2c7yYwY
	Jyn6uqrT8YObBLgbZKsoKY9XBiDwjsfGJj6+C5XVUSGC5sCnw5LVoC50QVqnK/2bLAZ0esACTk+
	pWg==
X-Received: by 2002:a05:7300:1899:b0:387:4b48:637c with SMTP id 5a478bee46e88-389f6372657mr5303501eec.8.1797177047041;
        Sun, 13 Dec 2026 07:50:47 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18822834eec.22.2026.12.13.07.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:50:46 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>
Cc: linux-bcache@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] bcache: cap allocated extents to KEY_SIZE
Date: Sun, 13 Dec 2026 07:50:37 -0800
Message-ID: <20261213155036.3258809-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

bch_alloc_sectors() stores sectors in the 16-bit KEY_SIZE field but limits
the allocation only to the bucket's free space. With 32 MiB buckets, a
64 MiB O_DIRECT pwrite() to a flash-only volume allocates 65536 sectors,
truncates KEY_SIZE(k) to zero while advancing KEY_OFFSET(k) by 65536, and
passes 0 to bio_next_split(), whose ERR_PTR(-EINVAL) return is
dereferenced:

  Oops: general protection fault, probably for non-canonical address
  RIP: 0010:bch_data_insert_start (drivers/md/bcache/request.c:229)
  Call Trace:
   flash_dev_submit_bio (drivers/md/bcache/request.c:1314)
   __submit_bio (block/blk-core.c:680)
   submit_bio_noacct_nocheck (block/blk-core.c:723)
   blkdev_direct_IO (block/fops.c:275)
   blkdev_write_iter (block/fops.c:707)
   vfs_write (fs/read_write.c:575)
   ksys_pwrite64 (fs/read_write.c:774)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap allocations to the largest cache-block-aligned value representable by
KEY_SIZE, leaving the insertion loop to allocate the remainder as another
extent.


Fixes: ffa470327572 ("bcache: add bucket_size_hi into struct cache_sb_disk for large bucket")
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reported-by: Xiang Mei <xmei5@asu.edu>
Cc: stable@vger.kernel.org
---
 drivers/md/bcache/alloc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/bcache/alloc.c b/drivers/md/bcache/alloc.c
index 3ec240ec685d..6f911011b746 100644
--- a/drivers/md/bcache/alloc.c
+++ b/drivers/md/bcache/alloc.c
@@ -637,7 +637,9 @@ bool bch_alloc_sectors(struct cache_set *c,
 	for (i = 0; i < KEY_PTRS(&b->key); i++)
 		k->ptr[i] = b->key.ptr[i];
 
-	sectors = min(sectors, b->sectors_free);
+	sectors = min3(sectors, b->sectors_free,
+		       round_down((1U << KEY_SIZE_BITS) - 1,
+				  c->cache->sb.block_size));
 
 	SET_KEY_OFFSET(k, KEY_OFFSET(k) + sectors);
 	SET_KEY_SIZE(k, sectors);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.56.1

