Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112337;
	b=L4hEznfMaU8RCDQftHy7pCpKz5r7ygjfM/NEsSpFhVXd9jjyw0fwQ839yZm/TgsetJ9U
	 MCb5cWTMHK4D2ml6ojEkmEh6R/G66PqHAqafQgFxOtRiOSNsHpz8kZGAR6vFeNN2pTzl7
	 xMFP7VKHt3hRy8hDhF4SXuCol4XqjUE3sp8uM3Ohy8jMlrZhnW3pKrgNI9+yDm0363LEL
	 JhkBgqIXOWX0/te5SAc9btYkvJiT6sIXdZSCPuAvcSDkMavQEMjamEIoKdvugEsX/AlGy
	 X1YTgIEue5cQT4k30QZ0WEdku8AD3Su+GkgwxHimbXTtTIm95p/Z0JVjJt0EhffEkZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
	b=02rHOu//r+tJSKaZevUKSmU8ut6s6FSNOIEF9g22AOA3v5cLHORYpQiijAhxImlxi/dT
	 zw4NGhcU25qlocayPyUrgc+779bJbUova08TIknCzIatGTB7fjH/9d299fLyTTLBvUnmT
	 UepDYcCjh3784p6rB3aY3/Q9v/JXGCNQk2P68F1hjubVfEFSj8Rz+tluVIlB2iScOLvU3
	 tJyI4txB3kBwzVyol7V76m3eaokWPLQiPm22sqOGdji4aiyIsGTujfTCj3xmQvQSQt+kl
	 18MfYBPE5iUZ34rldwUSi6LjBN35hXigWZBfog/XLrNvLz7YIhwQTKFNJA5cDwRVo+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDcxF9T0;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702AE606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 21:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDcxF9T0
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso730345a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112337; x=1797717137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=kDcxF9T0mEqJSfz0l+KWgwHfXuPCXecP1A/3pKG86SUbyd8H+6AMGmhpNAVuUdZ5qP
         YZbYt/edbiQIYcaY/qtmi8U1h0h87dudCi1EtgVMSvo8dwYWRLxkCMUbuuN3Vd4BWgxg
         O+i0oVw0MFP37VzE4yjgjjZjLzvuRmDqvBymVa3LEyTwaQJm+9LkcyBWixX2A9saXM4U
         +yJpVSjJe4aqkLlZh+SCdtQlGeLhFza5+8vscfjJO1oUGon21/LnilwGAZ2dKolqV6OL
         taZd95ydj6O5igdnwutUy0tenYGp5AZQXZT6Wx0pk4VzIxVpF0UmQ3kR6cu141Yjxqb+
         9Tpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112337; x=1797717137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=sNDbT+xABK66VThwCq3o7KwmOv/h5Rc4hGQZjAQLt7ppwO0GKygvpUXdKVjmhw6xU6
         10Atl5FBY6BtPbRKZ6nEWXEe1zWu3KKYLSGErlMOe3K7LG6ZVBT4o9LBAk5LQfNB3/f7
         zeqMv0QbT3Z9jmVWUADTGcUXmESaNhE1WA5LT6ST3a7ynpZXC2RKcjy9sO/Xs8a2s22S
         c4aszrza6uvpP5YiIXHmncj5DMwJYFUobUyxEIBGR93PpWi6IOud2lgldZiONZwi4pAC
         ifRRTQmovsEaXhul0AsYxdGLTcacWd/+2VCHh3fnU4e/po0hOCE6jt/+Sfs1T1K3NqHA
         R2qQ==
X-Forwarded-Encrypted: i=1; AL+hErFsPA0xMU6OfTNqbx3E9Bil/2EEtRI3fPqY1GBgu4z/BokKdJYd8TiqWAK199OGtm3TYnKG+oU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4dz3Bg6GvI+FWPpJGcTFDRsD2QOHp8yv771ila9Tx8qsrFGUb
	aP8uxZJSmqZWxyyEcoxL4rilGFdXoxP0HzkrUZ17DURLHYNDjpobSdfg
