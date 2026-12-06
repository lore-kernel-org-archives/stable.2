Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551160;
	b=Iq43l2CxbEUM6u6qZZR66HQQ+SqerO/GxHQ711L2oAswY2/afPawdnX8KhmmFM4XuMLa
	 X8aJA+oufbma8jaQLS23iFUv8TJkUwl6xCYw4jkWCSO4hW4Ui4xDrlHmxXjvkiiXLpTsV
	 eDWbAeaWZBfVMMPrvEpHgLj4cKGI4ijH4NmF8hvV8ISG1jU1SAjNVGMv2ifbsJ2p0orBC
	 Bfx658zFp6353PzezZ5SUPY2LMH00XVOAh7S4C7NDUbJ1p6msYeh0MsQJqb5RKX4+Ircy
	 soBPgrKaXPhe3EmYlfbC2IZwyuklnS8HOGSwwL5blUWufWP+VrV9491LzblSSsIxaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iUKTrRe4ipZng/H2dPUgwPnGnsJURTCHe1IJmG01mOM=;
	b=bWFz7EmjoYlJRCcRw4EBBYAZa0hjtLn6L3byjpuFwD1gGvbltmHvwQX5IiGo+jeikfLq
	 xoiKU25O8B8pdTWZfDtOp8UVZsVMUEzWw9v4y6Tp1qJegNCsmrUycqt7PQf7UPjwnBvWY
	 z0BPqO7JQbDptYrnlxSdg75lUCsk0xBaGmIJ+kUK/9HIPuJ38nDkc7jIKtJfX+NsKYumF
	 OM/MmA2ryvbxI3xA5dB8IXnbqkSqsfCeMDStroierJh8yvwzT5JDWssyrDJm/l4WmCmoY
	 TH5luczYQ0cBZDqze3+b4OVlxe9H/s/YTYQUaDCcVQLI3LkD4IbOs1mUMbQrztj4Nqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LY2met6U;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63C5606A336
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LY2met6U
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8451a619da7so1598809a34.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551158; x=1797155958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUKTrRe4ipZng/H2dPUgwPnGnsJURTCHe1IJmG01mOM=;
        b=LY2met6Uy1bvILRZu19VA7hCBnEWJUB9A+toLhSrOL+Ajj91gWaL9ADuK00kvoMfSI
         bTBXwbjfo3qFlWflwskw9YsGCQcF6eZruHo7NAx6F5uAwN+0nMAclXuN1ay8TJcCBahO
         jGq/M4pCx0DPadHV07IH2FrgULkolPVOXloG7pOep8ElzDPK8HUo6Pt0VuUrupp2W4pk
         YlQIV+yuTwajnDC9lDwNVO4oOyLJRZeBsH4/LFJBPoBxD/ZLp6SbUu037FEiuIkLLs3B
         qk6ead/uq0+mAJv2QtXRUFJ+rt+10igUFEisKLfLEyv7vTP4PLrYJKOYcBxJlK6y7fdh
         63/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551158; x=1797155958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUKTrRe4ipZng/H2dPUgwPnGnsJURTCHe1IJmG01mOM=;
        b=FeOdOqfeU/5zoTez3RFhrtr24KmafkrwU45/q6NcwGV9zk/0AoafO+CQjXW+L1SgEU
         fXyNFL9lDslQTRzHPXTjK6MB7jkfqTVq4NldbbwjbcHgTk92YcxnKtBqB7eW/9MDvAiB
         j7Dbtf7XCVkcoHiYX3tdcN2AbSZsXyrCb5XtZ3hwPWNFQTGg3OLCCXwWlbMrMTQyGege
         SNnXVw3ALA+E/uXZW3n+vry384C9bJ0OT4gzsBiMJYbChy6uv/d5DBvD309jPfuCQXMz
         kLRK7fsOr82KaYjLu9ft7NJ/RKL9OJ+kf7XVmIxoVUmEnAlPIZG/ORVzFi5hhSLGcJsZ
         ODxg==
X-Forwarded-Encrypted: i=1; AL+hErE5V63ZRddWG2arOR+mriLgoXuNn6RVWTI50ZpC7OfSp/rxgHxngaei9933EpxKy78QnhsbHRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QpPonu8mVLRhDDDh8Yh48qN8la24bcLtf8oU9W/UHz9u0SThW
	VFASstgT+3JXltOq73UacKNHG7exSRPSkfiiBREKhGB4a0KFcHECVH0AfVAYd7O5
