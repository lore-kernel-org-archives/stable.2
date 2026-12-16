Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381950;
	b=KwvHUkCZv8iE1F76VrN19FZYWvuc2k7Y9GIRpzGEUgf2S/Jrr2ad1VN0zUZ5idlWYjyk
	 mHB/6xmsEmk1HSmTf+w3YCKSSCBT22OrfZJIc7LypYUrYcpXIacPHeaIrQ3QXmtVq8NQu
	 N4R6xNq5W4izd4LmgLWfp+o2jpLZ2qhzjGDghg4aiXlGdzDk31tEKo6/iiNW3bTJqs92u
	 8+XNT8jwZwzVlM000pCO/s11hRHu/0SgXMdP1lrio5klCxqilrqy4swvosSi1wqBnrtVR
	 9SRELhDzlTlONFJxtf0KHIhXQ9BlGxu5aJRyg6bendD0BWF1BZBKtfEXmOsKkI33H2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UFxB1UJKZathRiJAY8Inr/oQVBRaaQWTi4lT6XLMr0g=;
	b=3dDaTsqioZF7Z174W+Ss+g7X02Dm3Ahs4QrWEHAlLnuBJoY+haAl7w6AOndvblt1Ddiw
	 ESTj+zQqIjRMjai6y8oewLxnyPQgDSGLO2QUukIS6BP20gP42EerzHKpaSb+lDngs/Thy
	 zWpw913ZnfIntBvnPR9yEhJJAJo3+Lu63tlZsVE5dvZC5qnOzZjR2X10FW0BnVj1gVQJh
	 1lzBdNYl2cK234iDMaj4KYgVJ/r7jv1DtfnT/U7dKXiS9PU5EyZOyd6OztGBRn90xt+Mk
	 GRvJoLfFUWB6QeL4Sl2OUe9ymGPFqcMgkO/sm7ahRTgpvb4bxmvNHU6rwkeZ4uCBxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYfFaCJw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2A4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYfFaCJw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03F2D1F01562;
	Wed, 16 Dec 2026 00:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381950;
	bh=UFxB1UJKZathRiJAY8Inr/oQVBRaaQWTi4lT6XLMr0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYfFaCJwde4JJYvj1Y1hTM20SgPdz3AzvizYXfpHsQuVpb95ihQEHbq8E0Tvgw3WL
	 XJbUAlddwrNOHGPl2+oN5uzEhwXjXhN5J+ZojdCTQgGZW3Q0u6OT3HGgZz2a5WjQu5
	 DbivjIAtMI8Iz8NxViXbI/B0CQQqM/MbvoBwF1OVq8raLMsqEd1I116j/1tvrxujub
	 lEobnEaZV6lTYu7B/3Ishp2Dq5rq4tMKLojxwxdBil7dP1R94bNZyA5IZFADNe38iL
	 x8ekC8kZfgVdQQ86AuLHUzhhOvsxLO8n41b6mdKw+NdiHJUTbKfDesamQB8ceR2h9X
	 PtwCe4nxx2MMQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chengyu Liu <lui2012qwq@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Tue, 15 Dec 2026 19:45:48 -0500
Message-ID: <20261216004452.1182411-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216004452.1182411-1-sashal@kernel.org>
References: <2026121555-purifier-atonable-9ef9@gregkh>
 <20261216004452.1182411-1-sashal@kernel.org>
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
index c4b45607eb905..7d958f4923c89 100644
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

