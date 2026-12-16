Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382397;
	b=jBgF1WbaFiWRpIVWCz1T5Tg6TMp4Aq0xUyMujTZqJ3FxGOAUopyqOuNWX4DqF4N4+7fK
	 pqYn60GN+PAiwDK03+gDx86iPFRKiswG4EZ3qwP8Hig34tvm109w5DK4ugpopH/sGOq9L
	 LTaC2nDbMnEQHtnoXL0ZZ7ZwO/Dm1rGkJGKGXJRocoo7Sq884VwbwuQuNcdqq61ciExBe
	 Q6zP5riV9xtDRS6lkLASG0tcSUCO2rauwrm417e0Scf9/y1Pm7Px042JjilWw6LUNTjei
	 Rdw7Ava4jzUyjyuKmFN9Gg1aC7wsoaYWasfY52waroZGArighdWtog8lz6Dzud/U/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uyHzMUQ2AhwWSH1lZbdnZw+Qi+kpmfTyTSPLe8o7LlY=;
	b=k30k1251gwVUQjLpNgvqLtQ4NvfFSYa0FpZjl9RMz5BOG+AJK48FHyZ7nFgC8HG4hpkQ
	 g3L+ugUXZ02y6bxcRSHu9yF7/ip1bz8JS8cLprEUixyMnVjT6kyYGnmqLBpuXNyM/U3ta
	 z48ZgNC14T2on7e/8Erin3MGyt+FgtdZsjhdngD5qBjHMk+7QqZ8FX4pri0ybpcryC3iH
	 kgsrP3wzHA4V+8RNNYUE9MZA9fKhJjjg7DdslNDaZY0IFZdtonXLyPdtkSvqaBga96fjS
	 57HG6PBs1861giupHnQ82zc+6ZFDepS+FIbl2sk+LjB9Ey9XBs1P+4B1yX+QobMvBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ri6Q/G6l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4722E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri6Q/G6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56AD51F00936;
	Wed, 16 Dec 2026 00:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382396;
	bh=uyHzMUQ2AhwWSH1lZbdnZw+Qi+kpmfTyTSPLe8o7LlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ri6Q/G6lSUh9TtvYi8JoInW/rS05diHljEuyozlgtmSkdI1LXxlYxgEhkrWhoBCgo
	 7r2PCAkXWXhkcYvOxjtg+4HcD6bF3EGO+3r1I56QLTcmEkga5WpTTYsWhfpqqma8TW
	 zDr3tizIn7blOP079ZXKXbkOjcq7Q7N/ZNQsFMGOaqB8QI/IUzJpr/tpwXlezpjFFL
	 kNfbANPW7zkc/Jl9TSiz9/nnrRV9IS6jEBTBh0Q/CVHUwtNEgQ2C2b5XGMIN1XW0u/
	 Wp8WT4rK8HH2amH+QJCIbrCR5VH1UM3+1CLsJgLDtIsPkH/e1cfISVGw3NLgCkqrhr
	 QDQxOQq+Bjqjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chengyu Liu <lui2012qwq@gmail.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] usb: gadget: r8a66597: free the IRQ before deleting the timer
Date: Tue, 15 Dec 2026 19:53:14 -0500
Message-ID: <20261216005249.1224012-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121556-finless-dance-6835@gregkh>
References: <2026121556-finless-dance-6835@gregkh>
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
[ sashal: Adjusted context for del_timer_sync() and the existing IRQ request error handling. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 8 ++++++++
 drivers/usb/gadget/udc/r8a66597-udc.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index beff7a29ab60c..eba7132c2d81c 100644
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