X-Gm-Gg: AZFdTZfUS+h08hb1vqnU3qh6g6WKMF99S380LyVZvXfkEDOMcLNuI1cvEMYoxErbZyb
	beLrERm1ismdVsmBQNOM/DrddmbHw3A2OgC7MX3e/41Hcj/N2kquXqAw5KisbVseqdd3poKHjk2
	C4o86ZaiDZ6yy18tQYjCdOoBr+n0+OMfeDYQIsLmTcRoAF/lknm0fs4WKwkrrMw2ArTmDjYzXNY
	08NTyttRsb76+W4eLUiJ4kJTKFqnE5ueKwsIvB/8FusqC0RGPNfsEtPezFZ3fW5Y4P+tNBsnab9
	JdXlgy8kuHv9zZIyIvl9QE79lEJQcIpeiTTYtSmBGeyxH88LDJfDMm0uqVJ13OrRIYN1DyNq0r6
	16ooJbABNHhIBKvw9MvD3T71f74u72hgKXkDpB1yxOcIra7GZ9JDItwN45nfoj3roxIPsnEMl24
	POPXVVIwqZQ54kX/kDcMF3OGpCHAveCMlw5ju+ZaQQ2nAH3+MOecPUSqgGE5h+0IfwIEeUl9nqm
	vyC8JwWrfpDTcLKhk0K5sqPoorjyUI/bza7oTxz3xNHXy7GtS/YKtnMEO/LCGgSsQ2iqA27DV+i
	fU90o12QAvXt2v3Ga1DhugZ26bySI4uez6bXZxQPDa3CsSZTplFgCg9kIN79qh0aR5cMi/yMGpC
	BV4gAa97FQU55MaRTXfDQAv2HC3tIkDIby7i7hRCM8yHnp2U+sVRnYZJJqXL//WG2c+XFJMjD6t
	3FLCvYv3GvHPQMKKsVQWSRAF7Vt6r/g+nvE9QD/8Eb8DDyawKu8+4nBau+eeW4itOA/e7vurJH9
	FYwLg==
X-Received: by 2002:a05:6830:2e04:b0:862:c089:d886 with SMTP id 46e09a7af769-863f884aa57mr8479393a34.0.1796551157747;
        Sun, 06 Dec 2026 01:59:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:50 -0700
Subject: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their backing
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD can return the same spare bytes twice if a chunk reads past
its last data page or if an OOB-only chunk leaves the cursor unchanged.
Conversely, readers that stop at the last data page can omit the
remaining spare areas.

Plan each chunk using the current backing device's page column and OOB
width, including when a concat member differs from the first. Stop
intermediate chunks at a whole spare area and continue until both
streams finish. Track the internal flash cursor separately from the
start returned to userspace, which advances by main-data bytes only.

After a short read, advance each userspace buffer by the byte count the
device returned for that stream, but only after both copies succeed.
Resume a single remaining stream at its own flash offset. If both streams
remain, require a common restart address. Preserve -EBADMSG if the short
read cannot resume.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 125 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 109 insertions(+), 16 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 2ea54fa33cd2..fe875d2e5f7d 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -584,6 +584,12 @@ static int mtdchar_check_req(struct mtd_info *mtd, u64 start, u64 len,
 	return mtd_check_oob_range(mtd, start, &ops, write);
 }
 
+static u64 mtdchar_data_pages(struct mtd_info *mtd, u64 start, size_t len)
+{
+	return len ? 1ULL + mtd_div_by_ws(mtd_oob_page_offset(mtd, start) +
+					  (u64)len - 1, mtd) : 0;
+}
+
 static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			      struct mtd_oob_ops *ops)
 {
@@ -593,13 +599,85 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 	if (ops->len == 0 || ops->ooblen == 0)
 		return;
 
-	pages = mtd_div_by_ws(mtd_oob_page_offset(mtd, start) + (u64)ops->len - 1,
-			      mtd) + 1;
+	pages = mtdchar_data_pages(mtd, start, ops->len);
 	oob_per_page = mtd_oobavail(mtd, ops);
 
 	ops->ooblen = min_t(u64, ops->ooblen, pages * oob_per_page);
 }
 
