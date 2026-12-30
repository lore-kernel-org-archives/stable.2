Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653138;
	b=PffieIgfTORO8J7dJFJL+B3f9QvdosyKTnZyLmI1XvD3vn5KbZP1diW7C0e+juXYc8L6
	 yx14cV0fFh5Rvtrj79sAg2ovD9/IGQz2omtlbXTtI6MwLD02bboV7SDB+ATFH6HjGYjHH
	 ELzZ8BEDt7QqIpZO/oI4boAZnCd8vWZVv9AwBJbGo+3J7etlVaCavSXRYzLBJJKznrnlU
	 S/wcniS4sm/jPDE/4InawYCOVwcO8PEM41yMVE1HeRKTZGc2nswrUquEsvoO4YdtHaQo4
	 NOYWeA7eBgvB3WI6xemjPVi7hu1+yPfSUgMGDW9HqKbve8QrevQ98rL44dMfvZnv9fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
	b=BN5dm97Bm7dFG8mZo1Rf5TCHDDFcM0yN6lRM6ASVssI+GTEovNC8L/MpdxcN8a3IWFA9
	 eUndRhR6O4WTW4SW11ZIRT/Tx8nAEJ6XEZYBVNcoVp6FAJG9jJ+DGyUQfCjdJFj1nIs3D
	 LfR7jpGAu5pzfExoNLN3avKPgQh7tCZ+WaZ0kuA2mSO1VLAHjkFdm6BNlIFIZ4tsPyG7H
	 4s+LylGD3G2kycNknokuNASfNMCoLTk5bjELggteVtxhAPUqE1s9fLbizsOuOR3cmPcRp
	 dUSZpTk5x6Tj4pEcEN4Peaj29h6E3p8hdH4pvF2gUvzmfIpj2EW9Jve15v+YYAUxdUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YssLFSQO;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50C3606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YssLFSQO
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3580666a91.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653137; x=1799257937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=YssLFSQOWMYDPpqP61qnpZn95WQLPrPzI1DcPPtq5ESgtRAsc865sUQmZhQUfBXU9J
         mYR5o6BhW3FqAxrKTKl8dNOyHL9sY2VDJhQY1MpuQ6/ZIsk+SLQTsavfB3HPyFMsDzhY
         TWhNA1edS2WeOzTLzrSNRhVuM59Npym/AgTNT7ON9gRqLmW6icK0gAql7AxZ/EjMS0QD
         36SRfvIDjh4P2OaqjQE1F9/QZmbzljRpmIKnw3GY2hdIEPMMkq+KxDvuqBJJ91H2JOvM
         98EvVQWhnrcR5aqZZoFwAeCvesfpWzrV23/+4VX38h67gQsv6ee6U+RlP2coS2vxZ+te
         i+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653137; x=1799257937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/kO4HyvKylpXcU3egsY57sWoXX6WBucN8A9ulanIwk=;
        b=hqKsi1zMuRBzPnB6lHiWpnqsufiiOSpJCtUGhrMoDglrHPA2o0mahLGAO4/ayRAUET
         +eEyadJ1lQh/sNbLrmAN+l4Xvienv9t/NeT7Wmsia2PTYDqyB5M+jdD0mIvXT07qt4Ca
         F5WXcwzv5EwWEa9OMhP4WU+mtpWnZLDzy9WcO83yKHwSeKO2HPc4vzA/D9RCvgpKWlSi
         xGZZkTxFu5SrfwkYUM96U84/vkB0uhCAGnli38jyGnUhiVj8GLFeUyCoEQ90TkTsomDD
         ZdB/bAQEPgn7h3qCobLjf1awg1DyrFrwaHqi3kVt3tuH5ehPKc4GDC3MEBZrxLYtSB4U
         18iQ==
X-Forwarded-Encrypted: i=1; AL+hErGpc8Wwfa3q7kQMaU1LmsGq0UaCZd270EmVEuEmh0+84zkUo92vopgYXSo0s2hGxIIJeDfYZeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtT8YD8QpTxElEQWZK5t+Ak82QyBj911ELrUOWcBppV0tRygqD
	tpKbep8cXU9Lsg1+bf8TmO/ILHcF1Y8f7x9qaRaa/Ns3QWJh2CMz8xZ0
