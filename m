Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644915;
	b=5uCMBvNCbQ/hFW8jiSUaaJLQpqsZ2e7c2fweaGZq3pPZyz5TX+EiRRa+9VW7nDTBGbK1
	 YAUJQdqYLPkgBGNFWXQI4GQI0Na87w4t+5NIVpD/7DdcUTCH+gUtOOxQgYsxRikg/tgHi
	 4ZL7QKEMi5LFX6GcVjXMJDqZBRwGygzFBzJDRSmISghA8u2m3euBLjzPW7GaA+CAPNvR2
	 0uB+LLiZkfLN9ueAXMlzvlg1/3dPX5GUnCKuSYnMn5z48UfoHm9yxy61w3QgbqEHXyG1A
	 m5FX+YKqSLxnz6ZgsGMU98V0/V7oGiBkBnvXUrZZ7kaIMUZwRmU32AxfD7bvsZDS1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
	b=R07oGBDZoP0PzGYIlrZ/a4w+hWncsvP2ykcWCoBgIarARdAFK+lDFYvGke2dZN1znUxs
	 sb+jQUC28oVPpelRGWTVqQyvmZt+Kh5D3pV3W9ERj3HbKnDEFbO+wax5QxeAy0jbPI5lq
	 wlpEFjq2999mMvCOx3xPC6FIf7riJlwmu03JgyWt/zfKAvuaZvlUBvPomdWLgb8eEad74
	 A/NqSWNbgwPgrhTvN5mfvh57pGavHObFrX3Un79OUiDyCoPpaBuKDCJtG+hMtDbvtfj6c
	 R/dTGhXFc2ifSBLXczVOJ05BxnuwivrQtnduxMledCbxVlSQTFY7Zf4HgFCAkBQG69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/t3dMr5";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF73606A690
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF73606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/t3dMr5
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3591826b3a.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644915; x=1799249715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=g/t3dMr5wAb58wbsJznLAN1IYqKCgeL7ZP+D2+61lrHDAkpS3fu8uSK7k7+VtKouDI
         Jal1SjhDe7e1Lm/FLu4kNEE2kYm8TgOnV2Yf0Nk8F/oKBExR5nPaxPwcIvSTqHcxC65P
         8fYtvqpID2SiRegjrl9X5KU9VVDqhLhsqWo9zJ3ocnt+PNo5migJLZZXJLV+ZCtrwnwM
         sNQ/HJw4jlLymJnj/qr8Q66e16PJb9TWgYI4hwE4KuXvk7TbtJCv84Tr64I3w65QjVPN
         miZ1dRVd+8GtYqSk+j+wCPoV3zhbN4pgPK9HdWr0ri9vAAqqwjPvcvkKiIKYr1FyjjIY
         i4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644915; x=1799249715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=VNitI+xBmx5WcJdUFQWH3AFaNRfX2tFAZkYcAgtuahTh7rDH583l2Fg75vnmi0D4pf
         nSdVf9CywaK56a5BNywVUjNEqAZ7k766UjxbQAp6MKw5y5aLlxkZTS0S1X0O1xoMLyT9
         Q5iv0IiVMpifhhpEq13l5EW/UQLCfOsKDp7/BsnwrjLHL0ZAQb3IhILDmzBOP5iVBtpE
         uRSwcyiEjQPEz+bcQMYo5ES/y37kYSiBesg1jz8NEnQGHv6Xlh+xEpxm0qpa3GFxcGHx
         6n/dONJjmAcH5/IFY0HYem1409YzpdO415XqdgUNhG80vrs9acH5wZ+0oVpmi7cl4E2t
         eXJg==
X-Forwarded-Encrypted: i=1; AL+hErGaE00mzt8oSsjiuOUtiNcLLZcNCdFPhfW4ylppslktY46Fn+KAPLWC+ppxXM82+w0O7LlGdDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWzI4Mr9/7bVBQ0puAFaD97mSvCvWwF70ATWb5Z4SMqJiqyHGY
	WB2vgwDw6IhXb+nkerr0eYVyzAXkZitYD4h7/aaKdv0MhEYSjjbiyYlJ
