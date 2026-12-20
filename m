Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799037;
	b=X234ls2QvjQe/i5Xk7nypHNkyaChSA1EDt26j/4sOdT9oe1opP8JqyBH0eDLydK2pz0V
	 eAh/tCrwf4rbVbWXYk1ph6UTlQYKt46ynKQgRtjBe5k7VHcPpWgnGtHT2F1YcXe4hIFwa
	 /tKTTXqcd7O3zo1OaUku4D+2P3imjKlXbJ5RYjde011OtjnXOTwOD3wsP/3jQiIsplrY9
	 +kd1A6q8/eO/knf5cc2wPbVgz3JEq3g1l1s4edIjRzfKmCVShKTBnuI7bJDrgalo8c2De
	 +QCe3Y0lFDTFHC0Utpxt2mCYI3CxTtS1G0u9Q16zK5TWGMTIxwaCh3KBbOUJcavxZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FL34SoStyMbX12WUTzS84PVERYj9P4wWGkCoYmJe0WU=;
	b=KF0gunUCvV/4Gu2G+TgQLhKPhIwDAPbEjmi/jZnGk8mEjASWNuimMTq/0P2MH6q+aIq0
	 SYRu4oOzZPAEX0j/9KyXKUiJyeqtNmYV90YiEqk0j4BtPahsm07L+pxaAWR+/q568eKwR
	 +C+KSKJWsG8g0vbDOn6ywba1ssQ/9z4xquJFTo5qmh0ZHCk2Qe+gEY9Y7VYJAJn1yTEGz
	 2PMwUrmRAkn4WoI/4CNkZ3qPgCkKRTK1ArhRx2RwvS3Zd8gEkPOGvAiIR1RCHUc1RuLoP
	 iuyXyK0+wlGUsHflmljy7F7OKkmXy/Goy8vG9/fy+uVzBFo22WfMe+UZRpbhHwy41Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYkisRTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6B8606A335
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYkisRTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9501F000DD;
	Sun, 20 Dec 2026 20:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799037;
	bh=FL34SoStyMbX12WUTzS84PVERYj9P4wWGkCoYmJe0WU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYkisRTi7cJbB585vMaqdY7nKowMvxmdz6jQgoTX/1X5U1w1E8VufB+wUyYKthjzS
	 8fhf3kpxITvXSKvLzbKlgZXtVkbseN19vsKzzj0KujzBF3BsBebo26HcKR8fmDUtua
	 nro8tO/fX91IJm1okfaDSksaNNPmTloK7oBfTRCVNhmncUeg/r/KGoMs2CqmMUCSsD
	 kywsqw6eBHn97D7aoh6F7cghyQ8A0uoC/TgPAY/xKDWOdRu9lgRP4OZlYG/Z7XOQ0+
	 QlpGp+zKb3Q3hwI2UvmVAw8rWsa6AMIUMIwXp3rk3wObfwnGatQprUAHl8T5yCqzgk
	 Pj7QXnF14oUag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] watchdog: orion: arm the pretimeout timer only when a pretimeout is set
Date: Sun, 20 Dec 2026 15:37:14 -0500
Message-ID: <20261220203621.938918-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220203621.938918-1-sashal@kernel.org>
References: <2026122027-scrooge-moustache-2feb@gregkh>
 <20261220203621.938918-1-sashal@kernel.org>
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

[ Upstream commit bfa3d0ae02448aa2b3713c3c7eddf5135fd05f3c ]

On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
ping paths load and enable it whenever the pretimeout interrupt exists,
including when no pretimeout is set. TIMER1 then gets the full timeout
and expires together with the watchdog, so every watchdog reset comes
with a pretimeout notification nobody asked for (with the panic
governor, a panic racing the reset).

On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
and reset output disabled, letting the watchdog expire logged
"watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
In one run the expiry interrupt was lost entirely: the pretimeout
handler acknowledges TIMER1 with a read-modify-write of the
write-0-to-clear status register, which also clears an expiry event
raised in between.

Load and enable TIMER1 only while a pretimeout is set, and disable it
otherwise, using one helper for the ping and both start paths. The start
paths keep enabling TIMER1 in the same TIMER_CTRL write as the watchdog,
so that TIMER1 never counts down while the watchdog is stopped. The
shutdown callback stops the watchdog without the watchdog core's lock,
so serialize the TIMER1 update in ping against stop with a driver lock,
and only enable TIMER1 there while the watchdog is still enabled. A ping
racing with shutdown then cannot restart TIMER1 after the stop.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211221604.263555-3-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 66 ++++++++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 17 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 9663127177250..7e43f73d30ebd 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/spinlock.h>
 #include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
@@ -75,6 +76,8 @@ struct orion_watchdog {
 	unsigned long clk_rate;
 	struct clk *clk;
 	const struct orion_watchdog_data *data;
+	/* Serializes TIMER1 enable updates in ping against stop */
+	spinlock_t lock;
 };
 
 static int orion_wdt_clock_init(struct platform_device *pdev,
@@ -181,15 +184,44 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
+ * otherwise it expires together with the watchdog and reports a
+ * pretimeout that was never asked for. Load its counter if needed and
+ * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
+ */
+static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
+{
+	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
+
+	if (!wdt_dev->pretimeout)
+		return 0;
+
+	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+	       dev->reg + TIMER1_VAL_OFF);
+	return TIMER1_ENABLE_BIT;
+}
+
 static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
 	/* Reload watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
+		/*
+		 * The shutdown callback stops the watchdog without the
+		 * watchdog core's lock, so a ping can race with it. Only
+		 * update TIMER1 while the watchdog is still enabled, so that
+		 * a late ping cannot restart TIMER1 after the stop.
+		 */
+		spin_lock(&dev->lock);
+		if (readl(dev->reg + TIMER_CTRL) & dev->data->wdt_enable_bit)
+			atomic_io_modify(dev->reg + TIMER_CTRL,
+					 TIMER1_ENABLE_BIT,
+					 orion_wdt_load_pretimeout(wdt_dev));
+		spin_unlock(&dev->lock);
+	}
 
 	return 0;
 }
@@ -217,17 +249,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -247,17 +276,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -326,7 +352,9 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 		status |= TIMER1_STATUS_BIT;
 	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	/* Don't leave an expiry or pretimeout event pending */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
@@ -351,7 +379,9 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 		mask |= TIMER1_ENABLE_BIT;
 		status |= TIMER1_STATUS_BIT;
 	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	/* Don't leave an expiry or pretimeout event pending */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
@@ -595,6 +625,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	if (!dev)
 		return -ENOMEM;
 
+	spin_lock_init(&dev->lock);
+
 	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
 	if (!match)
 		/* Default legacy match */
-- 
2.53.0

