Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177841;
	b=udk5+IlvCmse92NoRzycfdhfuaXPJVYuE3oT8HPSx1hekZHVfDgXG1GwnBDWPv+Rrx3i
	 qEKIXTzB7pJ2oStW9DllNzm5+u1HTinN5NRbYSC5YMBLcJRIYuGO8JRriOTn/nn1+udAL
	 P8N+F3m54ignbepvasyh79GCjgw56bEE7lAgDb8Yy69AQ0+ohm/UW3qL89UawTGJIjbkw
	 /VNTaseGUfZRmRbf0URITs4mw4hcENkRKtzTZLVPxpYtibNIgxW0/5kjrXu5G9/v7t6/l
	 apkt/j9U51AvlKKQuupzxJ4AJVfBvIftbFWWzSNW2pxTLBRPIaRVrMRw29hJHNhZTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o8gVbVvWcIq76w9CZMaZY5rx6nRwy+WnFCZdif/FDyw=;
	b=lPFbsQjt5GapPLSigVOOZ8gIuidP6opF0vv5P/zMM2fH0Etz/21tq9FEJ1D9p92Sf2gs
	 oezB4dbrRYO14h39+XTlxpnuaAGasx5B6ksvsQyfE+AWnemq0hK3gvinfHxRb59SUChPy
	 kYqGTHolG5rk25Rcvouik8y2EfzWJ4q/b/qCHCxQhFgz+FKCyh4RAsrcsFlkZmVWohj7t
	 aapSzONwJD1wYYklI5/f3oTOa1RHfuesIfZbWR4j6pTQkewi3n0eAUcIjKfK0UF/geO0i
	 NFCDOkxYXpWojo1efQZc7X7ghOPJP27ZI5DyRtHIXTt3VqoSOoyo0JqNDEC6IGapIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjI+dFAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34665606A685;
	Sun, 13 Dec 2026 16:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjI+dFAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674551F01566;
	Sun, 13 Dec 2026 16:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177841;
	bh=o8gVbVvWcIq76w9CZMaZY5rx6nRwy+WnFCZdif/FDyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjI+dFAmX/mrGC7XJ5lBCOyS4kZsmyKnArqq1g1/wM0KCpK4ZOhHyU6ycqoD3ALR6
	 qQtu/LXvLLOq8kAVwv/v0Dsa/dX50JCcCe+DoPHi8tefImj0qEjbzkvK/t7TTIPioZ
	 tBhbkmx6rEk0r3jXbYob9yUSO+r2n5FzroPXB7H0lv8XMhqkilreLpNG8oICI2pl5k
	 CvTyiths5+cmZXpMCCvvJBpak6asB7F2V3XNmcqYmoIxjrXfYIb/jZ0xyWMVCrOCm9
	 Sh9wRNPTTsmKmLC8Xamh6YgcDh4HVOgRsbleR+WFEgc9ik8zqeYIrtDQvWAciHRa91
	 wjsMe6klbKyHQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: stable@vger.kernel.org
