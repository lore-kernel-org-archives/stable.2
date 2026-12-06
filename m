Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551156;
	b=M8kTUpX+yP4ByNys2fxrU7FOLBBkmnyfeEzMG/zoVwebH/jTHOVLMeprJ2lVLXAVTdXV
	 VsR8lNltCYXrVb8WCCzFW1EGSnNDo4p27MIx18jkiZD7SNLswGe4YLMtzvJkDPFgSWBVP
	 ToSPW5R1cL/SZpGdH2mz0+R7G+QKnxXU/XZlXTaMhzMKSQtSqKLBmzZw2whTFGrbs2adk
	 1+jepAUV/ymXxLgmd9y87YS5r+gREEbo7JA3JYEaG66ZTZ8CZMggtUj0owZ6AfGFe4juW
	 K3Dxk4Djzu72PawH1vJ3Akytt2wtAz653wSvVizdxAwcYnduFL3nUooAKXp2haviUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
	b=jrTYMVT9XJzkhmgE0FTLS6zhvxs9usSATZ3fJu2BiCb+fHSMmT1ldYH/TaLatmOK0l5w
	 KxkyDG4Ymy2dAjqX+k9EeOc44lSM6pRo3pvpwPcmP52JF50s1QE+gRB52TpWwkCetNQ0r
	 hCtjzNlcJqe4uGVGVXxxiF/ijyhga4hLc6dUNv1MG0wGEvlANzwburQ5/cQhlXAcVED+G
	 73R+uduD71gtypqahC+bApFrrjnofk9t6qtCXQx/OjVu221CEQbhFKFTakRPzKJv5Z45m
	 4UKs3XQ3PVBEb4+1GeeudEqy3ABybaOZqhAtlU5gBHHXZGOzL5S7lY0z65GdPl4dopg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjSdwb8B;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D34606A68E
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D34606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjSdwb8B
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6d68de53053so1759815eaf.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551155; x=1797155955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=KjSdwb8BdNN+Oknpb225VbbjVfgaLMfNCGCQrCA6/E//IQyrSBgHmI9mVLp01VMIX8
         vrnFemXVEFhQKrp5b2/f4Sa64sH2g6/EnxpwHWb6fqoC9dbW08CwTurcw/ljSyu2cce7
         Ai0o/wkXm3L/v8Ly6Bnf1YBksRKtAWkifu/lgxWPTYJ0LZaz5aD7g0Ow0ecqTvRrtjmf
         RU9k7bcUrp1ZjNgmksCdpSjIH1B2OpKqWnf9nJQEbRi6mo/FlFknkwQq6vG3oXIwGB5C
         /fxU3I4B7lcoh1bcmTounJkcyFGw9m0KlIqd1OdK2REcQOobKd85/51ZaToWx1P0bKyN
         iB7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551155; x=1797155955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30hVvmRFUNcFgv0hB6lLdojXbpG7TYTwdKd+hDIQqVY=;
        b=JrUhtbZ0XLx1pOMZGM83rV/Fg1uEa/SIwG7M+xFXueyOUWCBl0uVWY9Ktxzc9jyb58
         9WXrGGYovcRVOUffWPpEC2yU+5cKu7djH3FGwlrLKDefeKg1smPcYAwWrtpTwDhlWpWM
         Xq20HfBuglTK5KpqibNdNgUns4F+NruiL2T71RPeY5AKVCl1MCN7l8HaKF1v1pch0tfP
         cBnwHe/J9t32qpTZ9pVjcqBwJy78jGy7YHcp2fh9fdK1WkcWePvT1wfXPrzPRQF34HON
         EZMzPEHGuD+75gvR1Ii7C2dbESLE5jd4V5sRUmFrOQRaI/S2uxHBZiUhIomDZpkttejQ
         JmZA==
