Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798322;
	b=4nHvBq2HTZPYFjZtAJSEt9KXmcqGr0MoavBN0Fja2ov7XDQwTQ8/a6lC2Wy8FDUtWQFQ
	 Q/5h1S53CIg/Rl1jTdNxg3AOBNf2U6bYdVrEWxNMFiiJfpzSC1NuVZ5Mq9FG69PGVm19F
	 SSs19AoyWxSHRUMCocX01iXh0iB543Y+6YqtVqK7bYCa+tUhRqcNcKvyohqc2dmT6YVXM
	 xJL9/m6WPH8T5aPexbCUfkHGGFyhMPa7szxP5/rWw5CiuAvcAIDSbkHWfdT0WRXjlPJwK
	 l4ihgbK7qHjjWJzciDzkQcvRJCQVyxQsPm9YUyfMaYwoh96CIL4TFM+2CAqMFDb1FRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qve6wtgiDT+hTvBq1oFNn6PoJ8QfvqgjUveVoPznfUI=;
	b=gkiRo4eXv2D8fO0LARaWsq0bIm/kR52uN1fmTn5ZdhlPQ1wa51KTXYq0magEIWdBCnXC
	 OdH1Kgm5ouFSsIuzMaacYm6z4OCDL8giAAWgSagXz2wpri3QaTAFvbO+ZbqTQVMi76m3+
	 471mXjBKg4LZFoNuTZhY5ij46ofcnBfFfrXvh4V+W1GhcRWDmeV9VEOQ+A+8UefzRXBvN
	 3KmwMR1QSF0QlB26YTjHTjzIeBLlng2FNLO2rzvgZRSiAJP/Vq0xEmAUIDzkVg1qjNQxA
	 hASKqJslwz7Xh1kF1zXmXVWmFgGU9c5xH2la48mcAoKBr4g/ZolXIOdMRrnYJ7dyQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrX44T86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA555606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrX44T86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E9911F000DA;
	Sun, 20 Dec 2026 20:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798321;
	bh=Qve6wtgiDT+hTvBq1oFNn6PoJ8QfvqgjUveVoPznfUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KrX44T86+5WvpBPrQk1SWQX/pJ3fw1O+a1nk+fcZcBbqpQl92tynxPPa6IhrRrm//
	 gl2cnNklDHImTprHoiz/aLFuWCfonIVqpT//ZUhVhAGl2FgbMNeAgT/odsuD8zU8Su
	 ZGpjMJFEv1jXV241+Dkvk8WxgkZMdyVQtDFJ1fnDWsykOkE6H+65+JZc8oPl3G9Aae
	 9KroJ/CEkcPfuI9mLOXgsV0uBVBfypiwFYrQqUZEbnQMSLNjWEVTYhHnU7Fxir7kYl
	 N5i575RCKXEJxZ0VmqHqXt+kl9m8FQ3GsSZjvXqnhp0Zu+s53mFws7Cx2IMGXg6g7s
	 ErVv8kMo/ZKjg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] watchdog: orion: clear pending timer events when stopping on Armada
Date: Sun, 20 Dec 2026 15:25:19 -0500
Message-ID: <20261220202455.918570-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220202455.918570-1-sashal@kernel.org>
References: <2026122001-degrease-sulfite-aad6@gregkh>
 <20261220202455.918570-1-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 196df36d1e82c408dc1c2783bac2a2d9f9b8800c ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 45 +++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 9877fcba6f146..4b3208f60446a 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -306,7 +306,7 @@ static int orion_stop(struct watchdog_device *wdt_dev)
 static int armada375_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	atomic_io_modify(dev->rstout_mask, dev->data->rstout_mask_bit,
@@ -317,17 +317,23 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 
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
@@ -336,10 +342,16 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 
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
 
@@ -572,7 +584,7 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	struct orion_watchdog *dev;
 	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
-	int ret, irq;
+	int ret, irq, pre_irq;
 
 	dev = devm_kzalloc(&pdev->dev, sizeof(struct orion_watchdog),
 			   GFP_KERNEL);
@@ -609,6 +621,18 @@ static int orion_wdt_probe(struct platform_device *pdev)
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
@@ -639,15 +663,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 		}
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
 		if (ret < 0) {
 			dev_err(&pdev->dev, "failed to request IRQ\n");
-- 
2.53.0

