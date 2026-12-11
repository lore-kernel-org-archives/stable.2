Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009818;
	b=GYGAxcYKVNwl9OBHcRsFeD65EFV8U8LgJfl0VWblf/z9dF/fE2ZAsnE9XLKxGmIal6zh
	 EYGCVyWW36Z7qMXu7mKAMmhmYK9LO0f0bs+taNzVcsolqratXDoW9Vdeeng/ZOUFJht9U
	 BvvKAlS8EHW27bu17iY97D+P1XU569GZEohwlSviMz1ZR4nF0Cz6x5BZ5hMGJ+37BNQiB
	 OiEgCHmAogDIvACdg0Dkkr0SKPQtx19wwXOGxYpBlyLEfeaTOb+0TUm5qVCIsLcEGo+sb
	 IwH6KT8voblG6GQqn0cZXOVicPgPAMj55hkD85L4MNC2fjyeB7XNu1zVHIvUzFLD2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=;
	b=Gx8m4ZejeQQpjRh6ilvYHuoJ7abpaWTPcsP3hlKGNcc0LmzY5c0rPf90kyzVPtvJ1BLc
	 gIbMMQzlUc/85IEY0te0bmWpIz5gyyu48U7EUvRl8ogfVQxAtuM8dMT81LiNpfBfpfLNC
	 OhzjXj8qCz6VvKWcvz1xW9K7Fzdfhfk/N4qqChnRYIqaQES8pyxMrAtQaCx4fXsbFjEsg
	 03yJVuK5W227mCfOsBlATY3PFlUF9CzeHwd8vNfQK7up3xeTGrXKMt/8wH1IRwBhZmtva
	 YZQsEkR0ll4U5j7ELVaxzZRSSpANFRqksbPZ4y26CkmZpXnlqiPYHbmvkex563V13wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlqKDgdD;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0A7606A335
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlqKDgdD
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1223441a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009817; x=1797614617; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=;
        b=MlqKDgdDwIO8hy5n0KgJPXBkK2Uqm6Cf1IbqV5amMf48GHWZjzN9z39epZTA/ldQtd
         M8il/uwtc4WeR14ZgcI9nVSyJN8Fwqk+6WCY5Ec1at1psi3zHYvSi51xaI0wPUHN8yi/
         lXN//PLTY3Q88geyXUl5WP8NuEwwlig2cLgW0AOjHNpirm+Sa7oTUMr4kXbO0+IzjAFW
         iJWwHvPT2WglcnHvVKpIH2Ymnh+gUeslLAm8IQXbi2seVVPqngDO3JRw+WehoKSjoXQo
         qOSMl0F3E94wNb8lS2SRo3oB3YipgBriMvibHP+QFoGYKwcXGBKiN2cWdnqs0hAWLyWA
         zalw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009817; x=1797614617;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=;
        b=AbGY44HeVAdTMjgwJm1+DxeuJTDwBTmat5/KqIWKdF8He01gjZ2+gyXcVoTvRp5HqH
         //ekb1qzCxwNRxesvG7y72UA4PbmSbVwCDgiBgFUshI7N3twvB9NJ+/nuhxfSGo1mh73
         WjnP2fV2+Hi2RkLNhkoVekJQ0mT7ZbaHkdpvDqLnGCOAi4n0vVf4yG5wJIVh/C/q7rOp
         mTVAveNuQKQGpzVspQ2UnkYo4qDq8X5bC5iBi+1KReN0ra0kBUyqOUrfNJW50AGE0dpK
         fBYdGLstcy1bZhRQCdz0lxvuu7zUI8za9W8M1vJYFjqkQ43j5z9oFR9KG7ZpdQYUwqei
         yOkg==
X-Forwarded-Encrypted: i=1; AL+hErFvPLic6jEBKdi/v6PCDXLp5qAGXFC1UPN0vZdb0znAG5i92jXAe66pv+CjdjIPdCDe4EaerVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dFDNWkgSPb55BDxULRNf2FmMuon7U02YB2OCl8/+0M+91PihU
	WoJwDC6JuzAvq3me4skbShAXh79PRj4jwzOG0n/nLPtY1pynEHBsE3f7+78QcKt95Fmnd4pAEAI
	/ZKwRYx35fqZX2eBd4/Qbkg==
X-Received: from pglk23-n2.prod.google.com ([2002:a05:6a02:6b97:20b0:ce1:5160:b226])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3b8d:b0:3e9:2bce:4e93 with SMTP id adf61e73a8af0-41f32893471mr3561746637.38.1797009816842;
 Fri, 11 Dec 2026 09:23:36 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:31 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-2-ericchancf@google.com>
Subject: [PATCH v3 1/3] coresight: tmc: Add missing dev_pm_ops to AMBA driver
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When atclk support was added to the TMC driver, atclk was enabled in
__tmc_probe() and managed in tmc_runtime_suspend()/tmc_runtime_resume().
While tmc_platform_driver hooks up tmc_dev_pm_ops, the AMBA tmc_driver
does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when TMC devices are probed via the AMBA bus.

Move tmc_driver below tmc_platform_driver and set .pm = &tmc_dev_pm_ops.

Fixes: 8a79026926b3 ("coresight: tmc: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..0279881d32e5 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -953,17 +953,6 @@ static const struct amba_id tmc_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, tmc_ids);
 
-static struct amba_driver tmc_driver = {
-	.drv = {
-		.name   = "coresight-tmc",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= tmc_probe,
-	.shutdown	= tmc_shutdown,
-	.remove		= tmc_remove,
-	.id_table	= tmc_ids,
-};
-
 static int tmc_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -1044,6 +1033,18 @@ static struct platform_driver tmc_platform_driver = {
 	},
 };
 
+static struct amba_driver tmc_driver = {
+	.drv = {
+		.name   = "coresight-tmc",
+		.pm	= &tmc_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= tmc_probe,
+	.shutdown	= tmc_shutdown,
+	.remove		= tmc_remove,
+	.id_table	= tmc_ids,
+};
+
 static int __init tmc_init(void)
 {
 	return coresight_init_driver("tmc", &tmc_driver, &tmc_platform_driver);
-- 
2.56.1.987.g2ec0ab4260-goog