X-Forwarded-Encrypted: i=1; AL+hErFZjvFiDJl5FYb6rfChBhFFsQ5Q+uZoqtRNEr2u8y5Jzyg6iEXU6ZtCfn84qcJIKQUQXFwnPSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tBI4ZAgQM7uWewNt+Kva8WzCtRaipouN2eJrR1Uo1Acrqi/bh
	MndkLLvbXfU6Gt6x1jY7q8W8+SmGWh5VncTbPEi3L0dFa46aZDSmNWAH
X-Gm-Gg: AZFdTZeTLJGwUBuI1h/k+vMK1/j48AlG71lXrJiTNL2/9ZI5cOMt0043ad03ZZikDH0
	HLQ+CYgJbeOyTmvqOd7X8ujxjpiZggx+aubP58eYOh7FJ8EMKwV++IYzFvqg9ZAQTUXbkGtvLRb
	sdxD5POFDJX/1y3hRjOJqaYDoaoitzGvi0mY0+LUDsgjpvheRw40TVdxkQEevYQZDdzRWMlIyH+
	fwOlbNLHP5a+fx4Pndreswi79hQ3vJ8vAhHgOzZHENisHfXC/JJixZ/IgP6yNP2lU+rpA3AN+gO
	KvBYIuhuTl2B+O84I1IYPHMuryz7Lz1Y9hRMMvxRs34mIy40K5sxsaY/2gspq4Hxk9P25eISBcX
	DOvXOuQXdzNkmc3xhKzjn+O7RTAE0AeK4a4ohb7FVqmE9414O8bcMWRQpH6vbVkvPxxaqafUO1A
	/kFFDDS8CfDNOEQxaI0mMWyMavBYCfchNR6/RhcSq0ej8LX70dj4Lez5KFLHsZNv13adrxF4VHr
	Ri80J0uMiNEj4kA/r5E9JeFP4htmJEncMRyDDHdy5dThEVhFb8T1KXU0W4ze0SYoDbOonZ93wmi
	xJWWqMu5/Y9vgnb3IYEMHaYlQGSIkp2d+6uAHzWNzoH9EyuCcy89zt1ASZPVTgpTk3/5BXU1wiA
	inn+ncEYu1G56KiNBNQVi4zmwMlf6lgfILUdwoobxXXGmUAW4X6BruWsZQSxM9xgbzB3/VGD4m2
	iPH3NiXXpy7iyY5YG9bshSM5wzOc6RjqXJBOcDSldhJzV3OddCoSNGZ+Q=
X-Received: by 2002:a05:6820:a74b:20b0:703:27e0:354 with SMTP id 006d021491bc7-71bf21c4cbamr3938722eaf.66.1796551155018;
        Sun, 06 Dec 2026 01:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:48 -0700
Subject: [PATCH v4 3/9] mtd: concat: keep both streams of an OOB read
 within each member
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-3-5b23c7487d38@gmail.com>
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

A read spanning two members can fail on the first device because it
receives OOB bytes meant for the second. Finishing the main data can
also end the read early, even when spare bytes remain in the same
member: raw NAND and OneNAND stop a combined read on its last data
page.

Limit combined reads to the pages covered by their data and read any
remaining spare areas from the following pages. Only the first page
uses the caller's OOB offset. Preserve the counts on a short member
read instead of skipping to the next member, and accumulate each
member's ECC statistics before the next call resets them.

Fixes: 8593fbc68b0d ("[MTD] Rework the out of band handling completely")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 110 +++++++++++++++++++++++++++---------------------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 51690d5a30ff..4dec8cc067cc 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -20,6 +20,8 @@
 
 #include <asm/div64.h>
 