Subject: [PATCH v3 6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
Date: Sun, 13 Dec 2026 16:01:16 +0000
Message-ID: <20261213160241.3094679-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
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

sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
before initialising mbox->controller and mbox->lock, while
sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
clk_disable_unprepare() before devres frees the IRQ.  An interrupt
arriving during probe failure or device removal can access unclocked
MMIO registers or freed controller data in sun6i_msgbox_irq().

Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
retrieve the IRQ with platform_get_irq() and register it with
devm_request_irq() after initialising mbox->controller and mbox->lock,
and drop sun6i_msgbox_remove().  Devres LIFO teardown then unregisters
the controller, frees the IRQ, unmaps MMIO, and disables the clock in
the proper order.

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
   and drop sun6i_msgbox_remove() as suggested by Chen-Yu Tsai
 - Drop Chen-Yu Tsai's v1 Reviewed-by following the rework

 drivers/mailbox/sun6i-msgbox.c | 64 +++++++++++-----------------------
 1 file changed, 20 insertions(+), 44 deletions(-)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 15d9efea11e7..2898e67cff57 100644
--- a/drivers/mailbox/sun6i-msgbox.c
+++ b/drivers/mailbox/sun6i-msgbox.c
@@ -12,7 +12,6 @@
 #include <linux/mailbox_controller.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 #include <linux/spinlock.h>
@@ -45,9 +44,9 @@
 
 struct sun6i_msgbox {
 	struct mbox_controller controller;
-	struct clk *clk;
 	spinlock_t lock;
 	void __iomem *regs;
+	int irq;
 };
 
 static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
@@ -198,6 +197,7 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	struct mbox_chan *chans;
 	struct reset_control *reset;
 	struct sun6i_msgbox *mbox;
+	struct clk *clk;
 	int i, ret;
 
 	mbox = devm_kzalloc_obj(dev, *mbox);
@@ -211,25 +211,13 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	for (i = 0; i < NUM_CHANS; ++i)
 		chans[i].con_priv = mbox;
 
-	mbox->clk = devm_clk_get(dev, NULL);
-	if (IS_ERR(mbox->clk)) {
-		ret = PTR_ERR(mbox->clk);
-		dev_err(dev, "Failed to get clock: %d\n", ret);
-		return ret;
-	}
-
-	ret = clk_prepare_enable(mbox->clk);
-	if (ret) {
-		dev_err(dev, "Failed to enable clock: %d\n", ret);
-		return ret;
-	}
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get clock\n");
 
 	reset = devm_reset_control_get_exclusive(dev, NULL);
-	if (IS_ERR(reset)) {
-		ret = PTR_ERR(reset);
-		dev_err(dev, "Failed to get reset control: %d\n", ret);
-		goto err_disable_unprepare;
-	}
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get reset control\n");
 
 	/*
 	 * NOTE: We rely on platform firmware to preconfigure the channel
@@ -242,24 +230,19 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	ret = reset_control_deassert(reset);
 	if (ret) {
 		dev_err(dev, "Failed to deassert reset: %d\n", ret);
-		goto err_disable_unprepare;
+		return ret;
 	}
 
 	mbox->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(mbox->regs)) {
 		ret = PTR_ERR(mbox->regs);
 		dev_err(dev, "Failed to map MMIO resource: %d\n", ret);
-		goto err_disable_unprepare;
+		return ret;
 	}
 
 	/* Disable all IRQs for this end of the msgbox. */
 	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
 
-	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
-			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
-	if (ret)
-		goto err_disable_unprepare;
-
 	mbox->controller.dev           = dev;
 	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
 	mbox->controller.chans         = chans;
@@ -269,29 +252,23 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	mbox->controller.txpoll_period = 5;
 
 	spin_lock_init(&mbox->lock);
-	platform_set_drvdata(pdev, mbox);
 
-	ret = mbox_controller_register(&mbox->controller);
+	mbox->irq = platform_get_irq(pdev, 0);
+	if (mbox->irq < 0)
+		return mbox->irq;
+
+	ret = devm_request_irq(dev, mbox->irq, sun6i_msgbox_irq, 0,
+			       dev_name(dev), mbox);
+	if (ret)
+		return ret;
+
+	ret = devm_mbox_controller_register(dev, &mbox->controller);
 	if (ret) {
 		dev_err(dev, "Failed to register controller: %d\n", ret);
-		goto err_disable_unprepare;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_unprepare:
-	clk_disable_unprepare(mbox->clk);
-
-	return ret;
-}
-
-static void sun6i_msgbox_remove(struct platform_device *pdev)
-{
-	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
-
-	mbox_controller_unregister(&mbox->controller);
-	/* See the comment in sun6i_msgbox_probe about the reset line. */
-	clk_disable_unprepare(mbox->clk);
 }
 
 static const struct of_device_id sun6i_msgbox_of_match[] = {
@@ -306,7 +283,6 @@ static struct platform_driver sun6i_msgbox_driver = {
 		.of_match_table = sun6i_msgbox_of_match,
 	},
 	.probe = sun6i_msgbox_probe,
-	.remove = sun6i_msgbox_remove,
 };
 module_platform_driver(sun6i_msgbox_driver);
 
-- 
2.56.1.987.g2ec0ab4260-goog

