Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912500;
	b=EsrOnK7spsemQdWDG6yljKIyeGq5orCndF22fQ3O9xn1L24SCdKnTiOS1IqDFGbyQm6G
	 LLjXubnvbk9jySS6Ulud1iZMgADIZvXg9Kq7dsEuLCfsyxJSWQ/8Dz+JC4AgBJ1WIMv7r
	 neYEB1Rf8jGwd8hkhcxUZDEg2lAiNaEhgWedxC/s2M2b2ogT65xzUFcWDkx9xxNEQuY0b
	 hucRwRR5zRWIMnxWZyXJ/BhfWMHHnsTbHbDbvFgkN9XXow5oPM7lOb1SxWMJTknFoxmyT
	 Xv8gNehFdtaDppIoGYh0GXDL7eAFdVUJxX9Gt/Xh2KeDpw5RVcTixLLMh/NvYUlUQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=55WuaqqZYqO/zI+xS33gcxfPlMejCeZ2wQCRjkitUUM=;
	b=0sT1BhMsf8VH6cSK4HE8dKc3uXU/w5UZvxRGbfyFlNz8kHLY1sIUrbzRUJMioQ3xEKmT
	 TmviD5QuiCPXKPxqb8wSOL/uvk/q3arbGpuFsQHddyMzkhnebmR06Hh2NYveDBp4ty65x
	 xcFCRKJB9mCzvKDq1q06ivmsZQejloy75fHdYV/B7NNAV9XovyevB8MEwaR4q6w8ud/+0
	 uA5v9gRE8zZLV4fnPmqeBbj/6O7ZFGL4r1GG9RFK8E336I5a+RbW9lTLQ1no8FBWb5K22
	 AkP4ZnRkq7M1WWnyUmCdTG1Z3lJ/BhOp1SuxMvnFcJv0Lbv5sasoNXy3hN9Sr3HqJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YSo7J/nM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86300606A689;
	Thu, 10 Dec 2026 14:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSo7J/nM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2CB1F00A14;
	Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912500;
	bh=55WuaqqZYqO/zI+xS33gcxfPlMejCeZ2wQCRjkitUUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YSo7J/nMh/aibzRu2vGMde3ywrDv8qcGKIFaag50FQSM9253EjUl1SWuNA3DS89pj
	 2F+JTJXMxcYdLRRmMMTUXF064Jmt/YcSpOS/gcPtIFgy2kH/UDS8pYBsK9KxcqiVIF
	 kW7etyij5DjVp7LyRokh7WmNotzLEQXYP1LFicNtIOjOJBp1zvhN9ot8KsIAHwZD5l
	 /YV/caaKnsd9akH4IbhMtRLsUxYlXm9Jr4k3+FgAQXsx+im3hZqQXg/Xu0ZZA5rRof
	 7F4axSngXCprWHC7L+dMF5KNAbbGVypmWLULZYdXNFmBhYBecfsEPGeCeuw+L/4h5r
	 A0CfVFCGSjDZg==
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
Subject: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling clock on teardown
Date: Thu, 10 Dec 2026 14:20:28 +0000
Message-ID: <20261210142101.2525555-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210142101.2525555-1-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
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

Retrieve the IRQ via platform_get_irq() and register it with
request_irq() after initialising mbox->controller and mbox->lock, then
explicitly call free_irq() before disabling the clock in both the probe
error path and sun6i_msgbox_remove().

Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
Cc: stable@vger.kernel.org
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Chen-Yu Tsai
 drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
index 1cbc4d478beb..4c5669035420 100644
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
@@ -48,6 +47,7 @@ struct sun6i_msgbox {
 	struct clk *clk;
 	spinlock_t lock;
 	void __iomem *regs;
+	int irq;
 };
 
 static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
@@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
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
@@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
 	spin_lock_init(&mbox->lock);
 	platform_set_drvdata(pdev, mbox);
 
+	mbox->irq = platform_get_irq(pdev, 0);
+	if (mbox->irq < 0) {
+		ret = mbox->irq;
+		goto err_disable_unprepare;
+	}
+
+	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
+	if (ret)
+		goto err_disable_unprepare;
+
 	ret = mbox_controller_register(&mbox->controller);
 	if (ret) {
 		dev_err(dev, "Failed to register controller: %d\n", ret);
-		goto err_disable_unprepare;
+		goto err_free_irq;
 	}
 
 	return 0;
 
+err_free_irq:
+	free_irq(mbox->irq, mbox);
 err_disable_unprepare:
 	clk_disable_unprepare(mbox->clk);
 
@@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
 	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
 
 	mbox_controller_unregister(&mbox->controller);
+	free_irq(mbox->irq, mbox);
 	/* See the comment in sun6i_msgbox_probe about the reset line. */
 	clk_disable_unprepare(mbox->clk);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