+#include "mtdcore.h"
+
 /*
  * how to calculate the size required for the above structure,
  * including the pointer array subdev points to:
@@ -260,61 +262,75 @@ static struct mtd_info *concat_oob_device(struct mtd_info *mtd, u64 *start)
 	return NULL;
 }
 
-static int
-concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
+static int concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 {
-	struct mtd_concat *concat = CONCAT(mtd);
-	struct mtd_oob_ops devops = *ops;
-	int i, err, ret = 0;
+	struct mtd_oob_ops part = *ops;
+	int ret = 0;
 
 	ops->retlen = ops->oobretlen = 0;
-
-	for (i = 0; i < concat->num_subdev; i++) {
-		struct mtd_info *subdev = concat->subdev[i];
-
-		if (from >= subdev->size) {
-			from -= subdev->size;
-			continue;
-		}
-
-		/* partial read ? */
-		if (from + devops.len > subdev->size)
-			devops.len = subdev->size - from;
-
-		err = mtd_read_oob(subdev, from, &devops);
-		ops->retlen += devops.retlen;
-		ops->oobretlen += devops.oobretlen;
-
-		/* Save information about bitflips! */
-		if (unlikely(err)) {
-			if (mtd_is_eccerr(err)) {
-				mtd->ecc_stats.failed++;
-				ret = err;
-			} else if (mtd_is_bitflip(err)) {
-				mtd->ecc_stats.corrected++;
-				/* Do not overwrite -EBADMSG !! */
-				if (!ret)
-					ret = err;
-			} else
-				return err;
+	while (ops->retlen < ops->len || ops->oobretlen < ops->ooblen) {
+		struct mtd_req_stats stats = {};
+		struct mtd_oob_span span;
+		struct mtd_info *subdev;
+		u64 pos = from;
+		int err;
+
+		subdev = concat_oob_device(mtd, &pos);
+		if (!subdev)
+			return -EINVAL;
+		span = mtd_oob_span(subdev, pos);
+		if (!span.len)
+			return -EINVAL;
+		part.ooblen = ops->ooblen - ops->oobretlen;
+		part.len = ops->len - ops->retlen;
+		if (part.ooblen && part.ooboffs) {
+			/* Only the first page starts partway into its spare area. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start);
+
+			span.len = min_t(u64, span.len, span.mtd->writesize - col);
+		} else if (part.ooblen && part.len && part.len < span.len) {
+			/* A data-driven reader stops at the last data page. */
+			u32 col = mtd_oob_page_offset(span.mtd, span.start + part.len);
+
+			span.len = min_t(u64, span.len, (u64)part.len +
+					 (col ? span.mtd->writesize - col : 0));
 		}
-
-		if (devops.datbuf) {
-			devops.len = ops->len - ops->retlen;
-			if (!devops.len)
-				return ret;
-			devops.datbuf += devops.retlen;
+		part.len = min_t(u64, part.len, span.len);
+		part.ooblen = mtd_oob_span_len(&span, &part);
+		if (!part.len && !part.ooblen)
+			return -EINVAL;
+		part.datbuf = part.len ? ops->datbuf + ops->retlen : NULL;
+		part.oobbuf = part.ooblen ? ops->oobbuf + ops->oobretlen : NULL;
+		part.stats = ops->stats ? &stats : NULL;
+
+		err = mtd_read_oob(subdev, pos, &part);
+		ops->retlen += part.retlen;
+		ops->oobretlen += part.oobretlen;
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
 		}
-		if (devops.oobbuf) {
-			devops.ooblen = ops->ooblen - ops->oobretlen;
-			if (!devops.ooblen)
-				return ret;
-			devops.oobbuf += ops->oobretlen;
+		if (mtd_is_eccerr(err)) {
+			mtd->ecc_stats.failed++;
+			ret = err;
+		} else if (mtd_is_bitflip(err)) {
+			mtd->ecc_stats.corrected++;
+			if (!ret)
+				ret = err;
+		} else if (err) {
+			return err;
 		}
 
-		from = 0;
+		/* A short member read did not reach the following member. */
+		if (part.retlen != part.len || part.oobretlen != part.ooblen)
+			break;
+		from += span.len;
+		part.ooboffs = 0;
 	}
-	return -EINVAL;
+
+	return ret;
 }
 
 static int

-- 
2.53.0

