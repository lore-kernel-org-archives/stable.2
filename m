Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381623;
	b=ukR1yqyIkLfZHWSpoFu6Fn0KztqmFAtj+me0j2rxY44ilqTdFbv8PpuRKYOa2J/923B3
	 GolCNEC7nOwIVDfeVAnP7CgB6PCYWSlYhelDa5dpv32j8aQ2Xb9RVjubrQ4Z2WWb1BHnD
	 fUt6GBzeLRyew2z316MMyy+TI8dgsKUDu7NhrdczgOjiFX6sq9cAn+pNzJQOamSVf2GuN
	 uEVc3p6m7SSEboOX20g5+MAqFN1NdsI+o9rf22NDk803M5dZ+mcbt0SXw8FJ6NS0W4AYV
	 mVbv/rbZSgJ2ft7NIzMFykPu+FjXV/LcZ8cF8u+RBoXtt9Lq5beKq3dQKsOjjrfJEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JEJZ+b7PHKLFnZHQBkMwWlpJum2iNSTWwmi6tiY9F3M=;
	b=5WSL4J7+/5X1/RU+pbbPRGelQABTigH5dyh6HRrHkMMCsgY7iljZzPzR20PnqEss2i0L
	 ln7Y2IfY1ilZyh3a1TCpnzte46KXTezbKGSGleO8OEuyveAdsUdI7kENy391yFyZObQ80
	 v3G8lguUAvWmElakaC1Yrc7Htkeiyg774gaDJDVInkuwnCr5NMVjGdv4zKVvENiX3/C4v
	 aSDpcfEjrH4wy+Zo+ImPCe/UD4blpV6t/W5Ju1hnRjp9ChP1U3uOXVoiR3X3YBxv0BvRE
	 BxGKzGnsJdEhipnOF/aOrEd09ckteiyqAUKtfbW0mdraZbyNipt/wUyX7XDmBm2yKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeXoppR6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378C4606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeXoppR6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E871F01569;
	Wed, 16 Dec 2026 00:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381623;
	bh=JEJZ+b7PHKLFnZHQBkMwWlpJum2iNSTWwmi6tiY9F3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AeXoppR6pkFuqdXZEYUte5jhAlbOZdwYNK6KOO3dZA59y4Z7RGBiYybhhDzvyB8oI
	 GDj9dzqxVlqQsBePqfHMHkqusT9SPvcV2QGIpk7AlPTAx4UvhHpLyH+yn9XTa4akFC
	 BYSp1WXPStmfkVKx2HSa5ATDm6LpDagZgvQPv+Rgoi7xvHR7eI+/X7UihL1yoD0uAZ
	 8gFa/OeQyZoAEY/ArLnLRjgHkMqs/1sahF2Xn61BkeSEEJWP70YK2tzzZ9sgT3x7BG
	 7TZyjc/pWGF99YCGKakPY9+A9Ux/Hks2LrXJGTmT/5oZT47CxQc6ifvaoF6+hqxWVy
	 gug4rBZMhROxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chengyu Liu <lui2012qwq@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Tue, 15 Dec 2026 19:40:20 -0500
Message-ID: <20261216003940.1169748-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003940.1169748-1-sashal@kernel.org>
References: <2026121555-grab-overarch-73e9@gregkh>
 <20261216003940.1169748-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 8 ++++++++
 drivers/usb/gadget/udc/r8a66597-udc.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 44c7e6fd84faa..03158cb9c956f 100644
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
 	timer_delete_sync(&r8a66597->timer);
 	r8a66597_free_request(&r8a66597->ep[0].ep, r8a66597->ep0_req);
 
@@ -1908,6 +1915,7 @@ static int r8a66597_probe(struct platform_device *pdev)
 			       udc_name, r8a66597);
 	if (ret < 0)
 		goto clean_up2;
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

