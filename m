Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844950;
	b=R/pzJ3HIHx+3i40W/AymuzxBMomkEMFGp7NieUkX5nPzWN+oiagUAAkhZA+tP3funPBd
	 5AQAIN5GTWvsh4yQexs35/PAndOvB622rzFIcKmYIcW074PvNIdRrXxLcTOQpuFCUrXBk
	 8FlJdyG8JlIniaN86yuyvmK+jTloFrxypeOTiIsukvBz86+ZybBKNCSSIpHeHxkP4nHiR
	 p80brxplJJsBaWoX1kY2HBEfwAWuay4WhfAqyvISdqbnE8pgPMvSb/NJO6RIEqmuX3flG
	 8JUq7zub5S/JBwEzLBOuU0mLL75tElyHpBuVKglM/b98XoilhlYJr0JR1uTWVbe0QSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
	b=U55yMSrE6e4/ywTOaN3WjYFEv4zTJQ0M1OwyK/vlk+aPhzcUl+rqNc99r/QjSdnlx2zT
	 5SMwuB3e3MBRxOCV0H+Mqa/YyoLrow/INnhp8pOz7fmzQsJZGuLhiYfRJm6rX4Vbh6xbD
	 ZJdltt9iBbhkHgHcGZFsLSEMnijfNbaSfBXtBlh1Wpj1UADjcUStPd7ilcjM4OlVH5NMU
	 /gkVfke1mYnh035vt3RUkb2r7GNwF75VJHVJhLxe4KGVxy89xK8sUIm0oPRgDgeZ+t6WG
	 Gy2Z8cRlbvIBj06TPkQXHTAeqkqKGtl5tMVJW6+fIdZcqsLJE3SxI5wIcCcCTfHw/CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCrBB6ma;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FE7606A689
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FE7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCrBB6ma
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71b945cc4a6so865315eaf.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844949; x=1797449749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=DCrBB6maKhoISw2e3w3IxR6V+AJ26vubmIScknbObIVtDiHSE6TdixiBYf6bh4yRKK
         Iku9AZVG8IJitejGyFElw8KafVXlmI8SCVesC4eGrT2gaJyulBYQJiDaR0Jm7M1UVPdU
         QA+GMv97DBaItOOOlMRsHVPGhDwvDWB/qlaLGp0ddGQwQvzCoU5we4EnKgm1L30kVsgo
         S95wfjwHmDGBNtjCKDR+1nmmcEm/kIah04eaxX6IIyt2xp8XqLoO2Zp/CbQnj4+FUwWO
         Tlv/V7TvcYV6MgeZY+/wIp0sCMjzwCZT9cgfF1LSFcOlB2Emax3wg+VoFeiLPNkYb245
         ydmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844949; x=1797449749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfGFAV1Wjx37+Hz8VDrXwyMQlnmt71FWc5MPy1dOzo=;
        b=kgOd9MMrFyvCUyewNtKKhZ4MjTc3AtSL6gyqfk1xTt441LV0HYSKl+2qj/FF75HP05
         P99i2GEhpg0hVUTIq4UYx6tPyRMlTVEqhd/3SW/ofm9wFXHWeiveuFFu1i2eCm28v/rW
         A7JAcaRZn8RzlJIC3vdlUxgahuNYwwad1Mh60POWazaf8jz0O98KRZH2QWY3R9kvatk/
         yPp5fNpc+cHB0Gl1x1l5Szqa68Iw2wZuUZND7JG0UEyhjqgSOlnstJvL1XzYX4RBENnt
         l2XuNRpIr26XmUSNw9ncQtFyEE7uGL8d4Hh+AWXYInw/gOJKPA4KruX5xoLftbqXbIFu
         RBgQ==
X-Forwarded-Encrypted: i=1; AL+hErGRe07cN76mN3nigh+bYwytFH0uPOrA2qBo/T0K7O4RbXANQ9SEHBmfNkpfUY52Vtr54iWVwSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yhPBlEDqLCzYb6WsgbwsyUetWUkSdIIsNH/bYVbZ7qI1WQC1k
	+IFHKFzhvH7zjuT4VY5MOBftT0lZIkPN1+05CJcyz7X3mV0m6SIKqxdb
