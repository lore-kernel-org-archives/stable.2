Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797494;
	b=5MkPAsdW5bRhjDFTkkyOI0egS5xcJ+OQTfjbE+HbYqegteZeNjcRC/9as+FLUTwcTPJW
	 bcPepDccobiTN6YPGj3V7OxKzIdq4X7HxzlYpBfnuOVnDQS0BEbGYg7Wk6V5hd2axRwpr
	 yQyTVDnTQ9gFniiCqKdxFRA697BU0idde8ZGENygQISdC9pYfbG653LEKCmzaoPS+weWW
	 gFqvfalgbiY0Qh8GgQJ3RuUeDyoA2SCIU8CkAkkQIFuoHkMx1s289rnHyhqEF16yTdBYO
	 C4TdHdwycJp/QyLHA+yqvE46j3JPmsRQIaRHHjoyEYaAT/DXC3gOrZathRX29zExG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SpZctQ3UdvQemf79IOpCS8w4nWUoniY1naZfhod3LD8=;
	b=1DMH+uggbv+utyll6c/yCbXu/Tz4lXhgV+nw0KlkHP83oq4h1K4F04Y7sCcI2HQlrHHr
	 eUlqg8W4cYOaZl34/jf44vzNv5+7GOKkfGVihrTs+Armu+EsbciHL2jUo1SiHyjVCwbfy
	 v4h9+NAHVmam+gKSgXIXHrlEYmXN4rGmuxbL6EmBry1LW2jh7fSOMjztOgmSA6kAwJltI
	 7b7HUg1LZYBKAN2J2uMqcYfePLJMq++xbZWaVsgC/tQMpZ9YDxifY+E4ZFxr0zp+jbOy9
	 VuQ92tA51VWng6K+F8bg+8TTeM5jqLcLIDqAFvdTlZ+RF1VXYedQMyPRbUzM5zDrDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBHQ27Os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9539C606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBHQ27Os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64431F000D9;
	Sun, 20 Dec 2026 20:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797494;
	bh=SpZctQ3UdvQemf79IOpCS8w4nWUoniY1naZfhod3LD8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VBHQ27Os8y0lPCOrJGJduRc9SedBZFqz46pFMJ+qnWd2gRFUMh8wvh3U7bj5THD3A
	 wSm+Z8JAyf7Hc3HJfpw56bYuLNRB/X5Irddx/jZGRZMD9N5CXW4NLQMwnawC0YwQi9
	 AYnsCA/zMU451IILDiBhSnMYLpm3cO/lZhcskVxzr2fpLXuhfz2DQ+U0YJ4ROXHOxX
	 tf6Q8PoJa78419FBOMrNfmdtnlJUCmVpY3Lu35K/2mhzVtoEO3qIgrdZT7P9ym2Y5b
	 08BoY8WgHWKHKA68XbolMicEKRbvd3jtEVpztmLfnZ0qjfqpCqiIlq/qm1LQ2kbgzH
	 M/DDtjdk3MhIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alice Guo <alice.guo@nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] watchdog: imx2_wdt: Allow deferred probe
Date: Sun, 20 Dec 2026 15:11:32 -0500
Message-ID: <20261220201127.886155-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122019-impromptu-awning-809e@gregkh>
References: <2026122019-impromptu-awning-809e@gregkh>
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

From: Alice Guo <alice.guo@nxp.com>

[ Upstream commit 7707bec0811b883e0147b2aba628c69b492e3a59 ]

The driver is registered with module_platform_driver_probe(), which
tries to probe the device only once at registration time and discards
the probe function afterwards. If a resource such as the watchdog
clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
the device is never probed again.

This is seen on i.MX8MQ when the CCM clock driver is probed after the
watchdog driver, leaving the system without a watchdog.

Switch to module_platform_driver() and drop the __init annotation from
the probe function so that deferred probing works.

module_platform_driver_probe() also set suppress_bind_attrs, which
prevented unbinding the device through sysfs. The hardware watchdog
cannot be stopped once started, and unbinding it while running would
leave it unserviced and leak the watchdog core references. Keep
suppress_bind_attrs set to preserve the current behaviour.

Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
Cc: stable@vger.kernel.org
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-4-stefan.ghetu@nxp.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/imx2_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 0e2a486861f5c..b38a4c39d433b 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -254,7 +254,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -428,15 +428,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = &imx2_wdt_pm_ops,
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
-- 
2.53.0