+static void mtdchar_adjust_io_lengths(struct mtd_info *mtd, uint64_t start,
+				      struct mtd_oob_ops *ops, uint64_t remaining_oob)
+{
+	u32 oob_per_page = mtd_oobavail(mtd, ops);
+	u64 len;
+
+	if (ops->ooblen == remaining_oob)
+		return;
+
+	/* Keep a page's OOB together when another chunk follows. */
+	ops->ooblen = rounddown(ops->ooblen, oob_per_page);
+	if (ops->len) {
+		len = (u64)(ops->ooblen / oob_per_page) * mtd->writesize;
+		len -= mtd_oob_page_offset(mtd, start);
+		ops->len = min_t(u64, ops->len, len);
+	}
+}
+
+static bool mtdchar_next_offset(const struct mtd_oob_span *span, u64 *start,
+				struct mtd_oob_ops *ops, u64 data_left, u64 oob_left)
+{
+	struct mtd_info *mtd = span->mtd;
+	u32 avail, column;
+	u64 step = ops->retlen;
+
+	/* A read with only one stream left can revisit the other stream's page. */
+	if (!oob_left) {
+		*start += step;
+		return true;
+	}
+	if (!data_left)
+		step = 0;
+	column = mtd_oob_page_offset(mtd, span->start);
+	avail = mtd_oobavail(mtd, ops);
+	if (ops->oobretlen) {
+		u64 pages = DIV_ROUND_UP_ULL(ops->oobretlen, avail);
+
+		step = max(step, pages * mtd->writesize - column);
+	}
+	if (ops->retlen != ops->len || ops->oobretlen != ops->ooblen) {
+		/* Both remaining streams must resume at this one address. */
+		if (data_left && step != ops->retlen)
+			return false;
+		if (oob_left &&
+		    (ops->oobretlen % avail ||
+		     div_u64(step + column, mtd->writesize) != ops->oobretlen / avail))
+			return false;
+	}
+	*start += step;
+	return true;
+}
+
+static struct mtd_oob_span mtdchar_prepare_chunk(struct mtd_info *mtd, u64 start,
+						 struct mtd_oob_ops *ops,
+						 u64 oob_left)
+{
+	struct mtd_oob_span span = mtd_oob_span(mtd, start);
+
+	ops->len = min_t(u64, ops->len, span.len);
+	ops->ooblen = mtd_oob_span_len(&span, ops);
+	if (!span.len || (oob_left && !ops->ooblen)) {
+		ops->len = 0;
+		return span;
+	}
+	if (ops->len == mtd->erasesize)
+		ops->len -= mtd_oob_page_offset(span.mtd, span.start + ops->len);
+
+	mtdchar_adjust_io_lengths(span.mtd, span.start, ops, oob_left);
+	adjust_oob_length(span.mtd, span.start, ops);
+
+	return span;
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -709,6 +787,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
+	u64 from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -748,7 +827,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	oobbuf_len = min_t(size_t, req.ooblen, mtd->erasesize);
+	oobbuf_len = min_t(size_t, req.ooblen,
+			   max(mtd->erasesize, mtd->oobsize));
 	if (oobbuf_len > 0) {
 		oobbuf = kvmalloc(oobbuf_len, GFP_KERNEL);
 		if (!oobbuf) {
@@ -757,28 +837,26 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
-	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
+	from = req.start;
+	while (req.len > 0 || req.ooblen > 0) {
+		struct mtd_oob_span span;
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
 			.mode = req.mode,
 			.len = min_t(size_t, req.len, datbuf_len),
 			.ooblen = min_t(size_t, req.ooblen, oobbuf_len),
-			.datbuf = datbuf,
-			.oobbuf = oobbuf,
+			.datbuf = req.len ? datbuf : NULL,
+			.oobbuf = req.ooblen ? oobbuf : NULL,
 			.stats = &stats,
 		};
 
-		/*
-		 * Shorten non-page-aligned, eraseblock-sized reads so that the
-		 * read ends on an eraseblock boundary.  This is necessary in
-		 * order to prevent OOB data for some pages from being
-		 * duplicated in the output of non-page-aligned reads requiring
-		 * multiple mtd_read_oob() calls to be completed.
-		 */
-		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+		span = mtdchar_prepare_chunk(mtd, from, &ops, req.ooblen);
+		if (!ops.len && !ops.ooblen) {
+			ret = -EINVAL;
+			break;
+		}
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -788,6 +866,15 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		if (ret && !mtd_is_bitflip_or_eccerr(ret))
 			break;
+		if (ops.retlen > ops.len || ops.oobretlen > ops.ooblen) {
+			ret = -EIO;
+			break;
+		}
+		if (!ops.retlen && !ops.oobretlen) {
+			if (!mtd_is_eccerr(ret))
+				ret = -EIO;
+			break;
+		}
 
 		if (copy_to_user(usr_data, ops.datbuf, ops.retlen) ||
 		    copy_to_user(usr_oob, ops.oobbuf, ops.oobretlen)) {
@@ -795,12 +882,18 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		/* Only main data advances the start address returned to userspace. */
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
 		req.ooblen -= ops.oobretlen;
 		usr_oob += ops.oobretlen;
+		if (!mtdchar_next_offset(&span, &from, &ops, req.len, req.ooblen)) {
+			if (!mtd_is_eccerr(ret))
+				ret = -EIO;
+			break;
+		}
 	}
 
 	/*

-- 
2.53.0

