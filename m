Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696386;
	b=OLFc8jt5eH2nqqJkry3yEvDEV4ODhCaHxpr3jOheIjARSyOb0ZJOAfqKnRtP8XcPaBLi
	 8t+PA77MI3LZ718IMPgYjI70XJrVW4SvAPict/ACLKFw6mvPqUmezQHPBKjHPsE7euJHk
	 eDCkGV9FzICFucrItfg7exrR06hCtNJPaErhL9F51kBSCwWaNWmbVMl3BsLzTSIuk4hGr
	 n1UEUtjiTYGQpextgeuRfPTAM95jfsEr4Cs8UKjRX8WHqdAQupl6uuhM4SB7aM0WL/DLc
	 jCPNHtP6/1MgDy28dSFnrlzpljfeSL08f/f0/JOz+d4qFJnrK0ANfd+uxHqCG8nIbgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=;
	b=LfH51MfPmqaVAcu+sve0yM3hnIJLyMZ1C6maH30MWFFEg2dQI0U8U1fzYnxylAINMU+6
	 Imjvsc5VsOl240BgCEl5e5Z/G19huLkU9GV+I5OgPhDwK6DHBpSnLzim/o4tnthAwPv0C
	 y/xe+qGsCh/Qc4jkHi3qDU6m5xskSNRngXEYJXRkyhTSXAHj7rprha9M0rKjGvgxDmINP
	 LVBh0P8jGLL4kRe/gE1Fh57iPdy1t6EQONVdaFcuacgXdyG3cpLB5UBTBDqbfgfv6ICAn
	 tCIBMaQW473S64Q9sBtsBpHt0Gj2YiC77ro4Yg4BYLWn2IwDUL5cLfvZ7cHEejNDfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO1Q9AxG;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FB6606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FB6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bO1Q9AxG
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so11354418c88.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696384; x=1799301184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=;
        b=bO1Q9AxGypb/9SlLOXskDLobZ9mk23Z78pQMP55VNgXfghKV0TD6xEutuGrJNDi1s+
         uAC/YvJYsvkhIwp+NmfsYfPKt7GcquWhrozlwiXle3maEYhXudmZtB6GZngXPV3zFrlL
         OPLUjMVl8B5h0zVHLpiF7D0QnVdD7EjNA2vXqcKxQ/1x1d5vgZMOnzgenIOnP3hITQy5
         EeIx7/aYHFS7gWtvOpkeYBjzxbZfV4Cjl7RcUA2RsazRoyFX2PwLHeXpcXZH9s6XTafr
         ucc/asutazPDP73qrzlZavkCLIODg9hAw8G6bp4ALROaWCYzac05v3aMw4k2U6nwnKa0
         zpbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696384; x=1799301184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykHVTyZNwCKCCxLAmh4nnTVA4ju0Y8g/AQp1seqySFM=;
        b=wxalrF5+ahP1CEL25nMIXnhrP2DkbH/UTR0Ti9oxIRXxxeBDwOHzLbUraPefnrTJ1i
         NHGpGRBG8Iu2GVREEc6Zb+eEAtlQ33BFcWoCruawNIGQqq6WeJrU5BhVuOD0KNfK7Gxy
         jO1iW1xM0dxVweWaIa2vw8tgG9Mv6D1rRyilnnLUfTJVuv10mSLXLVKAAUN4YPMELwl+
         XCnimEi/7qRIQyx+Dmtf3K5hmXDlaIq74Le0jInvDlnc12YQNCjOUsLhPJi5EuFzRHgs
         UMLR9upZO4UhzFStAe5Lqso/htBmby+hNI3BI6S6lI6t+pj8J6JxxGiPQV44lhr7740R
         FY5A==
X-Forwarded-Encrypted: i=1; AL+hErFKjxBiUYWtf51e2kbi+yzmiKRTVkvGs/+uVG2QBKfftNkmN37Fv62tYB4173PyvZ8UPQ/zUi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHRVGNeoLLx0nbMVElIAS7YmBYrk/z9iuTSld5rL+xsjGZfprF
	mpKnYWksARoVXibVUfdGSPUbycnd8xuAlarG0hjlsEW8dotc/507yv89
