Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551164;
	b=K9fUldM44fBnReVx4DvdlYgODxi3abnNDF23EydRQZmMvzcJkFGcdaowlbY1M8z6/a3c
	 nOEtsYQiWcybHnD2T5+IbrjcZAV8XexgMGQIgWbxqEK/v2e/wAGGfB7ZqDFdW07GgElC0
	 gY+vpAotvKUN7up8GN+xDIxuQ0TFv4fSsoCR3Vhz6Co8SEhnqAaarRBwxkz7JpIteYRCe
	 SGfeu0PW9NGYLpAu1ed35m0UsS0YdJZIFu0oXN9EY6AJiAS2YOrs7mUPtlh6Un9eV197p
	 henT5kWi4kvJwEH88KGmTv0x+FNnVV4ekY/MhtMYO1rWDeKBYyS2s3g33LTu3C1QuIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
	b=0TXeKwQQ3B18D8h8EkqYPcUYFy1LiwMrsg1Z3BJp94N5EXoRIR3XITLctmByAg8Of+Z6
	 WxDatuIr2Af+T4riNKh4XYX+laJaLLAX8eHJmTAIcmPsbS/XffJ9WQHRmLSlj1gHdCwqU
	 8Fd9Czr1jxC5YeKC9+UZjMmvAVm7VIMzYl+mJVR5R2n8SWH7VUW4LvDIn50Yn0xCFPe6v
	 hrLWB7FzA1I7vbrtpe/0VXMngFnPMcuOeFauj4ui/USZaI38vNSJzXGotM3xKvTyaEywV
	 ZqttY0C7ZATScxxczU7I8wo9bteADEEhI9JOuSc9a8GpDhY+zg16BeR+Tgzan3Fwx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFQNZt+w;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AFC60A2635
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AFC60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFQNZt+w
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3644122a34.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551163; x=1797155963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=MFQNZt+wet4gEDg0rkelUWOr+CvawmRYm50WBMJKAPR2AQzDVX7QSM6bkHm8I34Pi5
         Hpfe6BhrLgIzMIZEPUs6w9Bs0+IXmHhzNCJpS5BmzBQhEoMeopzNE+AdHkoJTvnoVUec
         /mTQLFbhq94ZdERfXryzH7TUdXhyaztjrNXSjkQc+AmfJ9Tg1G18SO8QzgLhWuWv1IvY
         oaSYHb+E3qMLic05RMt9BtCTYbBo6iaap5g9C8YtbUT/7KWRSoySbkIQ2e7O7faG1v8g
         kDAD9voNLd1dmM+ELdyNUiX1Jk8LkpGH4LIdVm63CmaynBV828ogiccm6MYCknPd4WoH
         jZuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551163; x=1797155963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXYHOmI7mHkPbv3QgfJkdwBepOfw1UVkqfT/TnHaEiY=;
        b=Z/HICLot9HY4Z5fOhiwhKeQt/GQnp5Pt9Tpo2iMwll7inbFKYYzL7hEzrjO4spo0ET
         1LB5/MXKf5uyBzsf/J3B0yNCwjcibtJk4CP9Eoi93XgWwIxjAN97sIr/Huy2wA3223kj
         hrOEjm5u8p21OklsCKEJGSQpBNxTrNAvc6Z8A4+YqMx13fNzvKriBdMB8S8RupRfTEW8
         z937lbhBdqHc+o3ECHlIcVSvdBRwjRZ4xpPhdqvXzzbPnK7Bp64dceKUG+gh4aSGk+lO
         SpRANKSItoIhqkqgCiV2+0n9XUjlMJf0JcvggnzvsaOuX4V8MUw6BEgBvSrUwJyp4AwM
         s0Tw==
X-Forwarded-Encrypted: i=1; AL+hErEfojMOY8mdJeD0+ActXREm+QoDAMv0LvMALpm4FoFszHz6Fx9NZurdRpO8ZFUulKMkjqCJBf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JWMkxIuGqnZzpt0nKXvhN2lB7lHwTTFfoRjPrqEyMu63BVvGd
	92aIeP3mqaG06XoEPfqAwHEjQejESPci1NynbNOPB+cug0M/6dM/3JgE884OOTll
