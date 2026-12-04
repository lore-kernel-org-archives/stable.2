Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425336;
	b=vJWThWZ90fU7q1bIqpphlwaeiINHWjchrnDqJpZKW4Nn+hV0CpEsRNvAhW1qZGfeezz6
	 4GlHEkWAaM5GlZp7bxuFdECU+rHwKiOe6fT37TkGjOZ9Jc1x3/FbzyYJ37K3CSpIwpczP
	 CGqdLsW/POCCWKzsKjDxHcOKcA8kn0Fm/Tws36cqwzDOuOKcV2Hy3grsCo9x28zR0lt6y
	 UPv8HAxjgP0UizpGLE/Ke83yFV7ERtNBZaHPIl9fXfHBuLHxAvhNdufgyBmmvI5rtuYg3
	 y9EaggPdKyGANrWoT4A2quJhiLE3ZR9i7YstLssNSgG5/q2oCf9rsidS5nJ+wGlvBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
	b=hsX4sAVQLOhmGDwwaEdXzFv1FHg3PY7y4IuJNUe5i2pW8xJQK+gxTCSyMbyYEeqWoEGO
	 s9lZ23CFhMhHIpI/ZikrH4ecFqMIKZHGBcbXjgc/xhG1TZcq13ani4mu08KGBLxyVWLoq
	 lU8/LVlL5XfPPS2RzMaIugczzQeKwNDX+kcplrwilqBhd/x4mzaBjjADB5A2M88i7akxf
	 ULsiVgPD/us+NpLIxt0PmNWWvRrKiflslbs9dnaurH50JYD/wMKzV5zA8joYZUfmPUF5p
	 iwxk+bekl7A6WS2t54VfSTcNVi9pl4JwdaWcy0GCb9cGZrJkgH+uAfgen1eOuZ29t3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOuvAS7o;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363F8606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363F8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOuvAS7o
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4b5138f0991so1368256fac.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425330; x=1797030130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=yOuvAS7o9sZwKm6eWjN9CHc2IjR2L51i0ESpYWLLQX81ikqcWmtF4usxMxXYAQplu2
         zQiAi/0fVwA8dnaerAkD2SeyvXgAdlcemcga+OlHyH+HKS1TyveRj4KWnKupcqkAvly9
         B3pNQ5p8pv+dxDydcbdkazOlLoSEwYYnLfSKbsjFKQZZggWJioWIeWSjyJnBLCu6nzs/
         aNTPpiMLXaxVdUbk41Y4R+Ltlt3gIFxvPliHq59A/odamBdj+sgbPRBUavy5/F++fYOI
         ErQuMqRQxCyUsQlHgzEHKlYufNiY9M51SnabkuOR8JUjy0ZbVeGE2TPd9q/RW5HF6tTD
         9jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425330; x=1797030130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqDsz6EmTXxdXIR+OBhaPb9Xes0uqNZc5DffNYMgpsc=;
        b=mJt1bedWFqAhFgaEFe1KF4vM/etDtz6xVF2YpA7ziZTGkTQnJZQgJynTqBRHptEP6x
         ie4vkIDGyLozWDWF1TmByBxvwwgqGzq6fT3eILwowsPvC31BN/DWvbP/4LrHGsOnHr6B
         XETU01ZCiU/PxEE6K8jbAnO5SDBo3F7vVQtC/3LebzsZaoNt6PhgcigWo1qziHFoIon/
         Qr1EX0qmGhhEHf/43MmFqW8C3/J6ZFqYXugMuWhg+rUHjjdaTK430rF+yBjwdNWwp2UC
         9usOl2Zby4in2VlD1137PfkrHLwK8xa635KlgtjV1wlqRZ6LsI90b2xzfpMaQc4FlHVu
         Y7XQ==
X-Forwarded-Encrypted: i=1; AL+hErFItnW1dq40H3P2bF0XrOzUleVRLDt1LMNREDDw+/+8tqMtttT/08zK0PGbgAH+mQFa7tcmvog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UqoFgA0c2amNbERPFL4gG5H8PgxAlAjh3D8wEXm4kD+q/drMG
	5P4JgdCsJIYWoDJ20Wwk3l1oQ4pEzGA6Zf6dlTMv2pMtyychwdoMFBbN