X-Gm-Gg: AZFdTZfhcwPVbMTkfihkT777rHUkFBkvop6zUSA937omW09/N4ZBUxFP+HlZtXj4Aec
	MPJbO49tgv0DT2LB6o8BbHfu+OcXEfeUgm8QHbvlobNGHyBy7LrxvYEyTcuUURNezXb69wCoOHQ
	7kfFqUMYd+Z3K8wrcCjIeVmRcZQrUcvpoMkiE95+vBNvYziNQUr8C1KGk0bpmEqPhD+vL+lrqMU
	0cmU32jqWZnt+t/c0guoYj9S6ozKoeaM8h5JzB3UzGCZXhzmYj2PGhT9qD//NCTxHqG74IaOdlc
	LHMLvS6SUqGGOy48USZoCEVgWVoj0ml26vAkMo48Fo2QhCon1AeY7XAkMkZOzWuwN1UatyQYgi/
	KpZixxZj+hucAvIKlMrYPSaAUpPrFlYB07i0qPygg1J4gVCPffLhNJmMIvrvTZfzYhEvPOqQfJ2
	0Avx8sBLjDGk69z8sRm4uq81bqbYc/lhf+WbP4e3TncBqqC7wTfzexhl20t60UEQ2LitgwwYKbp
	xrYHmYh8Fa6AzqNWp8cIFD0Nx7M4kXVTVqlVzxg3U4icCqw4xz18Lfjr3t9x10uibCNS8z6Agp6
	eOBDbb3AtW/Bv18+jb1W+u2iKUWkv5aGlQykhptxwyyvOg8zEJtXFxrt/Ftw2CEcY3uNdaJp1X4
	jcNobuMlBU7tOZHqkQoGeywC6dMZKU7OzZaOFthMF+EvxMoHTL5bqfWGuYmNvvFvnHYsmYAL/F5
	Xqwm6m1jOOAhEscqvdOa9OEDYM/doZKwXAPUpraKMB0SIl6fY7RDkTFQ==
X-Received: by 2002:a05:6820:a788:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c29b68472mr2033997eaf.35.1796844949165;
        Wed, 09 Dec 2026 11:35:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:39 -0700
Subject: [PATCH v6 3/5] mtdchar: reject OOB requests that run past the end
 of the device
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-3-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD whose spare bytes run past the end of the device can read
part of the request before failing with -EINVAL. An OOB-only MEMREAD or
MEMWRITE of that kind can instead succeed. MEMREAD and MEMWRITE check
the data length of the whole request, but the spare bytes only one
chunk at a time, when each mtd_read_oob() or mtd_write_oob() call
checks its own range from the offset where the chunk starts.

Check the spare bytes of the whole request against the spare areas from
its start to the end of the device before transferring anything, as
mtd_check_oob_ops() does for a single call. A combined MEMWRITE whose
spare bytes run past the end, including any spare bytes in a mode that
has none available, now fails as a single mtd_write_oob() call does,
instead of dropping them.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 283c649af76c..7e1ea2f7584e 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -595,6 +595,19 @@ static void adjust_oob_length(struct mtd_info *mtd, uint64_t start,
 			    (end_page - start_page + 1) * oob_per_page);
 }
 
+/*
+ * Check the spare bytes of a whole request against the spare areas from its
+ * start to the end of the device, as mtd_check_oob_ops() does for one call.
+ */
+static bool mtdchar_oob_fits(struct mtd_info *mtd, u64 start, u64 ooblen,
+			     u8 mode)
+{
+	struct mtd_oob_ops ops = { .mode = mode };
+	u64 pages = mtd_div_by_ws(mtd->size, mtd) - mtd_div_by_ws(start, mtd);
+
+	return ooblen <= pages * mtd_oobavail(mtd, &ops);
+}
+
 static noinline_for_stack int
 mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 {
@@ -624,7 +637,8 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size)
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode))
 		return -EINVAL;
 
 	datbuf_len = min_t(size_t, req.len, mtd->erasesize);
@@ -731,7 +745,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	req.len &= 0xffffffff;
 	req.ooblen &= 0xffffffff;
 
-	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size) {
+	if (check_add_overflow(req.start, req.len, &end) || end > mtd->size ||
+	    !mtdchar_oob_fits(mtd, req.start, req.ooblen, req.mode)) {
 		ret = -EINVAL;
 		goto out;
 	}

-- 
2.53.0

