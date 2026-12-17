Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525221;
	b=lfVEbsrqVfN7nV3eoXrSWWgnDEopgFLuC3U9Adp8ddy8LefG+wJhf7NOvfKOZJZrhrIu
	 dlGPKuQ80aHsIh36nB7IncBrrH7h4A11iQHkuAhL2xx2a3fMjm5gaWUH+9vxVffYol1wL
	 fs5V+EFtMpDvUqz3WOZUm07JjDSvtKo20Uz+7Xy8KRyOC07IA8oh6V7PEgsRX/cb/eu+J
	 Rs1HHRZtq8xplFCch6SUvnPYdhE5mZZgcGfftz8qOBvmd6Iaz3HigoeZuHJtZ7SbLq3qX
	 KQhdE+eE/TXK4Rn5gs8n8H6UK3KQAfXlk3ssbGRg4+fQm9BDodUfd7/LU5XZRH50wpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=875OZi76UGzsH33D8pVjgDc+4rTYAmoh/Xa30b/EFO0=;
	b=YH5id2EnlxWcUFeYq6ZGK3O9pYhi90asT55wA+2iCD0mDj5vpwQXBkWmr+G32E376oVV
	 /7CfGWCjtlMLWWcBLhBVjhFuK4qSS8+/Gr+qXe2SMB/MF02FGwGP1vI46/L2AiZx1R2m7
	 uph+b43Uu8+agnkDjWX/k6zf/P2pg2EYpHPD4SdH4ekopeEjWtBwmiE/67PJAVyb4XKgh
	 u7Bn3xhEdccuRKe66GNKEgXEOS/4xSX/EtuaXsZhRSFjiK9Oem69l6DSedov5ZBqTfSGy
	 zK/Wl0TagKNr1FDSfhJ31uzQxTBn8nRAzkxxJP7SoVCWO0n0EOEUleQ9JD2uy+TlApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkFX8mbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0128606A339
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkFX8mbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64EA1F00AEC;
	Thu, 17 Dec 2026 16:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525221;
	bh=875OZi76UGzsH33D8pVjgDc+4rTYAmoh/Xa30b/EFO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QkFX8mbunfPoSrzw8+hOW1nYUuMUPT06wUdaxXhRgaQj05bb7fwtusnVvsSd8R9BC
	 8mEbFqNzvRGO8J8djCJDrU5rakNztGNZcFatj/eqR3FnXduYivXhmLQfhVGl/lWkGh
	 fY0AF9ZJryebYlQWkBrsMNaGN05OJYvZgU8jv6J8nHd6Ceds/OK7RKycyIQfo4jrS8
	 i90Hq/CaGL4DM9gBmTDi0ardpD98LjhoHo7bhc/mzi14ArAwTFUFPgsCu9aF97gFlV
	 iGt8TtGXoFny/JQP4GR/8ZEM3bwy/12jFZoa4wjevUY+vS2C0+/lkTjdAjACa5dBxq
	 O0+iIBsubameg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 17 Dec 2026 11:33:38 -0500
Message-ID: <20261217163325.3324486-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217163325.3324486-1-sashal@kernel.org>
References: <2026121650-labored-cuddly-3ea4@gregkh>
 <20261217163325.3324486-1-sashal@kernel.org>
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

