Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862558;
	b=LvjLGYSXyy2VRmt2J6Bx2KsRbqq4hHrZi7gbILexoX9JJTOcXWpxtg+Asr6g5Dwq9+L2
	 8JHF9N502sfDaMzudgvwbxY/c8uiUEV3DVaR9kCUhzvE2pyZl4+McFytmGkJRoWSbOhT4
	 wKmjcq/QUUlvrnOnnjhlnX8sT3MCDc126AoVJTWe5yOtKanus/5DkicwzVvZ3LsgPgv1I
	 PdA/GyYxef8Z0vCpVKFvTly/XcGusy3XLhCm4pDXiNn9NgARKoyOgb4XPdZaeIDiuIkvD
	 lFpVeclSwlPTW8W4sJykWc5pR+qB3/qYU3CgcuGwDkSOARHi7QdhgXZB/eRzj4RYVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
	b=OevZyCWP7qtRirZ1UQY+Pi4akzFoYuXlnyojoJDBrMezaYtlWe4XVOx9uPzHzp8ftbpN
	 TuqmeW1UiQg2ZwVqW1hgaV9MGM90U3ZzfH9ILGit0H6cTuUoiuoIyk9DukXOjG0qdSMTI
	 iWnFV29csA5KEuL5undLH/byHHvflwFTlEISAH+dIZQMuaHTO09EI9ANdlS1KmN7pESOX
	 0GLjza5RkG7PdUKOXyvkhl1XvVVjE9mr/317Fu07unRMlf01s3LY04ffPGeyfHPGFxwS4
	 GeiQoznhlZ8YBguAbdXGF+bhzvTN77g8UXIM0yYzxjy2Xhwat+YsEhqqEPYSPHj0FGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq+RkmQR;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B740B606A6A6
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B740B606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq+RkmQR
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ac798b8bbso76520eaf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862557; x=1797467357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=eq+RkmQRYu9vMiKptcezKEH9i7knZN+xGZn7/bD8fMfTCDTWRKbPQFk+eme7sZ3YsK
         aM4Zg2ciGMj1YHKmod0GC59J7vSZseem8MxLzQeMIZJ5z6W34jokDPalreuN9vD4nyj/
         S8gPhdns9CXeLbWM8RFjYDIi0aemLSnFw468T5l1wij9UZ8FtPIe3Iul2UJTxuCC73R1
         gp8oCiwQPG+0FjEYIokeA51BAC6Fh17jPncWRuIiINspQNU1AT1riH7p2H1echy+izaq
         +OAnEELJhd+9w3iCFDGkMXFkoCg4LuGLu7pbMUY7W88NDI/i0zlIIX8q1rFt9gEC4oQx
         QuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862557; x=1797467357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=q/INll38ZxXKm8trlfcWiFWfM1nUHFMgPda1FoNtlBm/AfeqSkF3CX4vne3jb+4urG
         c+qe8AKYgJ3FIKxw43NwCSx+7xFUDjmHUG4kCyLmXsaiZIBJHbIv8N8k2k6O9N/lB71N
         XkBORWJNI0I3EsQx+0v2JIGr1Po7xm7GfUWYNdkwm3kwRiGq3Vz2HnfDjdqEIjWJKVyI
         NYqnNJR5190QBzV10dYNGm83ikKXN5MJszbH4j8AFewXhU5vs0qcNl2R8y2it9mNLrBl
         TZhpATsMU5nVu/raI/s5qqw5FQ7W1sw9nRMfgQdcCwi0CFb01DEp0kXSXTPw7tOva/IC
         Kqpg==
X-Forwarded-Encrypted: i=1; AL+hErEeZvABVJt0SCH+UwsNHfzQ7GVaTpDarJ+aqOxEKjChj2RjAULy1gaPFIpjVrq0UaHMx6ap2yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XwUx+ERoeps9nO8k7hospSVr/Gv9MSl0RNn+cdJzIx6+WQvFQ
	axx+a0t6P+DcKONQqZ93A0cDXV2lIliYvxf+GaJA3OqFx0ggSGsl7HdTTdOoHwB+
X-Gm-Gg: AZFdTZdWhy8VvFZuJNIdhMJ33J/XfnQYtTRcivr/j9eOHLEvlN4obw8+z4ZWBOpKrmz
	9BKahnJ5aZSA+NqTwiZ/Zmg++7bjp3HWhdSxjvE6lYbPqEXXY3r4DAxw5NfTJGAz71JABx6Kskt
	AQYpin8f/WBn1jMROm71wEjGEoD/WRnKPFTtHkDXAX+8H76GPNBKrfWHBpVWSWL/8dRUMXHEwY0
	HqdMgH6jlWoAiqwWV2+0Aaiy5tT+qT3gbm3SAEBP3qqW5hiGELFCfGCquL+Es0nZZImpDNHHr6d
	WIajToICcxLf0xK0mCFi47ViGnugU2QDHmWbGq/o15t3A6VMkJz6U3hwA8+z9ffVrLUJbiqrQ6P
	lMwbELng3IESu312M4HTeHo4b8CfjAmZrsRjp9zRI6uNm4ovMLevmcGXpaBogI1tsvPYY0HyRy+
	nqMBCwD41YWGkN+aGzlKRAitksQM47mb9rT01u599SXSkFDdjgmX08E0ZzlnXsMvNIfh92G0Wm4
	qx8QQVVpyGIRGkrSi2rDgU9U2UhKnNxKel0DrUGodx3FqgknVlCl0MDjcuVVZbm1UBK60DBBXuf
	m4WVxf7LaO/82kVZsfIQ981UEXsE/EXkYHF1X2zLbEcOhvn3jsFldQyG0LsH1J/aJnz+mnu3x0d
	n0FhNycRcKp6c7Jhc6Hj5JpTOJ+ENVP38VNPgF+FjKYqB95tYnNOcJXPwUY/dmSBn70psbP6p7+
	MdXOcqEI5XXc1kPRuVpzVhUrgzbTB2bv5fi391Cf2nGSKpTjN2uINonyc=
X-Received: by 2002:a05:6820:8599:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71c29bcff88mr2707486eaf.48.1796862556698;
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:08 -0700
Subject: [PATCH v7 5/5] mtdchar: advance OOB-only requests past the pages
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-5-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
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

