Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653146;
	b=ou7XMbbjAEaDkWdE4bbmUCj/Kub9XxoCYb/rFZxAucn/OHXzXqfmTmzP17HJ6SfLlClx
	 iBcWfTHYG+p9lKeypVZLETZNWx9CRr6fa2wCZ0AGRzKP0o3YVPxWn/qtFN7VD8FeCPoJW
	 6jNP1oe1T2ZIFcWkSiSAlkv/PmJI4ILGDsg8NmXmwUXX9k0n4AjdKR8wN00btKrKOH0au
	 QDtMqj7mhIluRyaoMXMSDMLvxEjlja+JmzgC3Am54vTev3V82uXyrLqEqdlWc8oC/lJ7U
	 MA7JVwuqSjcgBzLP0cbwIieu2Tg7EOLi8Bti0FPTPPo+9dI1MnUFm2vNHTqfQTqV45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6aCBV/ubb2Vf5UK9tHKUAvMBbNpluEcn9bCCo6vZDCE=;
	b=sZs5xp7n83RujHVTIqIBZVafzRAd/CkBN8G3LM6ukJ87hR3JFOmM/WO+R+HkosCVFfgu
	 JAsKIPPrWrB3nP7VdeBo9TOf8GzpGceQPxlD1jQno9rlEdVVFGPSt1DmUy9yDB9/BCpL1
	 wTppkyLht2DasgFjiH5EehnASIGXAHZDrhXfbB8ijbqFxR7ZOsrgJ7WvW82dR9q3FKTsC
	 w5lJDa9juseX1R09VW64JXACtphRXKuh8anhoU+mSn1L95GEVcinSrkwhidypVMIMXijM
	 H245+pNXKnHV6XRYKqOQovoUsaeNy7zq+Xtu8Cu/ifT6OoVtNruviKYoMJRo3xHEzHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRH1F24+;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C17606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRH1F24+
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so5125310b3a.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653145; x=1799257945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aCBV/ubb2Vf5UK9tHKUAvMBbNpluEcn9bCCo6vZDCE=;
        b=LRH1F24+v2CTSS3tqeG+W25M5HtlNEuGdgJKTtR69bM/Q+gTGEIICge83s7cGscUMp
         v6HGOYhEdtkj136y+/3W7IGXEPANXuXNDblJngTGPy8jFm7/A9dsCC1N771S6WI06FeV
         S/CYqhtU6I22jZy++gopIEnH8BKOfvuYB9Y6QbD40oM8vlwsJIqwlvDCQz1JwDGmoygn
         JIJtppQ/sm/YvZdlFiMlondRJcfQO67sfSIZrJK/cNfwC0AgG87/WnqEeViK6YtFOz07
         tOfZp4oG4tzCG1Kx+PPwT7+NbnINEEfMsaSrCJev3bEY2ewOBLrwenpjWo2uz8a15GRG
         2sbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653145; x=1799257945;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aCBV/ubb2Vf5UK9tHKUAvMBbNpluEcn9bCCo6vZDCE=;
        b=rwvzvh/ZPTu8jnJjouTiVtLfJRHn3QUtKfJvudLVRWH1tn3IDozOfHaCloI/9JeUSw
         gR2+I2DqwwyzJR0xukn6qaLJzefSHdHUBzKsdAv0LAomeDvsES4f9FVRjg60ALvK+hcT
         GWYy5qpyaqP5VxLaVz45imekAPCWAywUnouoOtQkKn7T6fIo6Zwox3POlX25FSG2dL6e
         0NfqC+KX0hDI630BGx6ZbkbIO9sfy4sZlO0phdhWgMRmSUcrp4c1uubNRHCGWczsmp+Z
         eDS56ZN3/HQrq7QdSvlkydfosD09eES5vX+SaQy7WZa8YBNS62unNbLrEZ/olodm/8B8
         xxzw==
X-Forwarded-Encrypted: i=1; AL+hErHp/UausFdGp6MyqimuBFEgGRV5dOnCZQX6uXkDAHGY1bxrh+LPkLvDY7o9IqKOrSnXqxhsggQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi3M/UfG9Hq7YYB6VwUK55xh/hzrz8kdy4I+lVg/kB0fTaQhld
	t4vrGi3/0hewQS2seFs/FVB+zWDtnIMpWDmUMKgph+z0aM6tbBzEkExHP/2WDUrbRq0=
X-Gm-Gg: AZFdTZfId+Rhg6p+ThaO4s62kTbgUNRuROJ/T6WFUXLGrqM7zmPHjxuT01KiidAB1JR
	sE/Tmh1CNxDtpGJfsO36BmLHreQyNLzT8a38uWPGxsmVaobkmYd+0FoGodK9UPWL91TW8IapPr7
	/BNWWFXwMv6KVMkvt8wfSVIo0HBU3ii7mXjZJ8LAMt5ep5/1TWcxYJnfnTbLqcTsOOKaF+Nr5w7
	8bupe3s8ej08jDQbuCjpualkwIv0I4E36S/z+YzHALGLsW46OgSABZ84j6YEgm3ypDrp54tv3My
	anPb60LACH/NWRgG+iyYmSEIonRGsKsJVqjcn/xF0k3w3V+H39sHp9DltvVxT+2rHlrVzv/Keki
	Vgwxb4bGZdP8d53A/c0NA4U0G9S5qRnrD/ZUhVvKxPX9cE3sh1xVGb/88FARvM228/J7lt1pI23
	Cq3xqJXhZ4xiDopOaYkj+S2TEmlvjSYXKZMjOBUNN0UAO7c/NU/QxmURvIXKXsX9A/2ByUI5BvG
	LL899oYROfQHuoFfvKyD65dhAwWYz3ed4YdkfKYlqqb9P6Iji6kVJGr+dAPWWYc1Rz0FHu0kHYl
	tnpB9X7+yk4VIkCzE6OUyPJ4JLhEVB6S2kQUfgll++C448XqfzV4c6Z6
