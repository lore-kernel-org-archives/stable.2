Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644905;
	b=nE6iub77zjy7qRTQOrWqeLM7fTvGcRUYdXXBwx4gIQx1r7dkMekD+eimMmNwFEY5D/Pf
	 Gnk7j1JhLoiEn75RSeVT0yDRJTD/aZe7mkYWmwrT8xlJGBsvqO21Etf/oX2i/UbXuO2qM
	 eDA9HTtbQzdDQDAxGAKq74Hu9xuJrMXAkQepU3Ni/oRFaEOPLwip0wCBu5T6uovYYBKyG
	 zCPP3dVX6el2T12x5vP1F/OBXPi/9qs0PFZ3YmldUXGbEYrXHVfftHH+CoSkytwiYotaY
	 I1MQirAf+39+Jy+SmHUyzj/NwqhcErC8DoJ5nGaziQ34NfZ3UYhnmRyrc1mGU1PQ+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
	b=Q5FwcOZCnbPOvRgJDBaDBIaJjKgtOqA3HA+eQq5AZNVBoP/4UhAyYxHtd+L1ZTZLheZh
	 HUopgtFlCUMTNJ6oyWWPiCQVTL52FEPJgUcGVqAOXBSAqFtx7Q0ELLnoHl1mshAMEdPih
	 xNbsipuixvC04DNIQpNG7bSi2eD0l20QMqYVQw6/UOd0yZgURlSkorEqrIDAdnHHqoLz+
	 6rsoqMu7BHtw1jZSAMdmzApi3eYiBuLuf68P87g1PoRmXY9wHM/gOlYq3DnMs+LfU6ZaK
	 Fgx1vtGSGyajaZcRGfIh15vYZo/+cvO2YWj4UceqzNUxAuOprx0YI6ET/ST0L3CxCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxcInnaH;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97634606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97634606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jxcInnaH
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso4635757a91.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644905; x=1799249705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=jxcInnaHto9sjMoDq8Hvkso4uz1qR7uPEUq33wjqtr8Tmj+higAPCTZv7aVeCHf/6S
         3xHo8LPLDIC0tRfULayrZzgH7+7VBBHuOzChjXtAhm7X3n2R9Uxi9gn9Taifadkuv8i5
         Vr+4gFE6gVpRAXLHsRLPMj+sC6eFObhu5IUJbWOsRsr8V7LrBUVxbUfsAu9rPcsbn098
         W2kz51IzdDaYm42yta6QbuE4z1y/z8jCleLje9h5bBmM0zp1uSVXQzr7sHTL9jUIV+bu
         LmPwCPQmBiRTpUevlpow2LcVX1X5obkaf/P2VfFzgVF+DyMXoP9Zvd7GHrRl7TtJrrq0
         eohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644905; x=1799249705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3O/huBpQxAoY7EI2sB1sdBZ9DVe5Gk/1WFoj276ZxSo=;
        b=aKHt352sfmpijCW0Ya6R8gTAUCNMi/AnNh1gXcYdXwszmDBD5DAJczRkg3hrGe2tkB
         ii5i+VOZvSxJI1xGLQgmJh8EKIL6OynCtrc7hZrxkTaAsXN7D1rXLQuh//m41lALiwSO
         /ljp/PPGtEKuRRgWtT5tkrKrhuUOmQZX0WohQj3WUIN6qvsB1CVI/T8/5MgJH3EDws0G
         1W1p7yqHHulCalIQyTdJUty3YPeI59iLIdOt56RZOegmFJxDelMgbW+MhlyMlNqojXDs
         KAiM0iaONEmacDIQiOXf6ox4jFkkg+4pQFzTkdJ7ln5xBnpSyWet3QniOue67yp7uNmw
         ZIzw==
X-Forwarded-Encrypted: i=1; AL+hErHnP4ZwOMxxrEBlh7kYLM0K6ftxLNeAm2N89ECIphxQuIGgnsgEdT+YEAtHvRRip8sZVgN7yzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMzR12jK5AMyE7UfMC2HK8P0zwsNY51v7nu67ckrR/j8i6CRn5
	GQU7YfQmNmxdVx7wZUhbZ2jFU5GCyVxFrkMk0fOU5f0Jy7fBGDlSnL71
