Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382209;
	b=fhu7LkqM3HECXGGzoMP4s90mlLo/MbCMK75IO35LhGOUUStLNdhPTsIYSnVFBsne+dGJ
	 BupOHn6aTUKftDlqf8ZrgN32Jg80qL6vSQuYdxqW/qA2WxkvgYyOk5CTjYyxtQZ80G4wp
	 r7DTD98YRzhHx5kRz2J/G138Bq7tKK6v7sX0BzolxYoV6WodgCxVmG07iCpR3jongAiq6
	 wpbaW8+KMGSEB8RBJJM+mLmkMTt5hf/sRoXvWmGROQG8r1PTrSgolMtrSMvDh5z3SfSRS
	 7eRevHP7dYxvGP0l5IHk8gRPSZPwJY3ntYHfUOXJqwD+MDqAAh2IOBK+zL5gYMJrCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0eRS1cdiHELo4Cc/AfPE+Bt/it2sqnoYgX6OVGXhmlM=;
	b=XJ4H1TT8MzudmmMZmjb0NpOMSx0p4xb8Y+tvJU3jafSH4zu8NNd2AuX2fE30L0Kqbbz2
	 ONsJ0EGRFRidE+MQJ1ccy2X2KF1z5yoPIoTnHz63meB4KA0EpBfB2LssoHRkg0Ef4fQ3r
	 /8s4ro+iztqFCKF1e1ODWMBuVJGxP8HxIOr1e1TkwhbM2vtOV284qG76ksJBkujPSrSuV
	 w4eMaPSbOQ8zLEiAo5bhTobxnjGMh5uYH39hkMieDD5arZPgQfApHRFyfqY7DtoGLSvZz
	 X84l1PX00HAGyqTbiNn5+NKrWmb/ooZNSDNhEipBmVG3oiBemcZ1K/Of4E7N5pfewKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8xrl38j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F643606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8xrl38j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250051F00936;
	Wed, 16 Dec 2026 00:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382208;
	bh=0eRS1cdiHELo4Cc/AfPE+Bt/it2sqnoYgX6OVGXhmlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n8xrl38j2j8u4gLuXLUyUCxEVuoQVxU2uvD/YFTxSu08QefAWUS77CI1QrTkZZD2+
	 Ioh1MJsP3+VDhZ0SLV8XH0e1wEp6/Cj4pbhfqSvL8PjD64yGyn/EoHxvCsQ1h2SH8k
	 czw2HonKwguK2MTNbzbmLGcAqtwyhqKDrWrK7Nc6HTZZ3GsF6eXMkGiLRSZS7WoqTN
	 6KkMzKhHxVYXXfUz4enO1lwp/IeG9M16rk1STTDjTZLkamejC3kBqALNkdeJLZv4DE
	 OXw70rw5Yw1UPYCs2L//zA9gk90xhdtyJ0x016FgR/pHOsbJbOeD8QbpIJdaow7j8v
	 fyG4GpHVVmv6Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chengyu Liu <lui2012qwq@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Tue, 15 Dec 2026 19:50:07 -0500
Message-ID: <20261216004933.1188418-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121555-uncanny-hurray-ca1d@gregkh>
References: <2026121555-uncanny-hurray-ca1d@gregkh>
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

From: Chengyu Liu <lui2012qwq@gmail.com>

[ Upstream commit e1af5eba00a4fd13a8e638eefaa00e00e3d7fa1c ]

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
[ sashal: Retained del_timer_sync() instead of timer_delete_sync(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 8 ++++++++
 drivers/usb/gadget/udc/r8a66597-udc.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 4ac0f5751d7ed..07ce4ca95572c 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1822,6 +1822,13 @@ static void r8a66597_remove(struct platform_device *pdev)
 	struct r8a66597		*r8a66597 = platform_get_drvdata(pdev);
 
 	usb_del_gadget_udc(&r8a66597->gadget);
+
+	/*
+	 * The interrupt handler re-arms the timer on VBUS changes; the
+	 * IRQ is devm-managed and freed only at detach, so free it
+	 * before deleting the timer.
+	 */
+	devm_free_irq(&pdev->dev, r8a66597->irq, r8a66597);
 	del_timer_sync(&r8a66597->timer);
 	r8a66597_free_request(&r8a66597->ep[0].ep, r8a66597->ep0_req);
 
@@ -1910,6 +1917,7 @@ static int r8a66597_probe(struct platform_device *pdev)
 		dev_err(dev, "request_irq error (%d)\n", ret);
 		goto clean_up2;
 	}
+	r8a66597->irq = irq;
 
 	INIT_LIST_HEAD(&r8a66597->gadget.ep_list);
 	r8a66597->gadget.ep0 = &r8a66597->ep[0].ep;
diff --git a/drivers/usb/gadget/udc/r8a66597-udc.h b/drivers/usb/gadget/udc/r8a66597-udc.h
index 9a115caba6610..08acabe02421d 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.h
+++ b/drivers/usb/gadget/udc/r8a66597-udc.h
@@ -110,6 +110,7 @@ struct r8a66597 {
 	unsigned char interrupt;
 	unsigned char isochronous;
 	unsigned char num_dma;
+	int irq;
 
 	unsigned irq_sense_low:1;
 };
-- 
2.53.0

