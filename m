Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348243;
	b=XBdmBvKr9tOCouhE/HOYDZquIowpDHBtJyBODx7rjcIZY+/cn+q4MyL1vkMCt46cl37C
	 cSRikXD01hkUyK9Rjd0YDw+5p/ZOuexCeEUPmxwWm3YhZhi741tOSDvNdWd4du3W9VmTF
	 +sAfvJbLZ5RDqpAtAssvJT+aK1XsjWWZxY4ILbuaWx5luBPCnVMR8x/ngr447mF4ywmQp
	 hrhAWXN5CNoZADxlX0W/8mPVK/KNSEVy5n13yYM3h+Bb+PAZOK5KfSDGhNYC+FeebmuLj
	 /wrim+krCKIB8yMLjs0g35o+th6wjwr5aO2xO92PU+eY2aZzO3ONfh+NiTQPdVPnDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348243;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jQr+McG7COoPCjGy6CwYKZbx6hkU3zeo+gMaY7VP9uw=;
	b=HrLXUoguaN696Xuf6wTn7P6JVnBo0Ob64/c3e8WsN9qKNc+H6JVcRTxCyWXYgB8H3XOy
	 3TjsU9LEr+3WhV8h1Ej7QwukF4VihbMnN1siY2N8zguaxHOjEXKgTWzzsn1AZHLsE998f
	 mSqNQgSFheGGwAyAEBaHEvqLRZM8WJbzbbyAKaITG/gcP1otcEIL86ZRngPCuhQoRlWBr
	 oJ+9GKyohIUpzKnVacLBrEpIAIO0/YlzCxu/iTBnpWiiaGBBgw5p1XEm19ut52bkX2MW+
	 SMfe4E0UC1MYhLcHBITWUgwNhpOUEBUnoi+UHzCzl2a+qCryC1Kv0I2E4ojeidA26lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="oLRRt/zk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A13606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLRRt/zk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878F81F00936;
	Tue, 15 Dec 2026 15:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348243;
	bh=jQr+McG7COoPCjGy6CwYKZbx6hkU3zeo+gMaY7VP9uw=;
	h=Subject:To:Cc:From:Date;
	b=oLRRt/zkQn0IapXRiLyKHC2I4Ftfy0Ssh/U6CEP/dx7O87vkm3/EXuv6ZX89gmdDC
	 MQV7Gz12EiluTVdLOUhXrE/DrAcHtr0w5L7kJME/DFu2bsNtFE044aU/uCmW9wEEJY
	 oNMGxM+pDzzk3hzexg/fegpKRFHiDgrNaQiacFeI=
Subject: FAILED: patch "[PATCH] usb: gadget: r8a66597: free the IRQ before deleting the timer" failed to apply to 6.12-stable tree
To: lui2012qwq@gmail.com,gregkh@linuxfoundation.org,nkapron@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:16:56 +0100
Message-ID: <2026121555-uncanny-hurray-ca1d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e1af5eba00a4fd13a8e638eefaa00e00e3d7fa1c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121555-uncanny-hurray-ca1d@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e1af5eba00a4fd13a8e638eefaa00e00e3d7fa1c Mon Sep 17 00:00:00 2001
From: Chengyu Liu <lui2012qwq@gmail.com>
Date: Fri, 13 Nov 2026 14:34:08 +0800
Subject: [PATCH] usb: gadget: r8a66597: free the IRQ before deleting the timer

r8a66597_remove() deletes r8a66597->timer while the interrupt is
still live: the IRQ is devm-managed and only freed at detach, and
r8a66597_irq() re-arms the timer when sampling VBUS (VBINT).  An
interrupt landing after timer_delete_sync() re-arms the timer, and
r8a66597_timer() then runs on freed memory.

Store the requested IRQ number at probe time and free it before
deleting the timer; freeing also waits for any running handler, so
nothing can re-arm the timer past the delete.

Found by static analysis.

Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support.")
Cc: stable@vger.kernel.org
Reviewed-by: Neill Kapron <nkapron@google.com>
Signed-off-by: Chengyu Liu <lui2012qwq@gmail.com>
Link: https://patch.msgid.link/20261113063409.47485-4-lui2012qwq@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 469075b064ba..bfccc6565e0a 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1810,6 +1810,13 @@ static void r8a66597_remove(struct platform_device *pdev)
 	struct r8a66597		*r8a66597 = platform_get_drvdata(pdev);
 
 	usb_del_gadget_udc(&r8a66597->gadget);
+
+	/*
+	 * The interrupt handler re-arms the timer on VBUS changes; the
+	 * IRQ is devm-managed and freed only at detach, so free it
+	 * before deleting the timer.
+	 */
+	devm_free_irq(&pdev->dev, r8a66597->irq, r8a66597);
 	timer_delete_sync(&r8a66597->timer);
 	r8a66597_free_request(&r8a66597->ep[0].ep, r8a66597->ep0_req);
 
@@ -1896,6 +1903,7 @@ static int r8a66597_probe(struct platform_device *pdev)
 			       udc_name, r8a66597);
 	if (ret < 0)
 		goto clean_up2;
+	r8a66597->irq = irq;
 
 	INIT_LIST_HEAD(&r8a66597->gadget.ep_list);
 	r8a66597->gadget.ep0 = &r8a66597->ep[0].ep;
diff --git a/drivers/usb/gadget/udc/r8a66597-udc.h b/drivers/usb/gadget/udc/r8a66597-udc.h
index 9a115caba661..08acabe02421 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.h
+++ b/drivers/usb/gadget/udc/r8a66597-udc.h
@@ -110,6 +110,7 @@ struct r8a66597 {
 	unsigned char interrupt;
 	unsigned char isochronous;
 	unsigned char num_dma;
+	int irq;
 
 	unsigned irq_sense_low:1;
 };

