Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844952;
	b=3yus/DdhymFW16O02Ims/yeKy9lw6h9agB1BSYTYUjEFgzsyqgyUjfJTFLdHnnQMzZ0l
	 NMF9SS5xLUNzMJ/ptDHnZxXbTII+BhS8SMzw+qy6JGP2DLEbBOxjgKQLcNxCuJ843u2RE
	 sXlAxMESBYgBFJlLb+R3ZV1osnlFgT3Dcd/Db+P8ZY46yqjp1+7hbkP6z4bjthhWyZivx
	 bUF+5GmQKOXl8ATL/+EGAAtd5hotOxdRE4XzTFIdsPi2n+KE+yjrgm7Mx6Q92E0Ft0ycI
	 wg18xsUlT0+yqutsYur+TrPwolCaR+GlDq8dExcYTfd+HIVx9Bv7zW3y2zTeEt3lJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
	b=45RfcNfMSyRn0AMJ+zVneWc+PX8m61A+ixlXWeHWl3jG/TjAFt7Cr1ASAwdZI6ukPgPP
	 HsUWQgza5zcyScx960oQWYjIMsawfJrGJ56T+EfZPWkkRN5q4n/dqfF3XHJsxHJcJMk8s
	 UprPc7gdQj6syYrxZqqRmYGQxzllD3Sx0swOo7m0JkOrs0NCv1qNXt95OOVFpdxloWd4q
	 RsNTpQhL9T8TwQJd4rWmN+1Kd6JwCGtTaKVYkSrTQIWqlDZMk09l3kLktcd4IuLVeWGq7
	 YXzE/AS5wCxvMUTfYbFB8G+JW2LNlc+RY67cZLwA7oFiIKji3vT6t9kJGqPeo035sYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbcmtDBX;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D9E606A6AF
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D9E606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbcmtDBX
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862b090e41eso750253a34.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844950; x=1797449750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=UbcmtDBX1+dKNF+b407g7V7T3IC5m1vJUd0oE17ZQSiqFrOD7yP0C7v616yhFEyG2Y
         DVOMO1nD9xX+rEnDSs3hsitAHyw5qf2zMvFx8pFv2TTjF98ZkdOClVCA34pseqEs9Via
         Kd98WI00EnrIV0ioIeUyVZ5vkl4ZvaRjp3g52U+0tqfwqhFQY2C5oJ6iFoUn3EXSTOyW
         DvFUX/VZoR5G3BvNepg09/rx1YcP1r1K40bKHnNQeebldjUwbR00YKNddVJ6RQLxO/LU
         nKUn74M8wAzBNEo9/zlP3zqm+b5QiVf1RtXCiVhQ722PBD2WHF5J9KQwNl1ef3Lz80KH
         LJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844950; x=1797449750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=NTXeXbLlkBzjigGu/wx65psNJh8i2SfnpB8mQWBO5xR3uo21i2Mk/qykoYokONEng9
         8ILLyqcvwIsuCEbLjuidN139mG4EgitXze+aTG1T+so2LhSS0qqpteZ82sPTSAyNEk9e
         +vwRO6+pU3cmurnsgyxIzrHkeGsPHovAf03vWXUN8RaM3pEaBkbgjw+FWQEkYi0Hz/Pp
         rHGJaahOsG+O7Ah2iMW9duh6aXCGtpDBUnNYUYWb2ZV3XhcedhS1yDIK7o9ehrJe7N5X
         OOtzCv58pO74ZZWomWFzw+yqPIzgpWTtXR5hO8HvRHWYQ8hrCwgqEntJGAyvve2tnsTY
         UuyQ==
X-Forwarded-Encrypted: i=1; AL+hErEc+QWYlMZJ0wf0bs5CBz8t50Q1DJ2/4S9pyfLu54RzUta21HFkvWFu0y+9VcfhA2M/tNM2d24=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e7C3UzRtevFBx34oyolAiyZjXU8RUtUcRPubCViG3dSH9EInL
	xbZPDMosnbI9MYkkp6H3JVrO/khrSyPDm0URHAvkxuPhQOWg04ccwFiTJwmCQdBS
X-Gm-Gg: AZFdTZe8SlwjrvShcujFzR6JNWrnjNuqiuIcXbD8GCm1Rynusl7E5KH3XNuMmk1DZfy
	YTapWWuTj5+FSYAc3u6GiJ7KzpUS/LlWBUsfY+tAm+zrnGssMJj41b0DFuFij2Zybbe+SUA5Iuj
	H3TLZG8VCQFUYPyZd0XHaRwFYuqZECRL1KnZ9PP9ZIAONcJj3FIwFxl3ni5/uJiYAQQjqs7zdfB
	2ANpZNKOhDhc3/KjHrCPVqqd3T2hsJwwaR2XFULnp8DLzX8cKRIMvjTd34zTiQzUR9dECA5ONfg
	egCxp6NO6J7AKLjIalBiL7EC2Km5qUKbvlBF0gp5Owk2QOvqzG9tkkkIsN0vmlX2Eh1rG4NliiV
	BXTdzPYtjeD0A2HCR0C5lxkyYdzHTL/3hF19VZ5m3NEZdla/C8CmgMy+S4vFkaxbQHtOU8cMmZV
	wCpK91qQ/O4Q+deWu7H4mTMSVQXJmazeuUR5gZR7QwxJ/SGmE8VcxsvhWJZV2Y6TpS52dEl5ZRW
	qVXEhoEgmvoBc4iEgxNqpzUcpBs2vcUtPAg7INF7Qz9bScP/v+tzCWAAbtsBjF1DHYACtZhVgsC
	jBzG/2x6SELqyytJdmOX1VAcSAUriLMAtKYY76Na9Uwm0whAqpMmVUuTi5fX4Rw7hCEWwSwva1L
	oR9ayxEY6yAhUpM65oawxY5qxbEy7tFJAKdQ3Be37zPSiz4hXqrZSWYD+a8EXLvxLgw6GHCaAt0
	OpVspqtbAYsgYz6D7oBsmOhSiEbSSe7R6OlztcmCj/oRCgB+9S9E4yCawDLHlC8SWYGCkuEKgPw
	C4=
X-Received: by 2002:a05:6830:924:b0:862:c172:769c with SMTP id 46e09a7af769-8643c53496cmr3504301a34.29.1796844950627;
        Wed, 09 Dec 2026 11:35:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:41 -0700
Subject: [PATCH v6 5/5] mtdchar: advance OOB-only requests past the pages
 they transfer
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-5-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes. The check before the loop rejects spare bytes in a mode
that has none, so every OOB-only chunk covers at least one spare area.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index c4d4d19adaac..35fff3aa5f84 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -665,6 +665,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -684,6 +685,14 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -694,7 +703,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -718,7 +730,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -769,6 +781,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -779,6 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -788,12 +802,20 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -810,6 +832,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0

