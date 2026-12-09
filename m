Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844951;
	b=SYazSkl/Z1Z29qbxdDiz8eXXNlw3eZaxnmWySjshPL16b5MUX4rGpOtsz8VdLWVx6zq7
	 l+jqb5Xm2H9nWFSXjty9ZKHy1vykfAm1vRTsi3/Sy1hswGAdIa3fwhdXBQUFvZcWoTU3E
	 civoSMmJQhlNhXPzXt9ykuGFpUei0R2OPvA4gRKyAcz7h8XMDPvx+Mfhiu8C8di741dCf
	 x58hUCSf6lGJ+cIhZMxRfrgbPS1HRZq/5Y/g3rvpj95ARJdMwy2ZfzLX7AyiUoMNwY9OI
	 PcomcrfPo2hk84+NLuaQP4tBRfnUqQGgcP3FqWt9j5MnzeeKmqTJAfp46avK1BxAAvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
	b=qii6KAz/qX9TsOC3rD0Q77LZfvJIcufQVQFSFyPE6PC4jvu+izlL1gBpfhbt02ouVnkI
	 mO6HX17+q9EgdkWkHAJETWZAuRz8i1af8OUBIq8gZBSWUY6GPgTzyJslS83eqWjdGRdyw
	 ZHINVQFEP9y1GSDV1fYd6SaDdwstB8QLjgJ7fQi3qSrErmS0zzDExKOZFr7Na3q/MLujg
	 zRToe3lyHUCH9weO8FUNIynShwS61PKLpWkkXoUsOANmSVcqSuQn2lNb1tfAD7iKwN/+Y
	 aHkJvckYoGl+ycJd1HPUK9fiRvePn8MPuFf9gazNg1/RGXtrVCf8dN0y8xMvySK1EcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBqNHeUt;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6747606A698
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6747606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBqNHeUt
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-84a248254f4so803155a34.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844950; x=1797449750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=EBqNHeUtVNeBaZLksPPoIgC1AvAoo2AKTlFVvO+ElCALfoanzqPgcBnGkByMFmCz/n
         w/Eb3lEVrzzHa85rtV38961sqJKaLZl6MbkLzljjE78ELf80Ynt1SxuMie4Osy1v9olj
         XFCDeYA+yU91O3ek1LzsRim1umfWQDult+PDc3PLg00AXqwDmpXOt5mVyakcGZaJQTD+
         tDgX+E8HCsUnki658ir/2/wKN6YJCDROK0VscrkrgnhC4w6Ce6k8xfu/FHgbbzOjsJoY
         NVlJlBGcev9Yyw2NZFi/W0xIrFSWZiUAT2FVpL+XxB5Jab5B4u2zYruLftw0Dj9NjNhu
         /CcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844950; x=1797449750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=UZF1+TrcxGl7n9Q/wXMKCZAB8GnVfulS/X5RDJgSP6dFrbA74FkJSrCfLbb/oolJUj
         THeWY9ydmgadbEh3HgBD8Cn1MNWrLU75q5bnCm267aGLJxWp7DtYl0olPXdu+wla4oJC
         3HNO8p0r+bdB2V/T3iaJ66sGeq8/hyPbnLsXxmoOXlfu8YJHx+yrYit+uBjYNX2OJDO4
         TDNVIOCkjovwQXKjZOpuqLhOAwLXV+Mqh6yROE8q/d2TexCJX3+jVcetcBGBRD6vsybe
         E01B5W78EfH63IZtE8nLbAjUFtgOWX6RlDmAf/XfEHuOx6xLqZrOcdMfAH9biZX5uoiz
         q7jA==
X-Forwarded-Encrypted: i=1; AL+hErF+L3MAgx1JBCteOPbrNphc4H1LXui4xveQKjHE+tWrAUz88jTrDVaDYiVTu6PwzYRWMbluKa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lNBQBBZGjPWgWqR0gnSNFnPDpgqXoM0VGUQJ3JIj48EgEGIgz
	oApnk26vppl1qNovftU6tnYoMkhQffwDHy12Xk+k1PKU0IUSf8hLeoIF
X-Gm-Gg: AZFdTZcVvEN8W4fNVaPaWbhxDS1J+VCvZLPyOHEmqhz496FlStY35z4gdjwVCKEbtqW
	sPuT3gRSKRcEOR8HxNF+rDclxWUVagbs412+HkK9pZRz9zGF3RDxOuSisUbQmDIQozHE9fJ4VHg
	bbrFDMp6M4fsZm/qWgp45BIFLXtmROv7ovGaN0l8/2UFIcIS7pxzjO4fdVb/kz070rySV/RX+F+
	UFT58vEvQ2s8Y/TtkqPDw3rgMsh4bBLrDKtla1f57W7gONFwBGog0NG0nyXWq15OaQQCVyfsgA4
	6ZvOw7tPss4X2GkUVjAugng2+s1sbPqBstIZdNQ3bju3VjTnbwC8uOO0dXjDEvqbdZ6SJFxuv3C
	ZBo8975d4pkP0wS2xt9EHjf6nxVf/JeK9rVbMCVT5JtQHKgnTEdB1PG/bHztEGhx1+XCb6o/PV5
	+gLT3P/TL2coOvej+pFl34nnHGjRgZLy39OZsIABpqAJM5I6UjfAjru7H17/YF2YhjOl+gouO8J
	G9/6PGxhXH9X7huCi41/DVOhfW+m2tQ0o6fxx4cYVU2L/g3INwG6hW2yxEhR0Ro8MGZz5rZtcHV
	s3uH0lpJtNPAKRxV0KZ28NqGYelYLc/ZfbYhWjdffrrX933X0b+g+lhijto3yAQJJWviB2bjmnJ
	5bHB9iGi2rrLl+jSqEXziMJSG0XzQbQMxeIv2KCSEK2gmJhxRxQNs72xhCcrerRWDrkFfFqWOtj
	ywhL1AwPJAmORlWcP7Pf2PWWOeuh6jZWFmuTe1izEx27Jl4chK30ZTnw==
X-Received: by 2002:a05:6830:438a:b0:862:c685:84bf with SMTP id 46e09a7af769-8643c11a96cmr3043456a34.4.1796844949896;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:40 -0700
Subject: [PATCH v6 4/5] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-4-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on SPI-NAND can return the spare areas of some pages twice and
never return those of later pages, while reporting both lengths in full.

MEMREAD limits the data and the spare bytes of each chunk separately,
each to erasesize bytes. spinand_mtd_regular_page_read() walks the pages
with nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done, so a chunk whose spare bytes cover more pages
than its data also reads spare areas past its last data page. The next
chunk starts after the data bytes alone and reads those spare areas
again. mtd_io_emulated_slc() iterates the same way for SLC-mode
partitions of MLC NAND.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all 256 KiB
of its spare bytes reads the spare areas of pages 0-2047 in its first
call and those of pages 64-2111 in its second. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095.
Other raw NAND reads are not affected, because nand_do_read_ops() stops
at the last data page.

Limit the spare bytes of each intermediate chunk to its data pages, as
adjust_oob_length() already does for MEMWRITE. Leave the final chunk
unchanged so that SPI-NAND still returns spare areas past the data when
no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 7e1ea2f7584e..c4d4d19adaac 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -790,6 +790,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

