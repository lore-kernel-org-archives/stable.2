Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644924;
	b=tkDcpDlkGIHwE/zcF+gtjhvRGcXUuECvqiJFlq/9WpKevzqWxsu9t5EmOKFit3Q1ljWI
	 D5BthCl+Rp0bofyoC3dvUBpW5JCciyll04jcn6fewsqKQax78IiJpcO6oBg4HyhL1QnNa
	 ywY+MyN64/pnp/zS0llxk1loA47ABFhzsYb4mX+2pt9+W1bLFGt2Kvv0viotGqkSiXCwm
	 K4ue8cBmPHOyukiF5j8LUWLldONGRzPYtx+tWuPM/5LE1jT9VSVSqGlxGHXbUvu58LxyR
	 MYlYtJZq5aIhr7nGo/8WZUk+nR468jbQ7kibFv9ZlnoXU82MsXTecrvTKbcVSnnMwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=;
	b=vF6AiN5uRGJPz/j1c2ljOu8hukiLz3JLLyvxHmXsEQGIMtms39H/fws1PGSVYIDhdvWB
	 OeaOtwm3sfp6MI2WKHbz/tkK8FLWlByHtro8uA00hMwrOI5Qszg3hIq2dIIaMc8dllNJH
	 eGm9yLXp2EUHBGpa4QG6UTkfp3xmxT3UknpD+X50LwUq6a8G4REnhkwFAXy+egyTudVJV
	 WtYwceQtYWgUUFj/yTePJsDOJEcCVvSBtmrTMJPPh7bGG4B9X3BLTvQqg4F0gQ99ZoB6i
	 9D3hToYnL9BRnvJAoUS/cEwGvYo5mFe+juPZPsaswWOmm18RR/h6oBHyzTofRC4o1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsepMXck;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAE8606A695
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAE8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsepMXck
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2839641b3a.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644924; x=1799249724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=;
        b=HsepMXckjdPm9AmSUAgz9hjXM61W6RUaVnE/zOjWOp+W18h6KulqHt3lvlE9O2oJH7
         4He2q1xYb+gr8T/X42YeMIcW0lYq+eX5RXlhtwpsnIffoqX/pE5rafsUstRV4fd/pNOr
         4kNk7/05le95/hhPtLClsWn0nb5x1dbpSZsj+cop9pB4Jo+kvdSIayeGTfV2FNi9orP7
         ETLYtXnVOJ/uh+ICsCq+VLu81h5ZexB4oRnLKrg5iCaTqXMj2aagYlzK2v7e3Bpi8JJT
         +B7FzlegjR2QcFfnU7dm6R/c14sYaoQsGmxTkxAsxmyPgHyqh+By5BxvZN651rXik0hZ
         DoWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644924; x=1799249724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7a2EqOiEuP4tE8U8aOjuA0f79ACEdJCxtQo4qtdMg5Y=;
        b=kscuac5pWovu6fB354qwRKPtsZOhzdXcB2+m2zE+BIuZ8kVjmqYO3dT1UQE4a04qoF
         Lz5XUt7ramkNGJMMhb6VHPXqpfs0I3xDjSpKItlLa44OhvdErF2RqNEd5sBCEgO6xVmL
         RedukWcJzUSHUodK16Rfedvyk8RXXNiPK6sVsRTkTfx1PsZv1dLla+V2vifBk5ZUc9ag
         hswE7g2NnyFxhct8gE3bt0DQQg/bSAEwocFyJmAmJOE13d/jzASztxK1RAnGMPjSgqGD
         IDIshpQ+aFvKV4Sdf6Sk47FzYed/GKNRVh5zHzVQ5RBNTzhPcV8nRm3ky1agaIkHo3n7
         Z8rQ==
X-Forwarded-Encrypted: i=1; AL+hErHmVFrAXkw47yeX+5msAuQ+ked4VRtVlVc8FWGwxdMhuxgl56Xl30xqhypFrFaD20FbNy8/rLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJcEY7y07ExEAU7MhW4OnigOnF9M7gsr3lWFZvtDZUes1K/grt
	Z3JHvBauwkDKZgdDa3t9LNKFn//INSia7uScOQKTb+ICGUMAQattt6x7