X-Gm-Gg: AZFdTZdrtBHU3ZIdwBWocNBDEIGjCT7UxIhgcY2seQAIElbzU6mO1VgEdQWFVimtErg
	Ni/hT3pB4U2/mLrGZx1EVGWiQzpJMyzp9tO85AGti66ULjpQTvAmu9ahUOGV4a5HAzJC94hCY0B
	0ly38R/cBsQgoZrSdZck68dq4pwndIZk7ocJMTYhlYmPL6uz62hD4jWd2hORf8m127HM5zBOKME
	QOV274SiAJMaKsOuQNgTAZsMfiB1GuiVQ7o2TY7nAQEGxvKf6HJ6KBz6kxoYQLQZBjTXEqdTglk
	GwiFqMFSOOtHXNSaEyezuoMC1Uu1KU/nIVT/LgbQjDxf4IWwKrzJr5ASAa5gcTPVouJGGqo8TYu
	DcZJbEaLbX1glSRsR2gVVt5I51wCWlNIDM0MS4h3eVrqiwWYQThXAQOcsSyGyAOqGogNwfpi6Wx
	UPhD651d/d8jy4FJORi1An5b+OkjrVyNrhOxTBfwlsWTxjLGqrdBBtCbbqJ/yEpT2oump6Ix9Hm
	o/E9p9TpmxqezDUlOeWTTr6Iba12/J0iL0Vry8B0aN1V4tCfB/p5aiaTM79eoEoFMxlC8k0jPyR
	PW27fvct9DaRu6cZL4RmyIDRY0qd4in/iNA=
X-Received: by 2002:a17:902:d2c2:b0:2ef:e285:7086 with SMTP id d9443c01a7336-2f77237bf35mr193526395ad.13.1798644914493;
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm210349235ad.12.2026.12.30.07.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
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
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Wed, 30 Dec 2026 23:35:07 +0800
Message-ID: <20261230153507.1757728-1-0xbeac@gmail.com>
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

aspeed_hace_probe() registers aspeed_hace_irq() via devm_request_irq()
before enabling the clock, initializing the hash and crypto tasklets,
and allocating the four DMA buffers. In aspeed_hace_remove(),
crypto_engine_exit(), tasklet_kill(), and clk_disable_unprepare() run
without freeing hace_dev->irq.

As a result, aspeed_hace_irq() remains active across tasklet_kill(),
clock disable, and devres DMA teardown. An interrupt arriving during
removal or probe error can touch unclocked registers and re-schedule
either done_task after tasklet_kill(), causing a use-after-free once
devres frees the DMA buffers and hace_dev.

Move devm_request_irq() to right before aspeed_hace_register(), kill
both tasklets on late DMA allocation or IRQ request failure, and call
devm_free_irq() and tasklet_kill() before crypto_engine_exit() in
aspeed_hace_remove().

Fixes: 108713a713c7 ("crypto: aspeed - Add HACE hash driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_HACE_HASH=y,
  CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y, make W=1, 0 warnings).
  Reproduced pre-fix KASAN slab-use-after-free in
  aspeed_hace_hash_done_task and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/crypto/aspeed/aspeed-hace.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/aspeed-hace.c
index 4c44304..dd5776e 100644
--- a/drivers/crypto/aspeed/aspeed-hace.c
+++ b/drivers/crypto/aspeed/aspeed-hace.c
@@ -128,11 +128,6 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (hace_dev->irq < 0)
 		return hace_dev->irq;
 
-	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
-			      dev_name(&pdev->dev), hace_dev);
-	if (rc)
-		return rc;
-
 	/* Get clk and enable it */
 	hace_dev->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(hace_dev->clk)) {
@@ -185,7 +180,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!hash_engine->ahash_src_addr) {
 		dev_err(&pdev->dev, "Failed to allocate dma buffer\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine context used */
@@ -197,7 +192,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_ctx) {
 		dev_err(&pdev->dev, "Failed to allocate cipher ctx dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine input used */
@@ -209,7 +204,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_addr) {
 		dev_err(&pdev->dev, "Failed to allocate cipher addr dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine output used */
@@ -222,16 +217,24 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 		if (!crypto_engine->dst_sg_addr) {
 			dev_err(&pdev->dev, "Failed to allocate dst_sg dma\n");
 			rc = -ENOMEM;
-			goto err_engine_crypto_start;
+			goto err_tasklet_kill;
 		}
 	}
 
+	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
+			      dev_name(&pdev->dev), hace_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_hace_register(hace_dev);
 
 	dev_info(&pdev->dev, "Aspeed Crypto Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&crypto_engine->done_task);
+	tasklet_kill(&hash_engine->done_task);
 err_engine_crypto_start:
 	crypto_engine_exit(hace_dev->crypt_engine_crypto);
 err_engine_hash_start:
@@ -249,13 +252,14 @@ static void aspeed_hace_remove(struct platform_device *pdev)
 	struct aspeed_engine_hash *hash_engine = &hace_dev->hash_engine;
 
 	aspeed_hace_unregister(hace_dev);
-
-	crypto_engine_exit(hace_dev->crypt_engine_hash);
-	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+	devm_free_irq(&pdev->dev, hace_dev->irq, hace_dev);
 
 	tasklet_kill(&hash_engine->done_task);
 	tasklet_kill(&crypto_engine->done_task);
 
+	crypto_engine_exit(hace_dev->crypt_engine_hash);
+	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+
 	clk_disable_unprepare(hace_dev->clk);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