X-Gm-Gg: AZFdTZeSC/fXfb+pUcfyGG53l0E0AScrCOVmXsCxo4zaBnueWv7ik6wLz/BcqrlvPH3
	pAcrudtk17y+yU1gUTBCDytPoy+tykTmTa4z8QXO/4WAYiQhfey+eSkec1H4tJjlM3JUOTbKcma
	zNqAV98MMc0ktkN53LxydiDu6XtsV39ts26OpXsdDdawA7cNvmNYxjH3FHJrmQVUsBOVDDQBnCh
	nmkGwfl73Sn6VuqLjrt4nzUsHYX8dPXDTW5Q46J6nawOuakNDoyIxNVo2dzXCBMoU66ubHeDg+5
	JUN8kaFhwGS9eTMG36o3sfLSlZdc00t5hbheimtin75IKPonq1x74JVGWRDY+0c190LWY/Hyi6Q
	LIrAJ7Gr506WrHf4gMs15wsNKbhn9fJAZyP6WQVu+Wl4pVuveMiPa0X5pWuAM4HYzxBSZXbTsDn
	8EdZOVELpaunxtmjJdilFwRh7Dl9+oVckvUXHI5DQWL63NEl4V/hWYohjTnnNoj+OJ1yWrzlWCe
	ItLyJoDzHTpQ2TVVc88jcrteyLv8RJCQZ7w9bZHGd+ZLWt7oa5ZjnMEGAld9wag1EcGpbT2Oq23
	JyzKXfgFbWVzbnCYfWgJzRJtY3zKCYsAVyut1m9Qih1BzXr6tQlmoxUabawoDE8fb8x19NGxmtT
	D9XUUKqLvnoc2AEWXLFy0amcU3XSM58SEVu09CN+uQ0FXZEJBC9iNOFHImxU75vPQ/C8axcJV7n
	LuiILBupQCShCa+vBai0A+x8cQkqqd3VuQG+hVCkZZQKRNxOI2HRxcSx6QQAbLaror7e4K/9+bH
	vWY
X-Received: by 2002:a05:6830:349a:b0:863:afce:26b6 with SMTP id 46e09a7af769-863f891432bmr7025501a34.2.1796551162784;
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm7633211a34.23.2026.12.06.01.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:59:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 02:58:54 -0700
Subject: [PATCH v4 9/9] mtdchar: retain ECC errors across MEMREAD chunks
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
Message-Id: <20261206-submit-mtdchar-page-chunking-v1-v4-9-5b23c7487d38@gmail.com>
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

A clean read at the end of a MEMREAD request can hide an earlier
uncorrectable error. The ioctl reconstructs the final status from
per-request counters, which need not describe every ECC error returned
by the backing device.

Remember the worst ECC status across backend calls, including errors
reported only through their return value. Keep the actual counters and
let a later I/O or user-copy failure take precedence.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index 5ff2702d3ac1..c453b199e2c6 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -792,7 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	uint8_t *datbuf = NULL, *oobbuf = NULL;
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
-	int ret = 0;
+	int ret = 0, ecc_ret = 0;
 	u64 from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
@@ -864,6 +864,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 
 		ret = mtd_read_oob(mtd, from, &ops);
 
+		if (mtd_is_eccerr(ret) || stats.uncorrectable_errors)
+			ecc_ret = -EBADMSG;
+		else if (!ecc_ret && (mtd_is_bitflip(ret) || stats.corrected_bitflips))
+			ecc_ret = -EUCLEAN;
+
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
 		req.ecc_stats.corrected_bitflips += stats.corrected_bitflips;
@@ -908,12 +913,8 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	 * adjust the final return code to ensure it accounts for all detected
 	 * ECC errors.
 	 */
-	if (!ret || mtd_is_bitflip(ret)) {
-		if (req.ecc_stats.uncorrectable_errors > 0)
-			ret = -EBADMSG;
-		else if (req.ecc_stats.corrected_bitflips > 0)
-			ret = -EUCLEAN;
-	}
+	if (!ret || mtd_is_bitflip(ret))
+		ret = ecc_ret;
 
 out:
 	req.len = orig_len - req.len;

-- 
2.53.0

