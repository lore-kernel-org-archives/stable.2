Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381950;
	b=zbEAQfFSlLaDcTaorHVp0pdVKbF76LQoJwrWFZeVrNZHKQj5VJNcPImEf2RT5t56Z8lU
	 kGj3Q49VYsUqVCS2gRv+hV0FDaxUulZUgorLlx6bcJi/LKBlBsMo5Txpu65OQD0dWesoF
	 n7Nn5nFaWoU1hCylbSUkyBALgf1i8EsL3JIXWEG01IJq1+9Py3XMY8CT9O/tLewLgbFiK
	 S1XCdakTIpGJCIARRuuif9ly+W/jwevzNIYA0Luv01oDVJUvR1P2PlOvqIEstGzvkvKAS
	 wmlLrE2vxkM2yI2ed4sKdqGHqSE7v2023+Tmexv0GSqYgNwyfu2YXagOsB/v0iSLK5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3dTjfa2DeAqn9Sj76VoX10f2T5KNsOpD6BB4zDi+M3Y=;
	b=ZNesoDf6j3saEXCUB3/4HCyvwE5mN4X2O0jvjm2vzS0YzXiSdTDZyZKGCSrluR61mA4T
	 9COsdzh7+RCmHYF+Ymlj6Rxt2v8TsTuxsg2rWGyS2jUs4y0NNH9cOuzlOjjJuLhcWwFPG
	 OxrjSoUWNgM9n/97QiU+e1ig8lvlWEXqVYK4ogwV3InWe+dCSXP958NXjrdksCTZHIMrC
	 sun/Mn4cWmZS51puwV48UweIgU7Qc9cg+EB3ZAlhm+0qYLtJtdcCYcGX+yXapE2Dn8Ic6
	 Gs1QDQwqEqXhjiykN/Bt+D6EyFmOgsqZbRIZegUnJZi7FtRX6/fYekUSXknrhrqya2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YVr5cb/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF1D606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVr5cb/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A03F1F00936;
	Wed, 16 Dec 2026 00:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381949;
	bh=3dTjfa2DeAqn9Sj76VoX10f2T5KNsOpD6BB4zDi+M3Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YVr5cb/X29Lk0m8j/C4mPwzUJy6J55vJ0ANPw2mfsQ9HHDulRmhyKYLCSNXHAgDBY
	 c5q5u3axFCk6r3Dm6Q2VWfjxfGJfbrnHy2ob4LyihidsMR/JBGTzVS0mF/6C01hXLr
	 I1/4oW5uYi/CxtxXzFpNE2UTJEFVQqCDFp2RQUNoffJe+NsGuX1FNwWMgRYLjuFAsB
	 eM8dbpPiwVpRpjqRGq2+Gbyv5qI61JE3jtonyVCJUOsOACzkvo3IbLC8ONy8kxLFw1
	 eZrQU2nPVHY6exRb/sgOm1hBrMVOobhy8UC5g89+/oH98Y6Ts7mqynPmBwd3DRKvbJ
	 h/945WllOmD+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Pan Chuang <panchuang@vivo.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] usb: gadget: Remove redundant dev_err()
Date: Tue, 15 Dec 2026 19:45:47 -0500
Message-ID: <20261216004452.1182411-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121555-purifier-atonable-9ef9@gregkh>
References: <2026121555-purifier-atonable-9ef9@gregkh>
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

From: Pan Chuang <panchuang@vivo.com>

[ Upstream commit c936c57e74a1bd6870c4e57d4545ca1a989999d7 ]

Since commit 55b48e23f5c4 ("genirq/devres: Add error handling in
devm_request_*_irq()"),
devm_request_irq() and devm_request_threaded_irq() automatically log
detailed error messages on failure. Remove the now-redundant
driver-specific dev_err() calls.

Signed-off-by: Pan Chuang <panchuang@vivo.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com> # renesas_usbf.c
Link: https://patch.msgid.link/20260731035448.252289-6-panchuang@vivo.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: e1af5eba00a4 ("usb: gadget: r8a66597: free the IRQ before deleting the timer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/aspeed-vhub/core.c | 4 +---
 drivers/usb/gadget/udc/aspeed_udc.c       | 4 +---
 drivers/usb/gadget/udc/atmel_usba_udc.c   | 5 +----
 drivers/usb/gadget/udc/r8a66597-udc.c     | 4 +---
 drivers/usb/gadget/udc/renesas_usbf.c     | 8 ++------
 drivers/usb/gadget/udc/snps_udc_plat.c    | 4 +---
 drivers/usb/gadget/udc/tegra-xudc.c       | 5 +----
 7 files changed, 8 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index 62d282bab525f..ea31e85099dfe 100644
--- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
+++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
@@ -369,10 +369,8 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	}
 	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
 			      KBUILD_MODNAME, vhub);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to request interrupt\n");
