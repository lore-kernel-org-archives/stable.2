Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525761;
	b=om1DAONK2KhbZa4QOfHP5dgmGTY73xteR7iOQMullCGyPTTBQ/Ud+wmyJVxbqDZhZmfa
	 x3Qd6VIGvgJJ3R/nGtSdHXmMDtjLWf7hWgBnNM4ElOV9vlthv0viVXMZ06WRc+k4AZtbC
	 X5o6laMw0NxXWn981OkgTdCUy3jkqQe4iIUEkaITR2Eg0oU7izpy8hbdlpgiIzJe0C9PN
	 3Qp1nRgAKWEzeU9XuWGHLhojeWiAsrxdrQATAoEXkz7cXgXCdUOeXNaQLkoEOpV9JM0tA
	 saLl2g4waT+5aeikHZ4q7IP89LmJku6c9kZUm1TP3kjF+5XK/GXTJ0cT2le3WNEK8qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525761;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mj0YqX/2uec23cqi/TCm8+oZ4BA5DojQennSRzyQOL4=;
	b=U9iZNzV7BE6g2tUyP5ETQD0FM0Cvlihpf0vKcq8tqrEPneGneh5XgaJCF9l/3mM/jgM8
	 3L2sIgw7MgTYlzA7Ux9dZR3sXe41BJ9y2YP84xZhmmMHM+HdKhsqCJuFnnFjjpb54qPnH
	 P7n/qHvNyBfvcB8KCqKoaorzYVAAzU27DculhHJZVrQOq377O+Zn77xayIhtJ2dI34YQN
	 PshLl6DIoI+8b6vvMWaGPLQ9ul0rheoYPELS6Fs2PPZ7vUSQYVljAynx6jaWPCxigoppn
	 Ax2B95tMf7//lk+HopbSXJGrVyBXgaEr+QHpPtaI5LlLAcI6WtkqTLUixEV5HLKV3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcolz9vK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1634606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcolz9vK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A8C1F000DC;
	Thu, 17 Dec 2026 16:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525760;
	bh=mj0YqX/2uec23cqi/TCm8+oZ4BA5DojQennSRzyQOL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fcolz9vK6kiLfOxw4xxMS1xygWO1aNTDs3+qnpJUyuqu4120Z0KWLRV8fZ0QZNLSp
	 6aqYB+javuzdtexBsrgQOdgt6Nc5+fElkHv74ayARISjLfTDfV0X8c3fItgUZ9+AUm
	 upUV8huZxfuQ7zF3ivO8yGTw0QmLsCvY9m8P3wwSczoIgfc1mhWDc3S7vX9GVi6CCn
	 HJk8B1B0Ucw4GMcSJ/7HAslBWdnO4T6wkGP2FC49rZZnbQOSZVCI0Fj2MkALjvVTfi
	 lpQaekhmmJQRFFF9Ye1XI781ZrOHN6cPXW0DTdbPY0o2DVYBA/dnoCrq8+gIlIiTgw
	 p6ppj8Btoe+pA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 17 Dec 2026 11:42:38 -0500
Message-ID: <20261217164224.3333307-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217164224.3333307-1-sashal@kernel.org>
References: <2026121652-brim-headpiece-3c9b@gregkh>
 <20261217164224.3333307-1-sashal@kernel.org>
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
index 92e1eee6b803b..bdfec1a65be7b 100644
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
@@ -632,7 +654,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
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

