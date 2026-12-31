Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696419;
	b=O92UKas5eslyx94DUmEMTg4vW3qFTP3h5IkD3TkmCf71DCrZRkh+kYR/Qy2tucn9JUJ4
	 7TeuUqhQ25V0WNOysrY4h1ZFR4vuOVPlj6iurzOaMIre5XXZJ6x5Rdgt8iLTdm5vCpV6Y
	 pO0W2iFRoz8dueSxSSVtsIPmI8ZKidxYr6+tei16w3QBgnhW35Ad5TBXU3XT8cUfVwk6t
	 aj6IK3VMKZ3vFx2Oq1R9ZjSds9QlBgiLJsar4o6oGb9ugF1qOH1f3H0/8ZH5J0WjL5XDb
	 gSuv9s+ieHr1JWGkqhICQgQtLyGELusXwoGJzmzOmUaRkHo1YCjpWeqYO3Gi0NSp/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=;
	b=UNDtVHYQnkoLoWSIEDw55PnkU3jM098j0U5rcYdLraqb29r/obwLwa8wVWUsl1Oj+Y1A
	 Zn5YR5c2wY57hoz8FZ7nYPu6xR1LbjhcLUez71L8kdqmB6G541ECdps9vRD8Lf203Mzge
	 G+Z1+MrJg3SjH1Gh2ueUoqplmbQUnwMsG/iHTCD5ydhgwsaq0rXsedcRimUtThPASMqxZ
	 zOz1tA27GP4O03Pb7vhYLTq99lQXLPwHNK1+lI8n2mqD+LwzZkTu8ZNHGzAfa8/GGIh7V
	 Dg11FWg1jmSpxtNIvNKS2T9d53m9iPXaVNaaq1TQS9EPFlqJs0M2PpJ7Z4VcTZs5M5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWHwjGjH;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC32606A685
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC32606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWHwjGjH
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso14229859eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696418; x=1799301218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=;
        b=qWHwjGjH9LC8T+/216TaP/dz0CE05b/zaxMT4gwQWCBxAyvh4KWiV1qCMGPcWOWt0y
         OYvt3HG1tMlQb0PWRBSEIgN25yYeKgbXgLP3Hz/Q9xoC/QnRL67Wahn6z9Xse5PTDI8O
         44ImlZe82x2HvPCg4f3siYhcWBC0zWuTQ6p6uGs1vzvNZE5roYh+DwGo34KL8oHTCIZr
         rrEXsaZNnCbE5PhhHcnNEqtFCqi0O4usyA5/gdQCMSoMQ05w+Ea33iE3YvpFXuhviJcw
         iZu/qQMvaE0jWA8qp/VCKjKeR1W5DvOAGt0Vaj5fx0n4qiYPoBPzN0pGjoUwzkHXuN18
         IL+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696418; x=1799301218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUlaoVXAUYquNvZop7c24v7qxJK/djyEVK190oyhXIM=;
        b=tFLCnCbmV50p1R5sUlH7eubRwhcfUHm+fzQQEJUJoibmK2USFmrYOWXL4CbqogHjZ3
         QORCGdP6hWzRnbJQApjeuoG2FSfpGp+mPLg8AptAtYwsFCqd2quUjqlLhT7a1ZxOJynY
         W2hrA13GQkdjGeJBmUrKettkib6Hae7fMp9CXq8wnXWMLU5xsDfk97RkEio76+d/zJl9
         BIjn2RSb5fXvniUXTxnllFdb7GJWL0rrGqk8XaCrrfc6vQBhSsJJ2/ylV0nisLXeMxuE
         aqynElsehYR+8z+10/JQIJooifSWtVfL57xQOTxjuf/5XTS1apDBGPMOAQMeucDqVI2X
         SNjQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ8RPITBFElKMP9hewl4zjowwzUIVcOJwsMf5B6iShS25XUK+B4yH/pgqZ4KIkqlJmuWVvNPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPVveReXmu9oDmsrhXSoSeUp62IjwA4Nespy+9MROEipEzf5ky
	b6WV8ZL92nrSBTVQlngiDRhPQGY0qWyw5YvLu9iWx/IHPXu53GcmlQKY
