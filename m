Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382559;
	b=pwoP/lE8dEWXmpGCe4oRC8h+p7F9JZBcxNacZSVpRA2+ZykwE6YfYYXPanPZyuSjpd0W
	 Yp+dXKZL1YavydPqg/hm9jAIF1+xA9M83etgdaFJHKobqnYaBFGJJutxIV1FtdlxbfGON
	 l2jlpMBg9FnT+Xh26CL4d9g/lF/axzYQLl9fNilOURF6obww/9jXMtEWNuIgPiBYzqQaU
	 zkpaQd0Y0Cyi6dEoIf8u8ABYIN2XNyZDKGTqwcgpH82O9ir/pi8E4bdhzqWvBkzINj04M
	 AM1g/Fiy1c+ugx8akN/bB1pJlVFoHxRuhtv7VSOzXi5c44OhAYixz7hSSbGDxstauIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z7YiG2mxeYS8Ctrge0g5Gi5rkoZq8T7z89oz5bfXeS4=;
	b=nMtV+TFn4L6Dkmz/zU4kWM7HsELjQI5X4cvCAcf0jMwbMUP1QSRdbY+bHuatwY59nHsX
	 EYbNxaA+QgAk/7WrdPBGUcFqYU75l2IIyaaVSZlXVS4WQIoIonURIaAQZjAfZiva9Lbbf
	 5EEFvdl30RNeHyZdCHbwnaXCdsI4o1Qp7CLzpxcJjerop7KQNsOvY8popMSX2nD8PckoE
	 Ss9S4+rMH6sNX5JyOaze2r+CZ2Cr6V+UjJw7m3QolTJGvWQ/kJsifRmcO/MvjNwygF19r
	 msl33BYYJifrjY3LK72OJPj+k7fKcFROQmhmh/k4iSiCiO1fsuzTcA757vVkwN74ucQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjvAKG5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BD9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjvAKG5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607F91F00936;
	Wed, 16 Dec 2026 00:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382559;
	bh=Z7YiG2mxeYS8Ctrge0g5Gi5rkoZq8T7z89oz5bfXeS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CjvAKG5htHQ/vGqdWFCEGZey5IZvKWj4tKujnQ+Ckw8u4sqdb3CYm+4DLXYdxUgj3
	 7crm78EHCNBgh+nZ/X7oSGp3IUd72CLoolGMd6K5mcvnMtvobPmAbU1mGLbM0p/LG8
	 UJXWp+wH9hqB4xKFXlR153cNc2I/LhHsscEaGL8aVwgGkxEtqd2uPEqFpaAwLrZNgp
	 /kDFLDPXnviRMFJUe01AY98yXX/SigJWm8GByu7uny5h0ihe21e+Fjfk+HSCORZppG
	 mwZspPJR6VHj9MQoWIslXOlCow0reqfapuxBKRuC9A8rhRkm91TzUVSmofKuYk1ucg
	 3yEDwacfvtrjQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chengyu Liu <lui2012qwq@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Tue, 15 Dec 2026 19:55:57 -0500
Message-ID: <20261216005529.1231390-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121556-spoiling-recreate-16ca@gregkh>
References: <2026121556-spoiling-recreate-16ca@gregkh>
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
[ sashal: adjusted context for del_timer_sync() instead of timer_delete_sync() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 8 ++++++++
 drivers/usb/gadget/udc/r8a66597-udc.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index a417aaaeccf98..3135c25259018 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1822,6 +1822,13 @@ static int r8a66597_remove(struct platform_device *pdev)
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
 
@@ -1912,6 +1919,7 @@ static int r8a66597_probe(struct platform_device *pdev)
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

