Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420600;
	b=z2ZpjFcqNwTs/cWCpMZNhR4VX4K8LSZITYWrFvb6JgmYeQbVPcwT1THelBdUAKpZOXW3
	 etrTDzdB3Mrnls0lm/w2lOp5CwQg4QxHJ1Z25vSctQZjnI+UnWayapeMO1dHrK6n/x7Eg
	 ONG1aNr3y6xQvDKYyQbwZ/UvUeWdKp44IcWxhtvUl4JIWODSDJad711GQ0Puf2rGob6ZK
	 UAt9whjCocYhl0EHaJ5XW1ejLzWjO/9K1xdNY0HYRpTB0ZM1zcTHe7SbR7bsgmlw3cofw
	 j0MmvfsRo3iP6ESgzHkaOSdspe8YnPYyosj5QPTw2OsKCAZzXIIobYCFCv9ytIYgCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420600;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2i66m2KbY7TFpRoP/dsmIiTq0yTDZt3SHustPCl4MBI=;
	b=CKr60lkDHaCgHo4QdlBkXWw0pzndOJyEb5DGE+EP4BI3wfMU2aoXAAWiE3OWm6FyvaTd
	 G4xPY23zFJKT8gyXsNnq7ex+ViauHUp/ZU9axug5m3v0T1kAwA5n2XmfSjUzk284r2ndO
	 9GTSITXvYbJea7Z81M/KrefJE2Of+Rfxn4kyremcroOt0QM+YbHt5Gom4Kx7gAhm13cP0
	 piSzrYwCA7+OODxZr+ej8a/ZFdxkYgblxkdOVxUAsNGPjLojFEiH63Z0Jdg6uILE7YlKi
	 vTl5D7kMLdYRH+NZhciddvPdGSswwHeEMcduBZJxYNLJq/gdniPGD790zAE4SIXZkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p6/kUwLe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE15C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p6/kUwLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7BA1F01562;
	Wed, 16 Dec 2026 11:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420600;
	bh=2i66m2KbY7TFpRoP/dsmIiTq0yTDZt3SHustPCl4MBI=;
	h=Subject:To:Cc:From:Date;
	b=p6/kUwLe4CbDKf5ZvmN4XvsluGyXjzjglY9ShSJo189Dr0FWzvdeOyWVt3tZz2euf
	 rvnU2vD4JGEaQdu812j2JaEY6m5ZgGN7yuVWCJ+b5NQAQuuvuCuKCyaQG+Ni7pCQPp
	 netdJovxUf0YmaQpUjpuNboRKJ2L9pHJK+rm69YQ=
Subject: FAILED: patch "[PATCH] watchdog: dw_wdt: Guard shared IRQ handler during system" failed to apply to 6.1-stable tree
To: lee@kernel.org,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:47:52 +0100
Message-ID: <2026121652-brim-headpiece-3c9b@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x dbece9ccb781cf8414d41c04046ff3cf367ad5d5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121652-brim-headpiece-3c9b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