+	if (rc)
 		goto err;
-	}
 
 	/*
 	 * Allocate DMA buffers for all EP0s in one chunk,
diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index 94f5184412378..d003e44ddc6ae 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1568,10 +1568,8 @@ static int ast_udc_probe(struct platform_device *pdev)
 
 	rc = devm_request_irq(&pdev->dev, udc->irq, ast_udc_isr, 0,
 			      KBUILD_MODNAME, udc);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to request interrupt\n");
+	if (rc)
 		goto err_cleanup;
-	}
 
 	rc = usb_add_gadget_udc(&pdev->dev, &udc->gadget);
 	if (rc) {
diff --git a/drivers/usb/gadget/udc/atmel_usba_udc.c b/drivers/usb/gadget/udc/atmel_usba_udc.c
index 0c6f2ad81d37f..dfb97c8bd3542 100644
--- a/drivers/usb/gadget/udc/atmel_usba_udc.c
+++ b/drivers/usb/gadget/udc/atmel_usba_udc.c
@@ -2332,11 +2332,8 @@ static int usba_udc_probe(struct platform_device *pdev)
 
 	ret = devm_request_irq(&pdev->dev, irq, usba_udc_irq, 0,
 				"atmel_usba_udc", udc);
-	if (ret) {
-		dev_err(&pdev->dev, "Cannot request irq %d (error %d)\n",
-			irq, ret);
+	if (ret)
 		return ret;
-	}
 	udc->irq = irq;
 
 	if (udc->vbus_pin) {
diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 980ab7526097e..c4b45607eb905 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1906,10 +1906,8 @@ static int r8a66597_probe(struct platform_device *pdev)
 
 	ret = devm_request_irq(dev, irq, r8a66597_irq, IRQF_SHARED,
 			       udc_name, r8a66597);
-	if (ret < 0) {
-		dev_err(dev, "request_irq error (%d)\n", ret);
+	if (ret < 0)
 		goto clean_up2;
-	}
 
 	INIT_LIST_HEAD(&r8a66597->gadget.ep_list);
 	r8a66597->gadget.ep0 = &r8a66597->ep[0].ep;
diff --git a/drivers/usb/gadget/udc/renesas_usbf.c b/drivers/usb/gadget/udc/renesas_usbf.c
index 4c201574a0af8..05009fc86c24c 100644
--- a/drivers/usb/gadget/udc/renesas_usbf.c
+++ b/drivers/usb/gadget/udc/renesas_usbf.c
@@ -3336,19 +3336,15 @@ static int usbf_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 	ret = devm_request_irq(dev, irq, usbf_epc_irq, 0, "usbf-epc", udc);
-	if (ret) {
-		dev_err(dev, "cannot request irq %d err %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	irq = platform_get_irq(pdev, 1);
 	if (irq < 0)
 		return irq;
 	ret = devm_request_irq(dev, irq, usbf_ahb_epc_irq, 0, "usbf-ahb-epc", udc);
-	if (ret) {
-		dev_err(dev, "cannot request irq %d err %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	usbf_reg_bitset(udc, USBF_REG_AHBMCTR, USBF_SYS_WBURST_TYPE);
 
diff --git a/drivers/usb/gadget/udc/snps_udc_plat.c b/drivers/usb/gadget/udc/snps_udc_plat.c
index 80f48436fbdc6..e2e71cc947dc0 100644
--- a/drivers/usb/gadget/udc/snps_udc_plat.c
+++ b/drivers/usb/gadget/udc/snps_udc_plat.c
@@ -192,10 +192,8 @@ static int udc_plat_probe(struct platform_device *pdev)
 
 	ret = devm_request_irq(dev, udc->irq, udc_irq, IRQF_SHARED,
 			       "snps-udc", udc);
-	if (ret < 0) {
-		dev_err(dev, "Request irq %d failed for UDC\n", udc->irq);
+	if (ret < 0)
 		goto exit_dma;
-	}
 
 	platform_set_drvdata(pdev, udc);
 	udc->chiprev = UDC_BCM_REV;
diff --git a/drivers/usb/gadget/udc/tegra-xudc.c b/drivers/usb/gadget/udc/tegra-xudc.c
index 3c80033c3cbe4..2e55c2c20c52b 100644
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3803,11 +3803,8 @@ static int tegra_xudc_probe(struct platform_device *pdev)
 
 	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq, 0,
 			       dev_name(&pdev->dev), xudc);
-	if (err < 0) {
-		dev_err(xudc->dev, "failed to claim IRQ#%u: %d\n", xudc->irq,
-			err);
+	if (err < 0)
 		return err;
-	}
 
 	xudc->clks = devm_kcalloc(&pdev->dev, xudc->soc->num_clks, sizeof(*xudc->clks),
 				  GFP_KERNEL);
-- 
2.53.0

