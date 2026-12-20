Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785396;
	b=pD2V9FOyJPYJCsFyrWCZ2RJKQGkonUoFUNmmLTaSqJ3o1zMkZfs1H2F/JH9rZOwdmpb3
	 v6ki4FIQs+YkSAmtKAhgVU4N1Aw13s8nX9G10xH2yanZuP35sAsAFP1jNLhU1pVKdgDIQ
	 of4E9zEnJc84Bu4T9p4VL+iEw5IRaBDogTl7DKP2AYc80pV0M+STA/olWDeviAvxA3LF/
	 fgLdF/M+iFm/rHDU9rxX6JGqsc7POqCJF7nL3CzROMFmsnwIwgZxt9Zqn4qbkzIu5+s28
	 U5r19jQJjxPsKrhMQLXUQOHK5yP6GkRCfWuleD66UM9A07IuSLXc9JeCA9afCTZRnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785396;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wba50gNlwKyaOJLAlYbI6amv0A6q87pJ/vHoNkJrIRo=;
	b=bVoBzxN7SGl/B+gJWSkEawMEJAD8vK3Qrdwsp7J6A8idVjbBFQQF9mx5JOLZNA2dAwTI
	 xnsm+mkMj4/SK6fwW7rm26Vf8IH+b/ayf/aYAxgwrnMwfuGbgbE0b9JQcVeAmMaro46A9
	 yKdV48VOuEpP/seLA1WaXpqkeQ7mswIDc9Dz6xyOcErDPDikK24fCAWr+OM8SIB6sZi3D
	 NJYbNhSfS0RK83Z82XohoQTv1s6rbweQ/YEFIxsWwgoKC2YRQCIZJt2C2mYsJ1185aEfc
	 fireKkBPEgtaZRfT7sDCL5+gdW72CQylhDqJJazqFeo8Tgz+7AXcVm05Behy9wNtQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yKJOuiut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B15F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yKJOuiut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB691F000D9;
	Sun, 20 Dec 2026 16:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785396;
	bh=Wba50gNlwKyaOJLAlYbI6amv0A6q87pJ/vHoNkJrIRo=;
	h=Subject:To:Cc:From:Date;
	b=yKJOuiuteFmS+QJHPKYjGtmf7lQO9GpyTFzm9w9kN8RlNgrynovbxCGVkb9oA2jX9
	 1flSC2o3U4d7g1+stQlNEfelFC8xmhf4p5/MORcK1ViFUSXJje/573nU/QACfIQXOt
	 +AQ4vkG8jaNbiCHQrnMMJdgfHi8kkNHFHBU3ZH5w=
Subject: FAILED: patch "[PATCH] watchdog: orion: clear pending timer events when stopping on" failed to apply to 6.6-stable tree
To: rosenp@gmail.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:42:01 +0100
Message-ID: <2026122001-degrease-sulfite-aad6@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 196df36d1e82c408dc1c2783bac2a2d9f9b8800c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122001-degrease-sulfite-aad6@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 196df36d1e82c408dc1c2783bac2a2d9f9b8800c Mon Sep 17 00:00:00 2001
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 11 Dec 2026 14:16:00 -0800
Subject: [PATCH] watchdog: orion: clear pending timer events when stopping on
 Armada

On Armada SoCs the expiry and pretimeout interrupts are driven by the
WDT expired and TIMER1 bits of the timer events status register, and
nothing clears them while the watchdog is stopped. Probe stops a
watchdog that is not running and then requests both interrupts, so a
pending event left behind by an earlier user is delivered right away:
the expiry handler panics the machine, and the pretimeout handler
reports a pretimeout for a watchdog that is not even registered yet.

Seen on a Linksys WRT3200ACM (Armada 385) by letting the watchdog
count down with reset output disabled, then loading the driver: the
expiry interrupt fired during probe and the board rebooted from the
panic. With a pending TIMER1 event, probe logged "watchdog0: pretimeout
event".

Clear both bits in the Armada stop paths, so a stopped watchdog never
has an event pending and the interrupts are requested without one.
Only clear the TIMER1 bit when the pretimeout interrupt is in use, as is
already done for the TIMER1 enable bit.

The stop paths disable TIMER1 only when WDIOF_PRETIMEOUT is set, but
probe set it after stopping the watchdog, so a TIMER1 left running was
not stopped and could raise a new event after its status was cleared.
Look up the pretimeout interrupt before stopping the watchdog, and still
request it afterwards.

Fixes: 463f96e0cdac ("watchdog: orion: Add support for Armada 370 and Armada XP SoC")
Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211221604.263555-2-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 83a24f58011e..1f95b5c6765e 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -295,7 +295,7 @@ static int orion_stop(struct watchdog_device *wdt_dev)
 static int armada375_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	atomic_io_modify(dev->rstout_mask, dev->data->rstout_mask_bit,
@@ -306,17 +306,23 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
 static int armada370_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	reg = readl(dev->rstout);
@@ -325,10 +331,16 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
@@ -560,7 +572,7 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	struct orion_watchdog *dev;
 	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
-	int ret, irq;
+	int ret, irq, pre_irq;
 
 	dev = devm_kzalloc_obj(&pdev->dev, struct orion_watchdog);
 	if (!dev)
@@ -596,6 +608,18 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, &dev->wdt);
 	watchdog_set_drvdata(&dev->wdt, dev);
 
+	/*
+	 * Optional 2nd interrupt for pretimeout. Look it up before stopping
+	 * the watchdog, so that the stop also stops TIMER1.
+	 */
+	pre_irq = platform_get_irq_optional(pdev, 1);
+	if (pre_irq < 0 && pre_irq != -ENXIO) {
+		ret = pre_irq;
+		goto disable_clk;
+	}
+	if (pre_irq > 0)
+		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
+
 	/*
 	 * Let's make sure the watchdog is fully stopped, unless it's
 	 * explicitly enabled. This may be the case if the module was
@@ -624,15 +648,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 			goto disable_clk;
 	}
 
-	/* Optional 2nd interrupt for pretimeout */
-	irq = platform_get_irq_optional(pdev, 1);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
-	if (irq > 0) {
-		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
-		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
+	if (pre_irq > 0) {
+		ret = devm_request_irq(&pdev->dev, pre_irq, orion_wdt_pre_irq,
 				       0, pdev->name, dev);
 		if (ret < 0)
 			goto disable_clk;

