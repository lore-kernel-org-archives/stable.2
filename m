Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233406;
	b=fGwnBu/Vzjpcm3vkH5ahOEA3TFNgspQHMB1ZpUbKs/7eXIrK9KpXP9ywDkQzcfmSFoNq
	 MdxJxJCFIkzWyY2JJj7fn8twDHVK7vZNod6L8SIs+PgwZyQT+yw3mqRUKqMk2Qlve+nd2
	 fEMg8rR0T2G+k6/1jAmPQWIAFg0h29YRUVCMUz4UrhYnC2prbb62Pr/b+MB9/bOTWRAEc
	 adXUz7905k8T/qlKAbQ/EqW0hbH9ycrf5VaZhlHIFyDMOqxhreLqWKLhACVJnG9r3rQ8E
	 VWrU3/dh3vTXCq5p4MrRuQSPgajjEjQZIa5TqptS0Crxd9RHebS0H9TVtzk9QTtJuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233406;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H7aS5kN83TDjn2jzGURZAMUnoSrb1m0YDAqWAJKl2lY=;
	b=GuIPYoyy5BM3R00TsD+6ORvaiM6hj1t3IVRVQ3oJV8avss6SR7/hic00hxS3pLE91/Wv
	 Ol8Lna/Avm1HAK7tB732PqkmVJ+36cAPIvCyfkDSvjVnj8JW0UJrPGQbxRYppka//ou/W
	 +jRL7Hdg/yIK6qOTvFpnhX4u3hKjpzeNuHDoio/YLE9uhRd+Parb/wFXJuaU2Pq7S7DHb
	 VEOYwS+3qczU+omTWMvESHHM+dOs6abJeJct2fFadhys3PKmrKAsLIqG3Hvb1bt/eVUSK
	 9CS5wE4c7KLfcOyr++kXfe+dAqXPVNodMbNb3TWHKNvnRWgtRqWN6oaDTlxuW4qNoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=aaxpYRdw;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DE5606B338;
	Mon, 14 Dec 2026 07:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DE5606B338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=aaxpYRdw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797233396;
	bh=H7aS5kN83TDjn2jzGURZAMUnoSrb1m0YDAqWAJKl2lY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaxpYRdwElc9867IsYW3vOAECaSkZaXiWto9bP6B66jKItfIC7tdoq3nAqZ6f2iJ1
	 RGnTW2jgQvp/fc4qTMsq5WwxxOm2OzwDqX5cBmrdrWUkT5FOOHCV/beNEi/cO9q8uT
	 RTX8uuALxn9MNqEvgVJ0or/M/bBr1G+Mr0/W93vg=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 77625633; Mon, 14 Dec 2026 15:29:54 +0800
X-QQ-mid: xmsmtpt1797233394t7hvwlk2n
Message-ID: <tencent_68263C1571353F31903860E03AB0A233D808@qq.com>
X-QQ-XMAILINFO: MaaIYtAFx2QD1idM3eE0Z7iVo20DcY4Q7iAxbOVj7wxTuUwQUmHp9liVmBDQZI
	 1g5n2/2F4NUPTxmNyGoVovo4d2U4MiPHLsHpi2/9SOIwuv6OfxuexBvW4E+A476BIYKjv+JE9NG3
	 4o8T+TZB9DmxSB3RfAX7+Cfts6G5yPJKt0PQhZ13Jm0JYY87tvNBP9JQ2aFcsjTjS+AwXEk8gnoY
	 D+yunuQx+KNzTd9Zk5oSw90UH6OVwlw6oKw5fnR4eGEEFxDj8/O5OhbA1ReeDYwb9ZhB0OTHSMFB
	 yFKPtZT1FvgX5ueyTwdQLSSP00hYW7vTxOv8j5qp4p9X64qWL41UVJp85SNjt70RtNqXrmJ8PITc
	 SQAE9DmCs74gXphgS9ZPzJpACeTcMeQAPHBkKE9c8MA2yM8ynl+BNXhPhb+EEw8wGf8FGpsaXdx3
	 U3qiJa35ft8INaghsU0o/QBTx64OnAulpB94PXHliu9DQfLNH1kUVmJCA9N2MpjQ+fp3vgKDisZl
	 84szDt7O48Gf7wDEcjnriqnfhX88xJixZU6xGgo4V1+DHUfMX154T2ryp9UhXq71WY+WNRoDSlHe
	 QZQvxPq6ef/O7wNWkKU9NTvnTsVAO43AeBSJDZGnvy34BUQaupGlI9g4P02euggIsqypDwpjwc19
	 XrH9tP+QlaGqmWHfVQlu03BNUZ7CI89DGl4Ushh/ThF/iasX6X7ejsA/arizKIj5+c54kajiQWwp
	 O39gfz1VD7rMP9D/fpBNDDUdjYrhAwMsb0b6o0VcqjQaORTJ+NrSehGlP09+gryUdm8vPsyVicsg
	 Y6bwf42mHBqWnqqhgX2S8/Ora9+9tDUOKyTaHa1J36gI4tQ8obX4YzVjXvvhwTrhKNo/JYleao/D
	 xLgpfSaKEb8/io7GpZzHB8EJkt7kHL06MghltLshg8N93bwaPQrwSvLbaNWTVrVbqLlsG2IlTjjQ
	 F4T84CiQRLrnm0FECpVHi4ygk33W4d6ZNzg+Iuox75OKMcFwyc0CPQtXcCMqOzr+7lqeoym5MAL8
	 bXJcMjck/8Ay0Yf3hCkrd1++AjkyrH6eov8nv9hsbusxygrDbA4CTSWuz7SXicNr8e1XKie37/2V
	 Vb8Q2VW85FEBrnApFB8jfwQBh25lSYzuzLITHo58dDQ69MNU0=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH v2] usb: gadget: udc: renesas_usb3: free IRQ before EP0 and PRD cleanup