X-Gm-Gg: AZFdTZeiBsEQpJwAEKeQQGxDqV50JZeoHDBTUAo3H+QYoCWgoNHcIUlUzYwE6JsnOxO
	sHi6FCiQwxS95beeLPaZaHSP8g0lvYxmRgiwS+6pHYpR447ExWNnLHuKYZK+X/zUsrqSB3IC+3N
	QLQgIP0OFF+1lyQgTVD/FEsDc8/GH3AinFmwnDkt0JZ0g+Nn7Ad2IGKDJQ9J1IbPdn/o+f5+7zl
	3RLtkGcSXHdC460LtzgOVda4i24CmE/fWX3dTr0b+prQTPlWd6KLV68ht9rlC5qXCMj/0Vg4JAx
	04iETC8SXh4eArWNCRzE7/HJV8AsrywneAubtsdNLqcM62QrVnikKI4AR1Y3NLJwWXTB7FjjqXw
	xj2h5fLgtT0iyoIjLNqqsnIRhToZEUZbU5MJ1dCaqiZvmPzpIvw4fdlP0NZjQQe9c5oLcKAjKcz
	LqP+cGGiXFnQkFjmIlYizB3ygv5lFakslhpR1C7bEw+hMeqmnS38rZDx1Z6JkMo8UAWHvwWu+zf
	MSR2N2Ru+Jjlnn1Fvkhqm5tPD4SLYbTyabGZJi/o8Lpxt41+ChrsiLGvMiHWwgUQQqMZ/o4ABhj
	PGNkMDRmxlPJEmuZlxojz4vGfqufmDIkHuKI
X-Received: by 2002:a05:6a00:94d6:b0:8f2:3d86:69d2 with SMTP id d2e1a72fcca58-8f274deb944mr21997715b3a.29.1798644923696;
        Wed, 30 Dec 2026 07:35:23 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm24650470b3a.54.2026.12.30.07.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:23 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on remove and probe error
Date: Wed, 30 Dec 2026 23:35:17 +0800
Message-ID: <20261230153518.1757883-1-0xbeac@gmail.com>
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

atmel-aes, atmel-sha, and atmel-tdes all register an IRQF_SHARED
interrupt via devm_request_irq() before acquiring their clocks,
buffers, and DMA channels, and none of them frees the IRQ before
tasklet_kill(), DMA cleanup, and buffer cleanup on remove or probe
failure.

Because the interrupt line is shared, atmel_{aes,sha,tdes}_irq() can
fire after tasklet_kill() and after DMA channels, bounce buffers, or
clocks have been torn down, re-scheduling done_task and leading to a
use-after-free once devres releases the device structure.

Move devm_request_irq() after DMA/buffer initialization in all three
drivers, and call devm_free_irq() before DMA cleanup and tasklet_kill()
in both the remove callbacks and algorithm registration error paths.

Fixes: b0e8b3417a62 ("crypto: atmel - use devm_xxx() managed function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ATMEL_AES=y, CONFIG_CRYPTO_DEV_ATMEL_SHA=y,
  CONFIG_CRYPTO_DEV_ATMEL_TDES=y, make W=1, 0 warnings). Reproduced
  pre-fix KASAN slab-use-after-free in atmel_sha_done_task and verified
  10/10 clean iterations post-fix in QEMU with a DT-overlay harness;
  not tested on physical hardware.

 drivers/crypto/atmel-aes.c  | 13 ++++++++-----
 drivers/crypto/atmel-sha.c  | 13 ++++++++-----
 drivers/crypto/atmel-tdes.c | 13 ++++++++-----
 3 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
