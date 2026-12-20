Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785386;
	b=3gqztxm8w0oPsLv42hOMbAjw67/WnGUC9ioAtamlSeFJ4E5vAotcUrnxyORkuu5z3nkH
	 QP5y+gTfGjRZcxbmBtAOP7/lgA7dG2dhN2GZbfa9vlbjHgKDgEImfiQwK6e11bXYm1lOz
	 79NL3RD/vI5zY3JkeFLdjooS5OOX1qQJpkBuuDGyilyIS/Ki3JLL+Mt4wLUuyMAu3ud+k
	 S7WYJJ83onGuV9dHjvuY+bi0k5xwCYEri9bpxH6/RXFaNcDaflGJAPoAtYw99GcHfbq4F
	 wTI+bhuoZ2B1HByRB6fj1mAEDvBQzUbKg6Z6Gy09UHMRG1pKkda2Hwt4ywKHCrKrzww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785386;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cVWuQcWgRjAVGE3d3B04AIR026+TLNlYpA/0d1gBif0=;
	b=ETVdilJK5MOEmsBdjnpQ3Z6Rp7pm+fdGPSZ46Yaf+/aVD38r6BNfI32UbpS/Q2x/ZH1D
	 oj4lNTDC+TkRvtv+dj0X2ZrgbouPISUSYeUVVxsPCqLtuECLm4jdHNCMmPyCQjP9fkX1O
	 fKPeooCaidDJjB8cNJiGzdbyRC6ZUDJHlHomoSa85ZEyEfjNFAIz0EhYt3W7ZAzSMmmkN
	 w5NoMC3ExjfyOI5LgZ+YV9zZ10UCfPyEPknRKXqjnuN+HHDFM4fw+RgS0hUzXpAPKIisN
	 INrFifuKTzkzj/lvr4uka2BZwXOFwsBvLoyvX+Pou6fO3pftzB4ILwIRCcblHVh8P7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YiHLcTwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB5F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YiHLcTwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1271F000D9;
	Sun, 20 Dec 2026 16:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785385;
	bh=cVWuQcWgRjAVGE3d3B04AIR026+TLNlYpA/0d1gBif0=;
	h=Subject:To:Cc:From:Date;
	b=YiHLcTwSnXfaJBpxcyeyFxLM+nduwg64qjWmZgbwCo8BgksFKFMwCbmweOVcqoReR
	 S8DE5L66AxFBOtt4RxlukfUDa/nifpl1f4DW+LfC2Hkk5ltVofXjjxDnDIihC6mKnY
	 DB1uMv35r8TFsB5nqWAYx6UfG0X8byiFTngV/8eE=
Subject: FAILED: patch "[PATCH] watchdog: imx2_wdt: Allow deferred probe" failed to apply to 6.1-stable tree
To: alice.guo@nxp.com,Frank.Li@nxp.com,linux@roeck-us.net,stefan.ghetu@nxp.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:41:19 +0100
Message-ID: <2026122019-impromptu-awning-809e@gregkh>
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
git cherry-pick -x 7707bec0811b883e0147b2aba628c69b492e3a59
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122019-impromptu-awning-809e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7707bec0811b883e0147b2aba628c69b492e3a59 Mon Sep 17 00:00:00 2001
From: Alice Guo <alice.guo@nxp.com>
Date: Tue, 15 Dec 2026 14:50:24 +0200
Subject: [PATCH] watchdog: imx2_wdt: Allow deferred probe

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

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 4a2e058afd83..8ab25505b69f 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -265,7 +265,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -477,15 +477,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = pm_sleep_ptr(&imx2_wdt_pm_ops),
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");

