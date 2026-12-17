Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524693;
	b=PPPyFos0+89GOzYZIF3QKyIEPL4dGLKdrdwkN9ZsMADp4HWfB5Q2uOcv9tVTrZjMtpTD
	 7fyRBsXzewubx0PDmBz3rbiOH6aKS1uEKNw8Jkn7TgPjvw90ndVk3lAhL+kpL/eR2ueel
	 NtxJgehD8IPRLYnWBvJD28cE6ySAbfsCqY9irCWIRcEWfKxhdj6YxxsYG0+I8DzXcsBU3
	 dgXbDDhka/ZxreuZUd923adMAB1Yye+z0Vx2rsqu9I6WsfO6ZbOuLGOzs6QSElHi6Y9fF
	 q0dyIyIldDd6bwTb6vAa9WYoLyJZ6umD98RxteQytFJ6F/pOKtrRnxKxXihOY8EZKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YNcuPdS9HvziFFZiD9JttIXk/0WCFF97JYuLEBCHZQM=;
	b=wPOBonJd+e9TWb1v9S/OcYFypD7UVhp6u4+dTQIkDjaGYrcjCA6L2yXSCveyD6hcaoru
	 JzM30H8r6wJyKBK9H3O5m+Pc83+JFc+lEem/E7wY1t/Auj6ZhOB6nmcRKcji5OOScRLrr
	 pzsOeKlXxd4zK0gbYX45q/IEcaQ5Qq2cvtxgd7sfB7TJj7P+BGoEl2mXvsnNGrs5A/vLY
	 R/ykoAvuHrSy7oD+E06Fu+kUK59XZPebqnGVuD+fDx8hGEou29CQl0cNk/bVVkOUAM2GX
	 hTpYgo5p0TFTjHSzUvNNK0QOXj7ob4RUeWYOPAO8+IHDFLT0b0hbaxeWZrFvvTPXHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyiYD3Ng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD08606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyiYD3Ng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A811F008B5;
	Thu, 17 Dec 2026 16:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524693;
	bh=YNcuPdS9HvziFFZiD9JttIXk/0WCFF97JYuLEBCHZQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dyiYD3NgJc/80RiClEozavZlqiu5Y0eocp8FOds2xTJWtB2bv989hYy5W6CnHordp
	 NS0pF5oNEPoxipa0ExxBI2xx088JgQJnrI3Kr5uhdTp2j1yI40X9hbEyWH3eM/uQMr
	 z6FAmkpUsyjBoJXGwplr1D3UP4rtruiz2aQjbbUu8CI8SKLs+GomZw8OjolFC64/DK
	 lBL9sfIe96pktYvy7agFGIguzYTBkB/YJEZieY3Q6oJnWw8z+QFh7v+HfQ75mawy81
	 HKA+Jg0lGe+0Hk1nCLHoZfpBejQqkeiRL1wrcQt/1z3lzYrdzpQCHCDOfe+RIWNJ47
	 lBPpXS89GDtbA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 17 Dec 2026 11:24:50 -0500
Message-ID: <20261217162435.3318288-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217162435.3318288-1-sashal@kernel.org>
References: <2026121649-science-parabola-f047@gregkh>
 <20261217162435.3318288-1-sashal@kernel.org>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit dbece9ccb781cf8414d41c04046ff3cf367ad5d5 ]

dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
reset and disables the clocks during normal dpm_suspend() before
suspend_device_irqs() runs (and resume_device_irqs() runs before
dw_wdt_resume() re-enables them), a shared interrupt firing in either
window causes an unclocked register read while the watchdog is in reset.

Track suspended state with WRITE_ONCE()/READ_ONCE() and full I/O-capable
barriers (mb()/rmb()) so the posted MMIO read-back flush in
dw_wdt_resume() and the status register read in dw_wdt_irq() are ordered
portably across weakly-ordered architectures such as RISC-V, and
synchronise with any in-flight IRQ handler via synchronize_irq() before
asserting reset and gating clocks in dw_wdt_suspend().

Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
Cc: stable@vger.kernel.org # 6737912c236a, 7985dcee602d, 050604ae00f1
Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261210113032.2108990-1-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/dw_wdt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 16dd8d272ee33..b0b8f8c8f8f9a 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -88,6 +88,8 @@ struct dw_wdt {
 	struct dw_wdt_timeout	timeouts[DW_WDT_NUM_TOPS];
 	struct watchdog_device	wdd;
 	struct reset_control	*rst;
+	int			irq;
+	bool			suspended;
 	/* Save/restore */
 	u32			control;
 	u32			timeout;
@@ -362,6 +364,12 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 	struct dw_wdt *dw_wdt = devid;
 	u32 val;
 
+	if (READ_ONCE(dw_wdt->suspended))
+		return IRQ_NONE;
+
+	/* Pairs with mb() in dw_wdt_resume() before accessing MMIO registers. */
+	rmb();
+
 	/*
 	 * We don't clear the IRQ status. It's supposed to be done by the
 	 * following ping operations.
@@ -383,9 +391,17 @@ static int dw_wdt_suspend(struct device *dev)
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	WRITE_ONCE(dw_wdt->suspended, true);
+	if (dw_wdt->irq > 0)
+		synchronize_irq(dw_wdt->irq);
+
 	err = reset_control_assert(dw_wdt->rst);
-	if (err)
+	if (err) {
+		/* Pairs with rmb() in dw_wdt_irq(). */
+		mb();
+		WRITE_ONCE(dw_wdt->suspended, false);
 		return err;
+	}
 
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
@@ -415,6 +431,12 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+	/* Pairs with rmb() in dw_wdt_irq() to order MMIO before suspended. */
+	mb();
+	WRITE_ONCE(dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -618,7 +640,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 */
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret > 0) {
-		ret = devm_request_irq(dev, ret, dw_wdt_irq,
+		dw_wdt->irq = ret;
+		ret = devm_request_irq(dev, dw_wdt->irq, dw_wdt_irq,
 				       IRQF_SHARED | IRQF_TRIGGER_RISING,
 				       pdev->name, dw_wdt);
 		if (ret)
-- 
2.53.0