Date: Mon, 14 Dec 2026 07:29:52 +0000
X-OQ-MSGID: <20261214072952.1473282-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-265588@kernel.org>
References: <tencent_E871791CE3147F7820FDC18474844511B009@qq.com> <sashiko-outbox-265588@kernel.org>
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

renesas_usb3_remove() frees the DMA PRDs and the internal EP0 request
before devres releases the primary IRQ. An IRQ handler that was already
running when the gadget was unregistered can still access the freed
request. The probe error paths have the same ordering problem, including
when renesas_usb3_dma_alloc_prd() frees PRDs after a partial allocation
failure.

KASAN reported the following during an instrumented bind/unbind test:

  BUG: KASAN: slab-use-after-free in usb3_read_pipe+0x3b/0x240 [renesas_usb3]
  Read of size 4
  Call Trace:
   usb3_read_pipe
   usb3_p0_xfer
   renesas_usb3_ep_queue
   usb3_irq_epc_pipe0_setup
   ...
   usb3_irq_epc_int_2
   renesas_usb3_irq

  Allocated by:
   __renesas_usb3_ep_alloc_request
   renesas_usb3_probe

  Freed by:
   renesas_usb3_remove

Call devm_free_irq() on removal and on probe failure to wait for the
primary IRQ handler to finish before freeing the PRDs and the internal
EP0 request. Cache the primary IRQ obtained in probe and use it in both
cleanup paths. Move cleanup of partially allocated PRDs to the common
probe error path so it follows the same ordering.

Fixes: 746bfe63bba3 ("usb: gadget: renesas_usb3: add support for Renesas USB3.0 peripheral controller")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Changes in v2
- Cache the primary IRQ in renesas_usb3_probe() and use the cached
  value in renesas_usb3_remove() and the common probe error path. A
  remove-time platform_get_irq() call can fail, for example when a DT
  overlay is removed before the device is removed.

Link: https://lore.kernel.org/r/tencent_E871791CE3147F7820FDC18474844511B009@qq.com

Tested on Linux 7.4.0-rc6, built from local tree commit
292ac9b693fa0ccb541abb54c60a8507507ce364, with KASAN enabled.

Both unpatched bind/unbind runs reproduced the EP0 use-after-free.
It did not recur with v2. With a remove-time platform_get_irq() failure
injected (-ENXIO), the patched remove made zero lookups, released the
IRQ before the PRDs and hit no devres warning; v1 under the same
injection hit WARNING: kernel/irq/devres.c:191 in devm_free_irq().

Tests used a synthetic platform device and IRQ as root. Real hardware,
unprivileged execution and natural timing without probes were not tested.
A reproducer is available privately on request.

 drivers/usb/gadget/udc/renesas_usb3.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/renesas_usb3.c b/drivers/usb/gadget/udc/renesas_usb3.c
index 0ebea52cbf2f..0243f7bf66cf 100644
--- a/drivers/usb/gadget/udc/renesas_usb3.c
+++ b/drivers/usb/gadget/udc/renesas_usb3.c
@@ -337,6 +337,7 @@ struct renesas_usb3 {
 	void __iomem *reg;
 	void __iomem *drd_reg;
 	struct reset_control *usbp_rstc;
+	int irq;
 
 	struct usb_gadget gadget;
 	struct usb_gadget_driver *driver;
@@ -1532,10 +1533,8 @@ static int renesas_usb3_dma_alloc_prd(struct renesas_usb3 *usb3,
 	usb3_for_each_dma(usb3, dma, i) {
 		dma->prd = dma_alloc_coherent(dev, USB3_DMA_PRD_SIZE,
 					      &dma->prd_dma, GFP_KERNEL);
-		if (!dma->prd) {
-			renesas_usb3_dma_free_prd(usb3, dev);
+		if (!dma->prd)
 			return -ENOMEM;
-		}
 		dma->num = i + 1;
 	}
 
@@ -2669,6 +2668,7 @@ static void renesas_usb3_remove(struct platform_device *pdev)
 	usb_role_switch_unregister(usb3->role_sw);
 
 	usb_del_gadget_udc(&usb3->gadget);
+	devm_free_irq(&pdev->dev, usb3->irq, usb3);
 	reset_control_assert(usb3->usbp_rstc);
 	renesas_usb3_dma_free_prd(usb3, &pdev->dev);
 
@@ -2851,6 +2851,7 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 	if (!usb3)
 		return -ENOMEM;
 
+	usb3->irq = irq;
 	usb3->is_rzv2m = priv->is_rzv2m;
 
 	usb3->reg = devm_platform_ioremap_resource(pdev, 0);
@@ -2903,7 +2904,7 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 
 	ret = renesas_usb3_dma_alloc_prd(usb3, &pdev->dev);
 	if (ret < 0)
-		goto err_alloc_prd;
+		goto err_add_udc;
 
 	/*
 	 * This is optional. So, if this driver cannot get a phy,
@@ -2969,9 +2970,9 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 	reset_control_assert(usb3->usbp_rstc);
 
 err_add_udc:
+	devm_free_irq(&pdev->dev, usb3->irq, usb3);
 	renesas_usb3_dma_free_prd(usb3, &pdev->dev);
 
-err_alloc_prd:
 	__renesas_usb3_ep_free_request(usb3->ep0_req);
 
 	return ret;

