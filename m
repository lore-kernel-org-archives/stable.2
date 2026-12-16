Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417122;
	b=MrRMkVAqdyzvBxDHEG6EYCBi1nlaHuRqILohbENBWKO4xC075omcs/gH4WGPc/JMekn7
	 V/lKXEHLTIiAjMkkjSgFdn35f3rpJbsm6RgMNGaousmfZ7hklV7cjp+/0RUoy12Ol/w3Q
	 ZgVlgMAuWu0luh++Z91NV4d5LHhco9OxBBvNWEzGVB52N8p/EUXbu+OSsHgskv4oX2knT
	 DOIaive7N9dj8muhI45auMYye7bd3xbPA6ltpGwjipSkx4v+UtH5wySNk/GS0RtUidZJz
	 I/X+RXVrztPXWV45FDSgCrks47n5b1Csfedc5I8qx0D5cKHMfL/x8fozqa7YMdMrk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=+dHjqNNf0mLtjNnHNcbcd6wmJx2r7XGmD8jrpbKvdxc=;
	b=iaIcyPVrUWUDzwtS9VTShDZtcgtT52QCL+oEQq53zcO4lpWZKfYLe3eV8fY+/z3yypNs
	 hJz0VWtJffolKLR74cUAr+RRg1Gu7K4Q26t/Y/3hz4gQxvBIIgxo536b++jQxRjl277Yc
	 /y2OjOXGXUJ0lNfKCgQdzfBOPBU2Vp6TR1Da/uVCYiXjIHDe5lIvcdngiS4LN2KI7+ifP
	 Pv7GVBIi8Gq7ym3UmDIwcEYjFGZ9ge1R6yq98kipZHqJth1VKHtUt5o7q96csnzPM2PbH
	 vCu8pjpoKW3b81KXJwGNOKlRYlp18Lu55dZCpA9sQrefrodPINKSVBbs8F+mmWqGBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=orwhYN8s;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F66E606A331;
	Wed, 16 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F66E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=orwhYN8s
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jq9Fh4kSgz5BNRx;
	Wed, 16 Dec 2026 18:31:52 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797417112;
	bh=2ri/Ll1Vvk1lkYmy4YO/szcXY8yb5BduspweF17CYuA=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=orwhYN8swvboQkUot4bWY6gJ+rRxtS7AqWpXZ16kN5Z8AgoFe8Yj9Qo+qhH9HnrHb
	 zeHRbvN3lrzsEywyRLXTUCdG92itcfxhgTCnn8G01tyVV3PrqGf132F8YFbOZ82xuN
	 1tXxW6plLG9WFnot5lg/+cQxac8ks7JqXOROiPl5M+9dy29gMJOY36ziOvpIcfikYT
	 CIqpkj8TqfPThUMaNmuuXhyHJZgoaoYrB0iQxcF3UTtXJg3bjsvKIAmrVk7c56GVQX
	 yUKyp827phSOH/XARBLWGfkjpR9P+odqacur2azrajjD24O1ZsLsb0/0QIyvt/TOTN
	 UBTd4f29uBUQg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BGAVg8I071861;
	Wed, 16 Dec 2026 18:31:42 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 18:31:44 +0800 (CST)
X-Zmail-TransId: 2af96b2268904c5-0380a
X-Mailer: Zmail v1.0
Message-ID: <20261216183144689LuXcTU3-YYtG3ixbZy_2d@zte.com.cn>
In-Reply-To: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
References: 20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn
Date: Wed, 16 Dec 2026 18:31:44 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <miquel.raynal@bootlin.com>, <richard@nod.at>, <vigneshr@ti.com>,
        <linux-mtd@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDEvM10gbXRkOiBtdGRwc3RvcmU6IHByZXNlcnZlIHJldGFpbmVkIHJlY29yZHMgd2hlbiBmbHVzaGluZyByZW1vdmFscw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BGAVg8I071861
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 18:31:52 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B226898.001/4jq9Fh4kSgz5BNRx

From: Shao Mingyin <shao.mingyin@zte.com.cn>

When an MTD pstore device is unregistered after a record was removed,
mtdpstore_flush_removed_do() reads the eraseblock, erases it and writes
back the zones that still contain records. It advances the destination
offset for each zone but always writes from the start of the cached
eraseblock. A retained zone after the first therefore loses its original
record and receives a copy of the first zone, which may have been
removed, so the retained crash logs can no longer be read back.

Use the difference between the eraseblock size and the remaining byte
count to select the source for each retained zone. The last zone is
shorter when the eraseblock size is not a multiple of the record size;
limit its write to the bytes left in the eraseblock as well, instead of
writing a full record past the erased block.

Fixes: 78c08247b9d3 ("mtd: Support kmsg dumper based on pstore/blk")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on next-20261130 (253f86660c1f) in an x86_64 QEMU guest with a
RAM-backed MTD device and a test-only hook calling
mtdpstore_flush_removed_do() with a synthetic usedmap (16K/4K, 12K/8K).

                       unpatched          patched
  aligned zones 1-3    0xa0 (all zone 0)  0xa1/0xa2/0xa3
  partial-tail zone 1  0x11               0x22
  next eraseblock      0x11 (corrupted)   0x33 (unchanged)

Scope: no pstore parsing or notifier path; RAM MTD is not real flash.

 drivers/mtd/mtdpstore.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/mtdpstore.c b/drivers/mtd/mtdpstore.c
index 9cf3872e37ae..693ce3268722 100644
--- a/drivers/mtd/mtdpstore.c
+++ b/drivers/mtd/mtdpstore.c
@@ -471,18 +471,19 @@ static int mtdpstore_flush_removed_do(struct mtdpstore_context *cxt,
 
 	/* 3rd. write back */
 	while (size) {
-		unsigned int zonesize = cxt->info.kmsg_size;
+		unsigned int zonesize = min_t(unsigned int, cxt->info.kmsg_size, size);
 
 		/* there is valid data on block, write back */
 		if (mtdpstore_is_used(cxt, off)) {
-			ret = mtd_write(mtd, off, zonesize, &retlen, buf);
+			ret = mtd_write(mtd, off, zonesize, &retlen,
+					buf + (mtd->erasesize - size));
 			if (ret)
 				dev_err(&mtd->dev, "write failure at %lld (%zu of %u written), err %d\n",
 						off, retlen, zonesize, ret);
 		}
 
 		off += zonesize;
-		size -= min_t(unsigned int, zonesize, size);
+		size -= zonesize;
 	}
 
 free:
-- 
2.43.0
