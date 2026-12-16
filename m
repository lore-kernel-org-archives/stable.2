Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420584;
	b=u9hh1Z81yoqANDyk2BEmYsVpmbJHgyAxjCjIW/zDbiQSi2mhroB5iba5hewT6n4hRpxM
	 Ww8E1q6lIooLicwqvuslU7ggIsRf8GmWTeJNr7ryKxGaBorzMgGvuyN6CzuI/bQTKvMBQ
	 Mg32dM08Tqu46YlBh66GoSTkfe1x+lNowWt4KCkQxMOIV8idBiRIRhAU+Z5/4HUFAxCIA
	 wNJavS08o/KWcFS5X1baqEaFHU1Yn43ulXfpG1BcMoL7tu0rzxPs8wPyqCMJPGcIE/lrK
	 pQEczW95FXrxJIH6VKVpJF5uT403Tnjuh+ypZWpFOICa0ip3SmX3A8iYeYUG7m68u9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420584;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BG/2w4On3uRO+S9ApzqTCPTfqmEO1DJ8k3/27iCexCo=;
	b=h7+2NNtAdTS7SCk0iu1Vz5xeUrIgFNdywpXe345C/2W93enOrcrApSS2U1u6BkRLlAbA
	 gu5AK3GS5Rdz3Ew8Y+/+g9TrkBZ53BL8l6jaV1n8Dkbs3iczMU4GbjaEEXqR83mJyT75g
	 x0Mpel/TAwH0Bl3ulBnSzsMwVGlMvdsdUv3a4qRdfiknn6sMEHL4/QlgwYSg0fKtT6Cv7
	 vLD63JHTIZSR3XmpH+FCsi8+SWvW9C5TzhEM+pa2LzXRSF0mxC3x+0gP7erYH2u9c8mZF
	 DOqUhdrnQ3zwe4mWBg6YX3EwREqOJyGCmJ4/abK0zB6xmR7q035pitcwnFbFQTj+KCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=moV2bXJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647DC606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=moV2bXJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A911F00936;
	Wed, 16 Dec 2026 11:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420583;
	bh=BG/2w4On3uRO+S9ApzqTCPTfqmEO1DJ8k3/27iCexCo=;
	h=Subject:To:Cc:From:Date;
	b=moV2bXJsP9QsMFdKnpOWezVrtEMZuMFfoMtsImQvfeeg3NEzTRiB9acGOI45HH3gX
	 QNCCZArHIU3W1SWPBUlYFecFlzt6tXgWSvCKGRDkhG71knyVwV8mT+RwAdjnJ148bV
	 0l1NHoNA/CaEDa3My+0BKskJ/uMPISl3p/XdW4Fg=
Subject: FAILED: patch "[PATCH] watchdog: aspeed: bound the pretimeout before scaling it" failed to apply to 6.1-stable tree
To: liuc63@xiaopeng.com,linux@roeck-us.net,zhugl3@xiaopeng.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:47:15 +0100
Message-ID: <2026121615-steersman-fling-263b@gregkh>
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
git cherry-pick -x 62d7bde5363b4b7c0b4a1284662e3a4324c453f6
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121615-steersman-fling-263b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 62d7bde5363b4b7c0b4a1284662e3a4324c453f6 Mon Sep 17 00:00:00 2001
From: Liu Chao <liuc63@xiaopeng.com>
Date: Fri, 11 Dec 2026 18:16:56 +0800
Subject: [PATCH] watchdog: aspeed: bound the pretimeout before scaling it

The driver stores the pretimeout of the watchdog in a 32 bit register
field as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;

The pretimeout comes from user space, and the core only checks that it
stays below the timeout of the watchdog. The timeout itself may be as
large as UINT_MAX / 1000 seconds, because the driver advertises
max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
bit type, and the truncated value is programmed into the hardware.

Bound the pretimeout by the maximum that can be scaled without
overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101656.1859897-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
index 13e3b80f61b0..2d9dd818bd2d 100644
--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -229,10 +229,14 @@ static int aspeed_wdt_set_pretimeout(struct watchdog_device *wdd,
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	if (pretimeout > wdd->max_hw_heartbeat_ms / 1000)
+		pretimeout = wdd->max_hw_heartbeat_ms / 1000;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)

