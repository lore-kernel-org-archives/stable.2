Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797800654;
	b=gtbflQ6nCXk9XHPHhUcZxN4HhEWSBhY4fxUoNFMZet/ROC9GwRYbrli/a1Zthq8iQbww
	 dWP0KVJIb1JBCtVBZ+0s8iRJrtlHIYctEHhwZOQINjp11jWt0MbUjpvrCwJBtV1LX1X1t
	 42F41E+jfqgtxIGlmOclsZIJ1cS2Nat319Xn/rf+nrlJ2OyGtrCh0WkiK2eI4+L+yi8a5
	 CsEHQ1TBkUnpR6+FZw6b69Fg4bPVhqMyWxaiUIntnJ/5bU4NcWZLO95+ZNVv/2Tatuv8r
	 YLowqTXTzjrGaH3l/8RN1lq+PNVZCbxg8j7+iISp7MAHF+JA7N/r+TrquHsQX6WSM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ap2qo5RlLvYrM5nZkS81+00iHw+bTiUbnWXyXYVMM6s=;
	b=4NXQmLiBeXU/KzfhOUrv4QyUira3OUuVkEcueTZRvptGW7+VWTPzQjDcIWaCh9ew3i2M
	 SSYL09BqHTk82po33/zPHPqRQqU7k0JI546DaDLolalJR0oS4Fe8aFx4I+k8+he6FYLn9
	 spEkgLYWUrw7lARk8psBVw902HwWRYO0ivnLz/cJAmJSsKuM9SM9mz2vMNSXIWrmEPDtA
	 vpNMP6mfnrZHsBj8/3KVF0w1daiM5ITzIMYeCAcuM8l6adT8J1Z82nJdxxyw98gh1TQAt
	 DdhKABt+ZpHbVuLpC3oSixzOpDAtmILxEuceh/GH4MAr++HOfhWDwylu6re/YGzEGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ninj+87v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF63606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 21:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ninj+87v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A831F000D9;
	Sun, 20 Dec 2026 21:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797800653;
	bh=ap2qo5RlLvYrM5nZkS81+00iHw+bTiUbnWXyXYVMM6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ninj+87v88kKqfTdv1faJn45XKn7kPtroETuq2b7WrmXp6LmPJp0fYUchdvIdPeTy
	 0fr5dJchPAoxVTDlYp0DlGPx+ojp+bazIZV1HXqPyQ52bZfwNsF2gf4tDhYWxePUib
	 Jw0B/yPL9BYkpPC0A2WZhxFdRViEst5mTfmaGV4FpwdGn84+sMrdQvftRuqmo5sjiG
	 uwTH1tQ33CpdeMI4ahgVmzoob602kQbv0C7ACVTKSeSgkYPwsHGzHUp6ZOarQEdX+c
	 alEKSCW0QPo17tbJxS8G+qXsBU9oyIf5XNa6PWWH5pnVqne49kyA6vcMNfRZ8+OTFJ
	 Rdg4xf70XoS2g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] watchdog: orion: arm the pretimeout timer only when a pretimeout is set
Date: Sun, 20 Dec 2026 16:04:12 -0500
Message-ID: <20261220204922.997072-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122028-entertain-gumdrop-78a8@gregkh>
References: <2026122028-entertain-gumdrop-78a8@gregkh>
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
[ sashal: Adjusted context because armada370_start() lacked the upstream pretimeout counter load. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 63 ++++++++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 14 deletions(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 25a983b2482b0..844994e9f1ddd 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/spinlock.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
 #define ORION_RSTOUT_MASK_OFFSET	0x20108
@@ -74,6 +75,8 @@ struct orion_watchdog {
 	unsigned long clk_rate;
 	struct clk *clk;
 	const struct orion_watchdog_data *data;
+	/* Serializes TIMER1 enable updates in ping against stop */
+	spinlock_t lock;
 };
 
 static int orion_wdt_clock_init(struct platform_device *pdev,
@@ -180,15 +183,44 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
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
@@ -216,17 +248,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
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
@@ -246,14 +275,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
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
@@ -319,7 +348,9 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 	mask = dev->data->wdt_enable_bit;
 	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
 		mask |= TIMER1_ENABLE_BIT;
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	return 0;
 }
@@ -338,7 +369,9 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 	mask = dev->data->wdt_enable_bit;
 	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
 		mask |= TIMER1_ENABLE_BIT;
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
 
 	return 0;
 }
@@ -579,6 +612,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	if (!dev)
 		return -ENOMEM;
 
+	spin_lock_init(&dev->lock);
+
 	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
 	if (!match)
 		/* Default legacy match */
-- 
2.53.0