X-Gm-Gg: AZFdTZewqr/zLFTlrELjX9D3nQT9Gc1ycdX62M/G76v8hT1hqFMl59ke77h6PFoBcAV
	4jodolzkYvuHXfXO9DwNK+0nqOJsDiD5tYddl/IoIKQWXASnT/7LuQLuw9vH/QYNZ+ikaq7/Arw
	r7SE0KdDy5ZSn/SVjLmV2W55OapjMOOA6MA3vuSqZvHxZTb098lEE35IAT0ALUcPVkikNJhi7Ka
	UyKEeLA7YpmBEEx7rudNgWhjEbCykEpPe2jxNXfALESIIiLo9T9BTS7CbCFfB97ZkySmXmTU/hT
	e/p6RY+k6QOWJxMn6kuCI6HWH42KGbF0tRgUD03VflPIsZ7zW/GKVEUFGN5PwADnz5T2ziDk6WL
	dSNzaOVq/mSeFfEN3v9Ux5YraFGkfdSXwFqvRxr5am4tBfFN1wgaVzI/+HoEZX+G/9/caLtbG2j
	xlVA4rcbofZyK7uhRqjDTY8pYO2x/D4nGP/A97ieexB6lUfU0IIZpLDBU7oqfA/5eND3C06Ul8A
	Q7iHzMV5l+RLN+PZE92xI8RQIgGNg/waMgc+ePkoOc/iU30rOe8RDPXzdW5xe8YdGK1tAvFbnOv
	Far3YXT9POq44y1Esv0R8gN66fEJYZUfkME=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr44388594eec.32.1798696417945;
        Wed, 30 Dec 2026 21:53:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm60034802eec.26.2026.12.30.21.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 13:53:30 +0800
Message-ID: <20261231055330.2177840-1-0xbeac@gmail.com>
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

ast_vhub_remove() calls clk_disable_unprepare() and
reset_control_assert() while holding spin_lock_irqsave(&vhub->lock,
flags). Because clk_unprepare() acquires prepare_lock and may sleep,
this triggers a sleeping-in-atomic-context bug on unbind or probe error
rollback.

ast_vhub_remove() also removes port devices (freeing d->epns), disables
the clock, asserts reset, and frees vhub->ep0_bufs without freeing or
synchronizing the devm-managed ast_vhub_irq() handler. ast_vhub_irq()
checks vhub->ep0_bufs outside vhub->lock and vhub->ep0_bufs is cleared
only after dma_free_coherent(), so an in-flight interrupt can run on
clock-gated or reset hardware and race with buffer teardown.

In addition, ast_vhub_probe() jumps to ast_vhub_remove() when
devm_clk_get(), clk_prepare_enable(),
devm_reset_control_get_optional_shared(), or reset_control_deassert()
fails, accessing vHub MMIO registers while the controller is still
clock-gated or held in reset and passing unacquired or unbalanced clock
and reset handles into ast_vhub_remove().

Handle early clock, reset, IRQ, and EP0 DMA setup failures directly in
ast_vhub_probe() without calling ast_vhub_remove(), switch to plain
request_irq() and free_irq(), mask and acknowledge interrupts and free
the IRQ before removing port devices and draining wake_work, and move
clk_disable_unprepare() and reset_control_assert() outside vhub->lock.

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Handle early clock, reset, IRQ, and EP0 DMA setup failures directly
  in ast_vhub_probe() without calling ast_vhub_remove(), avoiding
  unclocked/in-reset MMIO writes, unbalanced or ERR_PTR clock/reset
  cleanup, and ast_vhub_del_dev() calls on uninitialized ports.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since every subsequent exit path frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230175210.1827302-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_USB_ASPEED_VHUB=y/m, make W=1, 0 warnings). Reproduced both
  the sleeping-in-atomic-context bug in ast_vhub_remove() and KASAN
  use-after-free in __ast_vhub_simple_reply(), and verified 10/10 clean
  iterations with v2 in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/usb/gadget/udc/aspeed-vhub/core.c | 52 +++++++++++++----------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index c8a6989..32f13ee 100644
--- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
+++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
@@ -263,6 +263,15 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	if (!vhub || !vhub->regs)
 		return;
 