X-Gm-Gg: AZFdTZfo+usauKZPdNR/hSveIozaFs31ZyJCjvG8O7Ph/rz+FOTnRhxhLAG83ecn9Xc
	4MXXskSzllbB6TTuwsw+HWIj4HnSPVbxo0VdD/G+apIkqXypWztrMUU7vLDWvZwg7G0dUeGBWZa
	M5ZV7GCRR5vDvSFy6nZ5VO/zA6HAWHzPBZF6A/oBKAPd32I3GfPLC3+LmkQH6X9e7DV7LrbEngQ
	npwZrYgtXwckwRuq3xs5gXhEZFaFkppNzWEHoXCDstJbUaFSgcjcU3NGOEymoI8btGrv04xLKTQ
	tuNO1WIDhvyrAWpvSPN06QBFPEGvqu/5DqwE83R5e14k7qsX2FgvGGFr5aIcjXEEo6CMGSQuR+l
	iVS1N4bp0DGcToVVuqmAQ0Tm3IvMk850QRczhbJupp5oRPvFTIHehF7KDirK1HZ2Og+yf68rxAL
	Daplcn1BAWHwKOFar9v/zUJsS45gE2chdJFSxXS4b2DiQsOoqI491FH/uKVdI+Orbiu4Cltvr/n
	JStwHETzUAmJziBOparsssQOCkGztTxsKigXmiCI9qJdaZuBkCtU7uRqjn1lR914bVsKUFFva82
	wJMKAEjzsE4F831uVE+MdDx7i5LclQO8O2BGXoOKoD2uR/tDcs1GMQc2
X-Received: by 2002:a17:90b:4407:b0:3bb:73bb:766b with SMTP id 98e67ed59e1d1-3bbbb7ca330mr20657840a91.65.1798653137266;
        Wed, 30 Dec 2026 09:52:17 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm55274422a91.17.2026.12.30.09.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:16 -0800 (PST)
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
Subject: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 01:52:10 +0800
Message-ID: <20261230175210.1827302-1-0xbeac@gmail.com>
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

Mask and acknowledge interrupts and free the devm-managed IRQ (storing
vhub->irq only after devm_request_irq() succeeds so earlier probe
failures stay balanced) before removing port devices and draining
wake_work, and move clk_disable_unprepare() and reset_control_assert()
outside vhub->lock.

Fixes: 7ecca2a4080c ("usb/gadget: Add driver for Aspeed SoC virtual hub")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_USB_ASPEED_VHUB=y/m, make W=1, 0 warnings). Reproduced both
  the sleeping-in-atomic-context bug in ast_vhub_remove() and KASAN
  use-after-free in __ast_vhub_simple_reply(), and verified 10/10 clean
  iterations post-fix in QEMU with a DT-overlay harness; not tested on
  physical hardware.

 drivers/usb/gadget/udc/aspeed-vhub/core.c | 28 +++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/gadget/udc/aspeed-vhub/core.c b/drivers/usb/gadget/udc/aspeed-vhub/core.c
index c8a6989..46ff985 100644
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
+		devm_free_irq(&pdev->dev, vhub->irq, vhub);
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
@@ -375,15 +378,16 @@ static int ast_vhub_probe(struct platform_device *pdev)
 	writel(VHUB_IRQ_ACK_ALL, vhub->regs + AST_VHUB_ISR);
 
 	/* Find interrupt and install handler */
-	vhub->irq = platform_get_irq(pdev, 0);
-	if (vhub->irq < 0) {
-		rc = vhub->irq;
+	i = platform_get_irq(pdev, 0);
+	if (i < 0) {
+		rc = i;
 		goto err;
 	}
-	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
+	rc = devm_request_irq(&pdev->dev, i, ast_vhub_irq, 0,
 			      KBUILD_MODNAME, vhub);
 	if (rc)
 		goto err;
+	vhub->irq = i;
 
 	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
 	if (dma_mask_ptr) {
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

