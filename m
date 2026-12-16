Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420589;
	b=qPJk4JX2Nsekl0pThGZF74ORhdM0la/oveq+eMhK75hEptldykYpJIOtjAXIm94sSzw4
	 j0Sm2s01/9+ysYWtVIuLgNwFCyiTRTMxaoAzj9pTfR5GI1DgCrBT3Fi6hwny3sIyaVZrH
	 mOiNa5Un0wXkP0rtVKZp6Mfs9zcLDic2G5+fk3WC51L4JuPXwTb3pog0lSj072KGXfeWx
	 tzOKTSstDKkbkA/1MTLOOO9nL4WusSvbypFxpU2eN4cVQpDIS78aX2S0TrKs/Bh+LlkEV
	 NUHO70ipgXGtBt2y1ChPV8RQrmEx5tpGS9jx4FL2uPd850B//mWQ3GJ8U25PrcKvdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420589;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SvChpk9AiUJ+UFll5E73vcK9sZvQpDZT4J6/6LE0IbY=;
	b=nzx5g9UPO5Q0vnC/SB0lbGoKjLgrZp1hcotHO0KAfmIPBxbJnDbZfBFBUeUmtCTojQst
	 QHMU4adEe0Yelzj1e6nn+AjifRnF3uul5COZn2ZpH9ANz/HnZgd45W5qcP6aUz8Q6Iv1Z
	 GKQgkvFa9fb8J6i4Pn8qTYwh2I4XSy1ZAIYn1MhioDQ6S8GX0PtDGXxdNBfvJjQtyR0HX
	 jeU3vVVcdUJiOfLAWFP0ADV7L6Svyfx3LoiAl2VE0Xt/K0Zl8fjxA2om1Iioit72sZnTc
	 159vNP+mr6eY/0VbcX6h2UnuJpvTB1yC5539ZyNwhjWzvCSBvcnFiXZHVe5+kRYPJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRm3WJoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8F0606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QRm3WJoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4B71F00936;
	Wed, 16 Dec 2026 11:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420589;
	bh=SvChpk9AiUJ+UFll5E73vcK9sZvQpDZT4J6/6LE0IbY=;
	h=Subject:To:Cc:From:Date;
	b=QRm3WJoPGyMCkZQglN4C5V7f9v+kKKjBJ9be9NSlfThZrpbPHVo2i0dz5I/JfhbP2
	 Xpg8Azffo7ZeCeTWwx9e9I3vzYjzP5vE7+N2vd5YJvEbUIeAxeOsKzNqe7o22CNNEO
	 JQyFQFYDCWq/VJ86TmMq0isi/On6nN28qJhHC4Co=
Subject: FAILED: patch "[PATCH] watchdog: dw_wdt: Guard shared IRQ handler during system" failed to apply to 7.3-stable tree
To: lee@kernel.org,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:47:49 +0100
Message-ID: <2026121649-science-parabola-f047@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x dbece9ccb781cf8414d41c04046ff3cf367ad5d5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121649-science-parabola-f047@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From dbece9ccb781cf8414d41c04046ff3cf367ad5d5 Mon Sep 17 00:00:00 2001
From: Lee Jones <lee@kernel.org>
Date: Thu, 10 Dec 2026 11:30:23 +0000
Subject: [PATCH] watchdog: dw_wdt: Guard shared IRQ handler during system
 suspend and resume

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

diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index b9a34857810b..cca2415315a6 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -89,6 +89,8 @@ struct dw_wdt {
 	struct dw_wdt_timeout	timeouts[DW_WDT_NUM_TOPS];
 	struct watchdog_device	wdd;
 	struct reset_control	*rst;
+	int			irq;
+	bool			suspended;
 	/* Save/restore */
 	u32			control;
 	u32			timeout;
@@ -363,6 +365,12 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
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
@@ -384,9 +392,17 @@ static int dw_wdt_suspend(struct device *dev)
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
@@ -416,6 +432,12 @@ static int dw_wdt_resume(struct device *dev)
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+	/* Pairs with rmb() in dw_wdt_irq() to order MMIO before suspended. */
+	mb();
+	WRITE_ONCE(dw_wdt->suspended, false);
+
 	return 0;
 
 unprepare_pclk:
@@ -619,7 +641,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 */
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret > 0) {
-		ret = devm_request_irq(dev, ret, dw_wdt_irq,
+		dw_wdt->irq = ret;
+		ret = devm_request_irq(dev, dw_wdt->irq, dw_wdt_irq,
 				       IRQF_SHARED | IRQF_TRIGGER_RISING,
 				       pdev->name, dw_wdt);
 		if (ret)