+	/* Mask & ack all interrupts before tearing down devices and clocks */
+	spin_lock_irqsave(&vhub->lock, flags);
+	writel(0, vhub->regs + AST_VHUB_IER);
+	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
+	spin_unlock_irqrestore(&vhub->lock, flags);
+
+	if (vhub->irq > 0)
+		free_irq(vhub->irq, vhub);
+
 	/* Remove devices */
 	for (i = 0; i < vhub->max_ports; i++)
 		ast_vhub_del_dev(&vhub->ports[i].dev);
@@ -270,24 +279,18 @@ static void ast_vhub_remove(struct platform_device *pdev)
 	/* Final drain; the worker takes vhub->lock, so stay outside of it */
 	cancel_work_sync(&vhub->wake_work);
 
-	spin_lock_irqsave(&vhub->lock, flags);
-
-	/* Mask & ack all interrupts  */
-	writel(0, vhub->regs + AST_VHUB_IER);
-	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
-
 	/* Pull device, leave PHY enabled */
+	spin_lock_irqsave(&vhub->lock, flags);
 	writel(VHUB_CTRL_PHY_CLK |
 	       VHUB_CTRL_PHY_RESET_DIS,
 	       vhub->regs + AST_VHUB_CTRL);
+	spin_unlock_irqrestore(&vhub->lock, flags);
 
 	if (vhub->clk)
 		clk_disable_unprepare(vhub->clk);
 
 	reset_control_assert(vhub->rst);
 
-	spin_unlock_irqrestore(&vhub->lock, flags);
-
 	if (vhub->ep0_bufs)
 		dma_free_coherent(&pdev->dev,
 				  AST_VHUB_EP0_MAX_PACKET *
@@ -345,25 +348,24 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, vhub);
 
 	vhub->clk = devm_clk_get(&pdev->dev, NULL);
-	if (IS_ERR(vhub->clk)) {
-		rc = PTR_ERR(vhub->clk);
-		goto err;
-	}
+	if (IS_ERR(vhub->clk))
+		return PTR_ERR(vhub->clk);
+
 	rc = clk_prepare_enable(vhub->clk);
 	if (rc) {
 		dev_err(&pdev->dev, "Error couldn't enable clock (%d)\n", rc);
-		goto err;
+		return rc;
 	}
 
 	vhub->rst = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
 	if (IS_ERR(vhub->rst)) {
 		rc = PTR_ERR(vhub->rst);
-		goto err;
+		goto err_clk;
 	}
 
 	rc = reset_control_deassert(vhub->rst);
 	if (rc)
-		goto err;
+		goto err_clk;
 
 	/* Check if we need to limit the HW to USB1 */
 	max_speed = usb_get_maximum_speed(&pdev->dev);
@@ -378,18 +380,17 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	vhub->irq = platform_get_irq(pdev, 0);
 	if (vhub->irq < 0) {
 		rc = vhub->irq;
-		goto err;
+		goto err_rst;
 	}
-	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
-			      KBUILD_MODNAME, vhub);
+	rc = request_irq(vhub->irq, ast_vhub_irq, 0, KBUILD_MODNAME, vhub);
 	if (rc)
-		goto err;
+		goto err_rst;
 
 	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
 	if (dma_mask_ptr) {
 		rc = dma_coerce_mask_and_coherent(&pdev->dev, *dma_mask_ptr);
 		if (rc)
-			goto err;
+			goto err_irq;
 	}
 	/*
 	 * Allocate DMA buffers for all EP0s in one chunk,
@@ -402,7 +403,7 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	if (!vhub->ep0_bufs) {
 		dev_err(&pdev->dev, "Failed to allocate EP0 DMA buffers\n");
 		rc = -ENOMEM;
-		goto err;
+		goto err_irq;
 	}
 	UDCVDBG(vhub, "EP0 DMA buffers @%p (DMA 0x%08x)\n",
 		vhub->ep0_bufs, (u32)vhub->ep0_bufs_dma);
@@ -428,9 +429,16 @@ static int ast_vhub_probe(struct platform_device *pdev)
 		 vhub->force_usb1 ? 1 : 2);
 
 	return 0;
- err:
+err:
 	ast_vhub_remove(pdev);
 	return rc;
+err_irq:
+	free_irq(vhub->irq, vhub);
+err_rst:
+	reset_control_assert(vhub->rst);
+err_clk:
+	clk_disable_unprepare(vhub->clk);
+	return rc;
 }
 
 static const u64 dma_mask_32 =	DMA_BIT_MASK(32);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

