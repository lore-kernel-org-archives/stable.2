Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525500;
	b=FRaWD/bpbrRvgsTEFhjB+JBi9nt48MXNfAt98twL+ftXOl50wndd3ixAFGCvp2bK6bwc
	 LSiZdO9xyicG5rGzUSvOgEjCi/Twv7wOw6qdjg7isCTXu+DNZfc03VYcmsYpdfMBuW3rR
	 Cr54UFT24/yBDcT7b/rY3GhCKj8EaQsLyiLWwx4EcbNjxbXnIwU6vwwIuyTBoFrObERHU
	 xzM8DccnQRO/OUM9mVkIjAZQYqRi4X3DPiGC8z0vjg5Dgtn4wX43m6WWzKcFvVJ4Afk/v
	 pvPt0A3wYbW0L3+5OK9eErnEeH886S0X2MixT6GCTAfjMa3IPtx10X5iPTFjKP2he3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=875OZi76UGzsH33D8pVjgDc+4rTYAmoh/Xa30b/EFO0=;
	b=vBRuJwM3Qq6AI6kUBRjf3aK05rGkoztI3qggrffS1/JWZpMdDE7mmF6jQEplq7vRxIQs
	 oV2nj2xLihPO8TrFptsARrVVVisLitSxVrOPibqg6AKunLnH5l0fxU1TmvyG2DpZUw0Ny
	 2ykGZlxsnydbFTOnROcBQqLkKPBLAj9Kh/aW9qQGAzw4FMckbF335jDJ/Wg8DWZhJ4tzZ
	 Gc4thAv8m6jSFlLu8BHc8J3/ql+8k4eLswdpO21zOMhrp/5NByxdAG6MPp4ZdbVyRxRmz
	 aJJmHYCVItNXoDqiFlDYAAtsWN273TzRWG4XB1s9aPBdTxIlfrxfM9g0wBbiBDq9LsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKy1HuQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FC9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKy1HuQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B681F000DB;
	Thu, 17 Dec 2026 16:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525499;
	bh=875OZi76UGzsH33D8pVjgDc+4rTYAmoh/Xa30b/EFO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKy1HuQ4g7E4pK0sh4y9U/L6W3+nVkwM8UltWjzqjzKaVXthnNMZWsw7YtQhBmJp3
	 MdVzm+qUp3DWRkFdyTm1kvUR2NKfvDdyCnBYZptMEJXjgMvsu7ww4dQnh3q/HXId8N
	 CV/fKbXDUaBx/TfouAUx+5LkF11jH6e04pEmofJUG1ZbSbo5Vyd6UH5ZbEugUzC2D5
	 uHGvc1HlJcX1BtVrs6p2lCNkDgIIWsKsTBKWiL//rv4Tjd8t/8DwgoPfg1K55fDPZl
	 FM/c0+u+pvWmIxovqrfZh7ZyIfj2GKR8jYITt1g+gTIENo+vV1bArUgEmddg9eOdJ2
	 PBvfd7KT1gBEw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 17 Dec 2026 11:38:17 -0500
Message-ID: <20261217163805.3326674-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217163805.3326674-1-sashal@kernel.org>
References: <2026121651-ninetieth-attractor-fb86@gregkh>
 <20261217163805.3326674-1-sashal@kernel.org>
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
index 37468348da1fd..f588f6d05ca6b 100644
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