X-Gm-Gg: AZFdTZfo43fP4468EWoz5eaXN5FZbhYxf5WmMpAw1vH1TwoaeoHnnZ3L2Jps1bX3k2h
	ZFMgpO1PSOzZT9t7XZjilluwYDkO+tLadmW5EpIeGLZS2htWrnnSKJFeUEp9+0dx3/+i5QRpYnu
	w8XDXn0+waLsxC9vNVcKoLn5YK7uIHNevJFDnRTbCXoMIUplcO5rEV9RNjX6ArNgjq/9JQgg6c2
	uA+bIsELRdzTn+nWqxGCbOr8ljEXFvwl6B9d+o4TeCa+NqgYiAfK9k0nquFF/l0gpg5M8RrkVg0
	O1eLGGcVl19uM/YZdMmLQJcBVBAj9SrzEHvlsbEqvgCJJpYP9AMN721iEH7fZAJQ70CyuMW18kh
	7gogbkHAWa6ZOqx+RVATCc+aNtv+sIBdfJCqU5ft+zxipoEp9KIMLAmZHY7bhHAOgRvL8VOSnyu
	WzcITO1WUGRzXVc3lfvCMENHfupIipV78TDrEw/EJkjZuJWDYSOVk18iHUK9UFQ0e11CBl2fJbY
	z80UACSMt/1tihTstENFu0ZR9zgHl+RYEqHUFkm7zCyUssACClbTQBymlCqCB/6ZSJTskj8je8Y
	nMOMSJz0zxMQyRtHFVzrNjX+9he0y5GWXGU=
X-Received: by 2002:a05:701a:8152:10b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1c9b373473emr31603278c88.3.1798696384302;
        Wed, 30 Dec 2026 21:53:04 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm115774891c88.8.2026.12.30.21.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:03 -0800 (PST)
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
Subject: [PATCH v2] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Thu, 31 Dec 2026 13:52:56 +0800
Message-ID: <20261231055256.2177400-1-0xbeac@gmail.com>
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

Switch to request_irq() and free_irq(), moving request_irq() to right
before aspeed_hace_register() and killing both tasklets on late DMA
allocation or IRQ request failure. In aspeed_hace_remove(), keep
crypto_engine_exit() for both engines first so in-flight and queued
requests drain while the IRQ and tasklets are still active, then call
free_irq() before tasklet_kill() and clk_disable_unprepare().

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 108713a713c7 ("crypto: aspeed - Add HACE hash driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Keep crypto_engine_exit() for both crypt_engine_hash and
  crypt_engine_crypto before freeing the IRQ and calling tasklet_kill()
  so in-flight requests can complete instead of stalling
  crypto_engine_stop() for 10s per engine and leaking kworker threads
  and streaming DMA mappings.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since aspeed_hace_remove() always frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230153507.1757728-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_HACE_HASH=y,
  CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y, make W=1, 0 warnings).
  Reproduced pre-fix KASAN slab-use-after-free in
  aspeed_hace_hash_done_task and verified 10/10 clean iterations with
  v2 in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/crypto/aspeed/aspeed-hace.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/aspeed-hace.c
index 4c44304..c729aa2 100644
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
 
+	rc = request_irq(hace_dev->irq, aspeed_hace_irq, 0,
+			 dev_name(&pdev->dev), hace_dev);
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
@@ -253,6 +256,8 @@ static void aspeed_hace_remove(struct platform_device *pdev)
 	crypto_engine_exit(hace_dev->crypt_engine_hash);
 	crypto_engine_exit(hace_dev->crypt_engine_crypto);
 
+	free_irq(hace_dev->irq, hace_dev);
+
 	tasklet_kill(&hash_engine->done_task);
 	tasklet_kill(&crypto_engine->done_task);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

