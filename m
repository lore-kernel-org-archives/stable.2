Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524968;
	b=Z4kw+VyjQPRPJLGn1fTr9h7wVnv8eA3tEiifxec93IVM6TQfcPmwt1hxgr3TcPu0EUSV
	 azslHRZKERwMd6XVtXvHzsn3RhXYMrgyEG1hRxkGw/p+gKdhNwwpa08cl1tEVbefS4Xnf
	 BGWQ3EqpY/dMKy7ZC484Fhtij5El1EJABnvCg7FGhcZuBoT/Xt6WCqzlVe8VoRPjhbenh
	 g/HAbmPvjOkZhqDCYospK16kDoJ7sMcOIxaTAH5t0L//jE7Ddlo9xZncwmenspx6wwpAR
	 Hvamjd0nd9EX1sZzRVbGCj2rtNSUuUs4Yrq5pfVv1VR1FG5GfoqoIFqD450IHVtGsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7Ac/6c/yZ76H2BcJvofhJefDO8zQwKEFspSdk0JTpFs=;
	b=sEHjNUn5V/Q6d7mn7vSevgMvuBG3cBt2KI9n4oldf5fRHk+KpBRbae5eNQhFJyZY9sEh
	 SBgBUKQvQ/SeuibMkolfIO/lG94Qol4yno0A+jUOQIJpAq0rBk4D+Kqjm6rdb0ezKaM80
	 O+beNAOfwV8qcjM3MCeSmA2XMUuqp078iypF8o/Ip9jCaINfUpABuFmNgebtuznv3Y3u1
	 aseQIdQ5NkCUJSJKJOemJXI7NWQkroufdLyU1Mi7eLaPyH5tr8+evVQwhJk9BISFxrFne
	 DUA4PLrHtFLWKyiljvSrWplqeHKxq+u5w31KeEqxhE9OINkHVLUseMca8WRx3hGilfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkHHIM5T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44831606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkHHIM5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD211F000DA;
	Thu, 17 Dec 2026 16:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524967;
	bh=7Ac/6c/yZ76H2BcJvofhJefDO8zQwKEFspSdk0JTpFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkHHIM5TBwxTCPpVUYzEzpbnlv0qz1GadT6JZDq4czor0ulELsaobTO3lV48xm581
	 yztyr7KKx5Gv5estu6MT+XNXifpbNWFRC2TSGtUgBts7NEn/K7vMOp/DW51bhOh2jx
	 II8FT/ozdivp3c5091Mz/FCoO0NptznOjOSCYRMJkMVfdmqDFSW0XTW8JwfVGn7Hqp
	 E2T1b4YPqpQnBFqlePmbUKhFiQ+aNXfewA+tSY8braNoRBktQzU3GbdN3Jd7MvijTo
	 FwAFkOri+tHQOmRmLtcGY1udcao2sZt3rNb484AXZZhORGUbTy7UOdBX7lUAweFta9
	 vJzQxtmmTvRuA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
Date: Thu, 17 Dec 2026 11:29:25 -0500
Message-ID: <20261217162911.3322276-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217162911.3322276-1-sashal@kernel.org>
References: <2026121650-engaged-impure-2dd5@gregkh>
 <20261217162911.3322276-1-sashal@kernel.org>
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
index deb084eaabd9b..acf3f5b5866ed 100644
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