X-Received: by 2002:a05:6a00:430b:b0:8e1:db8a:55d7 with SMTP id d2e1a72fcca58-8f274c0944bmr21822591b3a.8.1798653144772;
        Wed, 30 Dec 2026 09:52:24 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm24977874b3a.32.2026.12.30.09.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:24 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Ben Dooks <ben.dooks@codethink.co.uk>,
	linux-mmc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mmc: sh_mmcif: free IRQs and disable timeout_work before disabling clocks
Date: Thu, 31 Dec 2026 01:52:20 +0800
Message-ID: <20261230175220.1827450-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 6f4789e6a81f ("mmc: sh-mmcif: use devm_ for irq management")
removed the explicit free_irq() calls from sh_mmcif_remove(), leaving
the devm-managed threaded IRQ handlers (sh_mmcif_intr() and
sh_mmcif_irqt()) active until devres_release_all() runs after
sh_mmcif_remove() or a failed sh_mmcif_probe() returns.

Masking MMCIF_CE_INT_MASK does not wait for an already-woken
sh_mmcif_irqt() thread. That thread can call
schedule_delayed_work(&host->timeout_work, host->timeout) after the
transient cancel_delayed_work_sync(&host->timeout_work) returns, and can
still access registers after clk_disable_unprepare(). Because
devres_release_all() frees host without cancelling the newly queued
work, sh_mmcif_timeout_work() can run on freed memory.

Initialize host->timeout_work before any jump to err_clk, record the
requested IRQ numbers in struct sh_mmcif_host, and free them with
devm_free_irq() followed by disable_delayed_work_sync(&host->timeout_work)
before disabling clocks in both sh_mmcif_remove() and sh_mmcif_probe()'s
err_clk path.

Fixes: 6f4789e6a81f ("mmc: sh-mmcif: use devm_ for irq management")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_MMC_SH_MMCIF=y/m, make W=1, 0 warnings). Reproduced pre-fix
  KASAN slab-use-after-free on timer/work expiry (__run_timers /
  delayed_work_timer_fn / assign_work) and verified 10/10 clean
  iterations post-fix in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/mmc/host/sh_mmcif.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
index a287256..4dffb05 100644
--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -236,6 +236,7 @@ struct sh_mmcif_host {
 	bool ccs_enable;		/* Command Completion Signal support */
 	bool clk_ctrl2_enable;
 	struct mutex thread_lock;
+	int irq[2];
 	u32 clkdiv_map;         /* see CE_CLK_CTRL::CLKDIV */
 
 	/* DMA support */
@@ -1452,6 +1453,9 @@ static int sh_mmcif_probe(struct platform_device *pdev)
 
 	spin_lock_init(&host->lock);
 	mutex_init(&host->thread_lock);
+	INIT_DELAYED_WORK(&host->timeout_work, sh_mmcif_timeout_work);
+	host->irq[0] = -EINVAL;
+	host->irq[1] = -EINVAL;
 
 	mmc->ops = &sh_mmcif_ops;
 	sh_mmcif_init_ocr(host);
@@ -1488,8 +1492,6 @@ static int sh_mmcif_probe(struct platform_device *pdev)
 	if (ret < 0)
 		goto err_clk;
 
-	INIT_DELAYED_WORK(&host->timeout_work, sh_mmcif_timeout_work);
-
 	sh_mmcif_sync_reset(host);
 	sh_mmcif_writel(host->addr, MMCIF_CE_INT_MASK, MASK_ALL);
 
@@ -1498,12 +1500,14 @@ static int sh_mmcif_probe(struct platform_device *pdev)
 					sh_mmcif_irqt, 0, name, host);
 	if (ret)
 		goto err_clk;
+	host->irq[0] = irq[0];
 	if (irq[1] >= 0) {
 		ret = devm_request_threaded_irq(dev, irq[1],
 						sh_mmcif_intr, sh_mmcif_irqt,
 						0, "sh_mmc:int", host);
 		if (ret)
 			goto err_clk;
+		host->irq[1] = irq[1];
 	}
 
 	ret = mmc_add_host(mmc);
@@ -1521,6 +1525,11 @@ static int sh_mmcif_probe(struct platform_device *pdev)
 	return ret;
 
 err_clk:
+	if (host->irq[1] >= 0)
+		devm_free_irq(dev, host->irq[1], host);
+	if (host->irq[0] >= 0)
+		devm_free_irq(dev, host->irq[0], host);
+	disable_delayed_work_sync(&host->timeout_work);
 	clk_disable_unprepare(host->clk);
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
@@ -1540,12 +1549,11 @@ static void sh_mmcif_remove(struct platform_device *pdev)
 	mmc_remove_host(host->mmc);
 	sh_mmcif_writel(host->addr, MMCIF_CE_INT_MASK, MASK_ALL);
 
-	/*
-	 * FIXME: cancel_delayed_work(_sync)() and free_irq() race with the
-	 * mmc_remove_host() call above. But swapping order doesn't help either
-	 * (a query on the linux-mmc mailing list didn't bring any replies).
-	 */
-	cancel_delayed_work_sync(&host->timeout_work);
+	if (host->irq[1] >= 0)
+		devm_free_irq(&pdev->dev, host->irq[1], host);
+	if (host->irq[0] >= 0)
+		devm_free_irq(&pdev->dev, host->irq[0], host);
+	disable_delayed_work_sync(&host->timeout_work);
 
 	clk_disable_unprepare(host->clk);
 	pm_runtime_put_sync(&pdev->dev);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