X-Gm-Gg: AZFdTZeyuy3nkVv05RwOF6WMmiejhct0n/SGEiL658RTdSOUxzu/E02L4bZFP86kvAR
	UAaYMcTMXbyS5a1QdpT0Z12/IMrZPb8uUgCz1NV7/N2Y/kurMBBkMQgE0n1A/bEdQQj8aU+23op
	SMZCPE0hn80hbrS5Lg1yDT/cM+iqhCdcwS9ufPMDYqaLqkyCiV2B7aXK+kNNCWkbmR2hivJjmyM
	+2qlp8bht5GSb5lroMYmIZlMxPGGHI1xvt7LOUHVDBSiDcqklaL3GxskYNivDnBu+l87aVP5ZB5
	2ClTYSJ2DaHFwkZmbyQHynfQBB+7P/mgzoc+KhTVJUYK+tsOVU4KmCztZ581t/mp664zjNgzd4A
	CIGaalRnMN2DXIQnIANX3cNNHCk3MgvezC0MvPk/91LYaNrx5hK8r1kvPtVM7tM5VPCr/xB4swJ
	X05XOLOnXjzeuccsX21Pscte49dPyEUq/GnanQhmTZcvRsI7LzelOo9r41gAATlaeLp2fVDDI9F
	Fl3qqP6U4Mj6B+FdQKpn2yy+PWG6ZLF6BmWa5KjRuLQizd0v+aSQR+rvM4MkDYnI7NkXR7Zemy+
	DWw/oRGRu5OxehUW6Q4Wrsz4aZsXqok0LI4=
X-Received: by 2002:a17:90a:e70e:b0:3bb:c3a0:bdf9 with SMTP id 98e67ed59e1d1-3bbc3a0bf54mr21044945a91.18.1798644904865;
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm60719630a91.0.2026.12.30.07.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:04 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Wed, 30 Dec 2026 23:34:58 +0800
Message-ID: <20261230153458.1757591-1-0xbeac@gmail.com>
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

aspeed_acry_probe() registers aspeed_acry_irq() via devm_request_irq()
before enabling the clock, initializing done_task, and allocating the
DMA buffer. In aspeed_acry_remove(), crypto_engine_exit() and
tasklet_kill(&acry_dev->done_task) run without freeing acry_dev->irq.

As a result, aspeed_acry_irq() remains active across tasklet_kill(),
dmam_alloc_coherent() teardown, and devm_clk_get_enabled() clock
disable during devres unwinding. An interrupt arriving during removal
or probe error can access unclocked registers and re-schedule
acry_dev->done_task after tasklet_kill(), leading to a use-after-free
after devres releases acry_dev.

Move devm_request_irq() to right before aspeed_acry_register() (after
the clock, crypto engine, tasklet, and DMA buffer are initialized),
kill done_task on late probe failure, and call devm_free_irq() and
tasklet_kill() before crypto_engine_exit() in aspeed_acry_remove().

Fixes: 2f1cf4e50c95 ("crypto: aspeed - Add ACRY RSA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_ACRY=y,
  make W=1, 0 warnings). Reproduced pre-fix KASAN use-after-free in
  aspeed_acry_done_task and verified 10/10 clean iterations post-fix
  in QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/aspeed/aspeed-acry.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/aspeed-acry.c
index 7ef7013..9ab0892 100644
--- a/drivers/crypto/aspeed/aspeed-acry.c
+++ b/drivers/crypto/aspeed/aspeed-acry.c
@@ -729,11 +729,6 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 	if (acry_dev->irq < 0)
 		return acry_dev->irq;
 
-	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
-			      dev_name(dev), acry_dev);
-	if (rc)
-		return rc;
-
 	acry_dev->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(acry_dev->clk)) {
 		dev_err(dev, "Failed to get acry clk\n");
@@ -772,15 +767,22 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 						 GFP_KERNEL);
 	if (!acry_dev->buf_addr) {
 		rc = -ENOMEM;
-		goto err_engine_rsa_start;
+		goto err_tasklet_kill;
 	}
 
+	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
+			      dev_name(dev), acry_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_acry_register(acry_dev);
 
 	dev_info(dev, "Aspeed ACRY Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&acry_dev->done_task);
 err_engine_rsa_start:
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 clk_exit:
@@ -793,8 +795,9 @@ static void aspeed_acry_remove(struct platform_device *pdev)
 	struct aspeed_acry_dev *acry_dev = platform_get_drvdata(pdev);
 
 	aspeed_acry_unregister(acry_dev);
-	crypto_engine_exit(acry_dev->crypt_engine_rsa);
+	devm_free_irq(&pdev->dev, acry_dev->irq, acry_dev);
 	tasklet_kill(&acry_dev->done_task);
+	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 }
 
 MODULE_DEVICE_TABLE(of, aspeed_acry_of_matches);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