X-Gm-Gg: AZFdTZd56dpFtpZAz3Ml/Dfd0wu3PgZLULha4mg67jeWF4uOIzmReipFoWm1oFN3Kfs
	euc1MoygBS4b+FWEa/RvM78TgcZPVHpyUs9lSyAJbhMcwc1Dr5CTQmu+JJoQvc6ElNgSAC1GjPj
	AOS5Y1waacxAMpw1oItEIj0Uo85hEPipdfyGJd4yoKGtptUlR42a8s+cIhE7soobodzOSUAQ/Ac
	9tR72Syn9VNw3u4/CagF/x/VbAcESvq8wPXzOIXre7aw4k94JJySX/0aNeLjoKUruMi9gheU4a6
	kwqZwMjU1j7rlYG2YK8+Ud4uCsukqMwcswGFa5IeRismrAberW/KhFxdzM9UD0oPwSqedfNgnfc
	H7dy9ORwln1LBI8tQhdSzQjeNax2lQeGTXyGVOZ1XlWy4ZqrY5qORC28s6lmS+A3wqjIzygv2Ky
	62y2IicT0aMryKlVd+UPkn/4R7ntoxjSugyxz3otUNRkKW8Pal8cGuHiAWLvFeD/tEiKJYbWiUn
	GVqbS+84pdqfMCDmU94WJGFEBm1E44LC+ICSLlzJfSYIUC9713NP9mzID3TLQhOF/t/5hW18Azm
	wDBSGJdvE5sJ9hELeqQ6EKEynsqYwvzwLR58/p2YU/R3KyqJOE06Go43SwEmIClzUWhOFO+SXDC
	80YLxHaGooZQYnDTnoZYIEbiGtHJt34Ces6ofdnHKyLXczpNyis8jufQ7KDOcZE8CMpQRppdZB4
	QDYb9vri9yZ5PHE3x2LcYwlBSk5yjRXASzIV99JzoQ62prbBdxmTlZcg==
X-Received: by 2002:a05:6820:2904:b0:71a:ee96:b2dd with SMTP id 006d021491bc7-71bdf734501mr5517305eaf.51.1796425329543;
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 16:02:00 -0700
Subject: [PATCH v3 3/4] mtdchar: keep OOB chunks aligned with their data
 pages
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
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-3-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE advance the flash address by the data bytes
transferred. OOB-only operations transfer no data, so another buffer-sized
chunk starts at the same address and repeats pages.

Advance OOB-only requests by the number of pages transferred. Round
non-final OOB chunks down to whole pages so the next call starts at the
next page, rather than repeating a partially consumed page. Allow the
buffer to hold at least one page of OOB and reject requests when the
selected mode has no OOB capacity.

When OOB is the limiting buffer, also cap the data chunk to those same
pages. Otherwise a combined request can exhaust its data before all OOB
has been transferred.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 53 +++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 25c59cc7f097..454ec3ec0c98 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -589,6 +589,30 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
+static int mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
+				     struct mtd_oob_ops *ops, uint64_t remaining_oob)
+{
+	u32 oob_per_page = mtd_oobavail(mtd, ops);
+	u64 len;
+
+	if (!ops->ooblen)
+		return 0;
+	if (!oob_per_page)
+		return -EINVAL;
+
+	if (ops->ooblen < remaining_oob) {
+		/* Keep a page's OOB together when another chunk follows. */
+		ops->ooblen = rounddown(ops->ooblen, oob_per_page);
+		if (ops->len) {
+			len = (u64)(ops->ooblen / oob_per_page) * mtd->writesize;
+			len -= mtd_mod_by_ws(start, mtd);
+			ops->len = min_t(u64, ops->len, len);
+		}
+	}
+
+	return 0;
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -628,7 +652,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			return -ENOMEM;
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -648,13 +673,17 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
-		 * the write ends on an eraseblock boundary.  This is necessary
+		 * the write ends on a page boundary.  This is necessary
 		 * for adjust_oob_length() to properly handle non-page-aligned
 		 * writes.
 		 */
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
+
 		/*
 		 * For writes which are not OOB-only, adjust the amount of OOB
 		 * data written according to the number of data pages written.
@@ -674,7 +703,11 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -739,7 +772,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -761,7 +795,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
-		 * read ends on an eraseblock boundary.  This is necessary in
+		 * read ends on a page boundary.  This is necessary in
 		 * order to prevent OOB data for some pages from being
 		 * duplicated in the output of non-page-aligned reads requiring
 		 * multiple mtd_read_oob() calls to be completed.
@@ -769,6 +803,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		ret = mtdchar_adjust_io_lengths(mtd, req.start, &ops, req.ooblen);
+		if (ret)
+			break;
 		if (ops.len < req.len)
 			adjust_oob_length(mtd, req.start, &ops);
 
@@ -789,7 +826,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / mtd_oobavail(mtd, &ops)) *
+				     mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 

-- 
2.53.0