X-Gm-Gg: AZFdTZc8X3RmZpIiGKt1EkYkkPQQxryOPLuiZ5l/fbdp+hRMxBist9TJzv4M7uLMmh7
	sL0QhEZeirrpTk21VL52hDeuGZJvipUsh9spyyXv09JeivEBObIAmr4pKYWRQtPZYP/L5KTN+h1
	Wc5gp0015f+Li+GyU6nZToMsQNJ+zhpI6SUXu0d5v0YWZH+o72WueEWzRtI0ItjBXdzw8XYiek4
	3lWvso9KCeI3kgruTVxtDvsPCzjbYYBuTycgyMYyy8WopGFjb1jsJZ0jflW0/ZyQvF/hdi7xMNU
	ZqsfVG+QX42LebEZEgyId+eWJYXT8W8UJ+VxE3Jj54jD/3R94xigaCU7BbUH/nPrJ/gW5DaD+TD
	7nCT9vHzRrdQ7v6+qVFGLUQ07eLydo/TyrdnrdPtAhdkkD/eEafB6UGRLBUA4sVNR3dgGrqAZK3
	OLvGCq3dqy3ZzMcj8vlx6O47lnGiLf58GYUvs+bu6pJGCgxc97DQl/Kc1Ge/Zg4gnx5K/oRror1
	EFrv0WDffL3YPcjfb/tMakIWakUVL20OIuSrh7XC5hTkHu35M1hhC4zA2RnnfCugspMW1UZwI9N
	gJWARbJcWzg2btBFJdfRCAmP0TdbS+8oUweg5I+n4L/4AePxJCl5nP9Ne0UOKLjBLHoGPn702BE
	R4gP9hQQQW2ULcgUwXBwzcN829rulPjfZl4MNfgRvJqxt3+1bq1x7On90amAt+CJnszC3OE4Ht+
	4CxxW2MdHQyknLeSd94Ge4zNGfCa32t2KysK6f5SaRajnR/YkCPtm1mK60y4qbxR3GgRigibrJm
	OP61ZsN
X-Received: by 2002:a17:90b:5343:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b8e05e0c35mr1759861a91.9.1797112336748;
        Sat, 12 Dec 2026 13:52:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/5] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 13:52:00 -0800
Message-ID: <20261212215204.66788-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212215204.66788-1-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The driver builds for e500 and 44x/47x only (BOOKE_WDT depends on
BOOKE || 4xx, that is PPC_E500 || 44x), and already uses CONFIG_PPC_E500
to choose the TCR[WP] layout. Whether the watchdog can be stopped is a
property of that layout: only e500 has a period that practically never
expires. Say so in a WDT_CAN_STOP definition next to the layout.

When the watchdog cannot be stopped, leave it running and set
WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it before
that, as the core's first ping comes half a heartbeat after the stop,
however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..993e811ff9d2 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -28,12 +28,21 @@
  */
 
 
+/*
+ * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
+ * cleared once it is set, so the watchdog can only be stopped by setting a
+ * period that practically never expires. e500 has one: period 0 selects the
+ * most significant time base bit. On 44x/47x period 0 is the shortest
+ * period, 2^21 time base clocks, and the longest is 2^33.
+ */
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
+#define WDT_CAN_STOP	true
 #else
 #define WDTP(x)		(TCR_WP(x))
 #define WDTP_MASK	(TCR_WP_MASK)
+#define WDT_CAN_STOP	false
 #endif
 
 static bool booke_wdt_enabled;
@@ -154,8 +163,8 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * Only used when WDT_CAN_STOP: setting period 0 effectively disables the
+ * watchdog, as TCR[WRC] cannot be cleared.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +189,18 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * Without a period that practically never expires, the disable
+	 * sequence would reset the board: keep the watchdog running and let
+	 * the watchdog core ping it. Ping it now, as the core's first ping
+	 * only comes half a heartbeat later.
+	 */
+	if (!WDT_CAN_STOP) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