index a321dcf..9ade9f4 100644
--- a/drivers/crypto/atmel-aes.c
+++ b/drivers/crypto/atmel-aes.c
@@ -2363,11 +2363,6 @@ static int atmel_aes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, aes_dd->irq, atmel_aes_irq,
-			       IRQF_SHARED, "atmel-aes", aes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	aes_dd->iclk = devm_clk_get_prepared(&pdev->dev, "aes_clk");
 	if (IS_ERR(aes_dd->iclk)) {
@@ -2397,6 +2392,11 @@ static int atmel_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_buff_cleanup;
 
+	err = devm_request_irq(&pdev->dev, aes_dd->irq, atmel_aes_irq,
+			       IRQF_SHARED, "atmel-aes", aes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_aes.lock);
 	list_add_tail(&aes_dd->list, &atmel_aes.dev_list);
 	spin_unlock(&atmel_aes.lock);
@@ -2415,6 +2415,8 @@ err_algs:
 	spin_lock(&atmel_aes.lock);
 	list_del(&aes_dd->list);
 	spin_unlock(&atmel_aes.lock);
+	devm_free_irq(&pdev->dev, aes_dd->irq, aes_dd);
+err_irq:
 	atmel_aes_dma_cleanup(aes_dd);
 err_buff_cleanup:
 	atmel_aes_buff_cleanup(aes_dd);
@@ -2437,6 +2439,7 @@ static void atmel_aes_remove(struct platform_device *pdev)
 
 	atmel_aes_unregister_algs(aes_dd);
 
+	devm_free_irq(&pdev->dev, aes_dd->irq, aes_dd);
 	tasklet_kill(&aes_dd->done_task);
 	tasklet_kill(&aes_dd->queue_task);
 
diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d7f5c1b..ce039c5 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -2617,11 +2617,6 @@ static int atmel_sha_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, sha_dd->irq, atmel_sha_irq,
-			       IRQF_SHARED, "atmel-sha", sha_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	sha_dd->iclk = devm_clk_get_prepared(&pdev->dev, "sha_clk");
 	if (IS_ERR(sha_dd->iclk)) {
@@ -2645,6 +2640,11 @@ static int atmel_sha_probe(struct platform_device *pdev)
 				dma_chan_name(sha_dd->dma_lch_in.chan));
 	}
 
+	err = devm_request_irq(&pdev->dev, sha_dd->irq, atmel_sha_irq,
+			       IRQF_SHARED, "atmel-sha", sha_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_sha.lock);
 	list_add_tail(&sha_dd->list, &atmel_sha.dev_list);
 	spin_unlock(&atmel_sha.lock);
@@ -2663,6 +2663,8 @@ err_algs:
 	spin_lock(&atmel_sha.lock);
 	list_del(&sha_dd->list);
 	spin_unlock(&atmel_sha.lock);
+	devm_free_irq(&pdev->dev, sha_dd->irq, sha_dd);
+err_irq:
 	if (sha_dd->caps.has_dma)
 		atmel_sha_dma_cleanup(sha_dd);
 err_tasklet_kill:
@@ -2682,6 +2684,7 @@ static void atmel_sha_remove(struct platform_device *pdev)
 
 	atmel_sha_unregister_algs(sha_dd);
 
+	devm_free_irq(&pdev->dev, sha_dd->irq, sha_dd);
 	tasklet_kill(&sha_dd->queue_task);
 	tasklet_kill(&sha_dd->done_task);
 
diff --git a/drivers/crypto/atmel-tdes.c b/drivers/crypto/atmel-tdes.c
index 562bff7..be35a19 100644
--- a/drivers/crypto/atmel-tdes.c
+++ b/drivers/crypto/atmel-tdes.c
@@ -939,11 +939,6 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, tdes_dd->irq, atmel_tdes_irq,
-			       IRQF_SHARED, "atmel-tdes", tdes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	tdes_dd->iclk = devm_clk_get(&pdev->dev, "tdes_clk");
 	if (IS_ERR(tdes_dd->iclk)) {
@@ -972,6 +967,11 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 				dma_chan_name(tdes_dd->dma_lch_out.chan));
 	}
 
+	err = devm_request_irq(&pdev->dev, tdes_dd->irq, atmel_tdes_irq,
+			       IRQF_SHARED, "atmel-tdes", tdes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_tdes.lock);
 	list_add_tail(&tdes_dd->list, &atmel_tdes.dev_list);
 	spin_unlock(&atmel_tdes.lock);
@@ -988,6 +988,8 @@ err_algs:
 	spin_lock(&atmel_tdes.lock);
 	list_del(&tdes_dd->list);
 	spin_unlock(&atmel_tdes.lock);
+	devm_free_irq(&pdev->dev, tdes_dd->irq, tdes_dd);
+err_irq:
 	if (tdes_dd->caps.has_dma)
 		atmel_tdes_dma_cleanup(tdes_dd);
 err_buff_cleanup:
@@ -1009,6 +1011,7 @@ static void atmel_tdes_remove(struct platform_device *pdev)
 
 	crypto_unregister_skciphers(tdes_algs, ARRAY_SIZE(tdes_algs));
 
+	devm_free_irq(&pdev->dev, tdes_dd->irq, tdes_dd);
 	tasklet_kill(&tdes_dd->done_task);
 	tasklet_kill(&tdes_dd->queue_task);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

