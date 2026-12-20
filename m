Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799036;
	b=104uSliheQRE8xXbsCj1F6qPgX1oYNzOhGhXFxuD+Xg/ps2JrETsSbOnaFra2GoULBci
	 krTcUnXphao59wKrOMd6JCRiuXET9ncwTu5hjJBdVR79X5vbMJhl0NBFNkk0EjP1HXiQJ
	 fUXhbxhAQaBhO1tLrg9RTyv5wfbzwu8xGK1ZTYkT5h1ecV2SdqSSEADH5ZwykoyoaVoyo
	 xpMk6l4fYCji46IdHA9smxlOf06Ybi8aWHlbop6wzSZnF58PdQSDNTDb2xAaXy0dENkzf
	 NmexSZZoJuf5agxG9yhvfftmTGLz+j1s0bJJwl0nfw7LLnLjLztL4Pcl4geFIKaMVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OySNdd6O05dVnSPQjDzNb3QJBs/RpFpekuij0wvIQNg=;
	b=kwykVP6nnpjO43MvjwfdOoa8jp/3wWV12ejrjVc9kSfeoMHM0I+QLNptdi5NxZ4tbrYI
	 Ar2a2RnTwmiVNFHvNzJppOksFIwWJghGRluiNoVdsg6GPWVmZaWBbA7s/+xFE+tBqsdTK
	 OwYTCL3fErWxfmlRTANnaYjWjBFcut2k5SR2vFZ3CzIRGzlJ1MtSh9tmP21J4ByBfSnY+
	 fHZJmxVS7p9k88Mw7EJrzHwTxh/3WEoANnKYADj5+XeweXWbz6iufX0mlzF4+8ezHCwet
	 IVVR/jvKYqN0Yew+s62aNzzDePNQN5VFXxHB6Lg7u2OkYbTNuRXSTuo/F109ChpUNGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd7nZhN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB71606A335
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dd7nZhN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3301F000DB;
	Sun, 20 Dec 2026 20:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797799036;
	bh=OySNdd6O05dVnSPQjDzNb3QJBs/RpFpekuij0wvIQNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dd7nZhN8X8myjbrGryZ/iPYOuYXYBkQlWKnN2Ld4muKdUBTq0CQaOmamHo2+FjVHZ
	 8ruDEilNo85jogeiwIk7YUdncNB7wZ5iW6ytoc3+sfRVm45Moa/1k78FWtyCnbWeB2
	 10lh1DCO++QeU7JyHQKmNalawgcSYYwmMMxph49/LZ4z1CLZM+no8EhU+ONKQVbO4q
	 pt+iDbJ2GCErZ0jqhIXrrifo/L4eZWBm4ofV+xqoTczUNm0QdDX5UR/DxPvgqrM7Rs
	 z9FbT/DHO+1/OA1KxJFboEYNeyBJOTDSDrVO6L/Qo5ardiro/7+zpa16j+fcXGtq7P
	 QcMys2YetmB0w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Petr Pavlu <petr.pavlu@suse.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] watchdog: Replace __MODULE_STRING() with __stringify()
Date: Sun, 20 Dec 2026 15:37:13 -0500
Message-ID: <20261220203621.938918-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122027-scrooge-moustache-2feb@gregkh>
References: <2026122027-scrooge-moustache-2feb@gregkh>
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

From: Petr Pavlu <petr.pavlu@suse.com>

[ Upstream commit b152ca999c5f11fefdd156a1182e022fa22ebed3 ]

__MODULE_STRING() has been an alias for __stringify() since "[PATCH]
MODULE_PARM support for older modules" [1] in 2002-12. That change also
moved it to the graveyard section at the end of linux/module.h

Replace the remaining uses of __MODULE_STRING() with __stringify() in
preparation for its removal.

Link: https://git.kernel.org/tglx/history/c/136839a1b4 [1]
Signed-off-by: Petr Pavlu <petr.pavlu@suse.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Link: https://patch.msgid.link/20260922-module-string-v1-1-c18766690185@suse.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

Use __stringify() directly for the Orion watchdog's nowayout default.
__MODULE_STRING() is an alias, so the parameter description stays the
same. Limit the conversion to Orion, where the pretimeout fix expects
the stringify header.

Include Igor Velkov's change to load TIMER1 in armada370_start() when
a pretimeout interrupt is available. This path already enables TIMER1
but can start it with a stale count. Loading it as armada375_start()
does gives the subsequent fix the same sequence to replace in both
start paths.

Stable-dep-of: bfa3d0ae0244 ("watchdog: orion: arm the pretimeout timer only when a pretimeout is set")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/orion_wdt.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 4fbe842b5c14c..9663127177250 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,7 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
 #define ORION_RSTOUT_MASK_OFFSET	0x20108
@@ -246,6 +247,9 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
+	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
+		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+		       dev->reg + TIMER1_VAL_OFF);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
@@ -720,7 +724,7 @@ MODULE_PARM_DESC(heartbeat, "Initial watchdog heartbeat in seconds");
 
 module_param(nowayout, bool, 0);
 MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
-				__MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+				__stringify(WATCHDOG_NOWAYOUT) ")");
 
 MODULE_LICENSE("GPL v2");
 MODULE_ALIAS("platform:orion_wdt");
-- 
2.53.0

