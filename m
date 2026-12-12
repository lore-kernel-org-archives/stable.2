Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050684;
	b=KAQHbO0i83x11rTWkOvJo5+9F52N5APPYbIWpKP4W9JjWi8pOScIJAPK08zlHucjAzDe
	 kaqfGKiOcRGBV3RsHyfnhHhrDEMKo3UDgRn0eIJO2IdX6AYUZDc71scEuZsMHORAb3JTM
	 mpZ6A2eaGqpaZ64BgXlmTwTs99EtfvmVhT7MUR+N/K79pkyd+B3+hAdjgmXTiYBThed9L
	 Zaxevl4zufwazHn+qvDNk0Eb1FV5oguQF50HxrPbThBv1uLmb8iUrb9m5RKMSKPhXjqmy
	 IB0Y93JJETk1GPWYMVJ+xJ/hexsXmo0hInn0O6jfDs5uKJdf2EKcVlVj5t64hGuz2cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
	b=JdeTw5970NTePTDp19nVmnRKQkNkAnEmiidvrldOCkEL/5in9FoQMM+eUcW8FgbB9+Ro
	 ldQsGQMk2Q9xxRNExGOWMFvR4f7cSNr9lDW4V5mT9VbOqcbtBZ9H0xHK8PNaVio4WO2gn
	 t+1dsb1ewdsQEEE7+CsRHbOI+mYKHwkipL+NMNeNhTIShrne4JICN/4fmXmUDh21fqhy2
	 gvOGT9wQaHjLdfdmLfpaB90Dtr+LWqPwggo8SmSgGy5H4gFuv6VSRXA5jKKvKcAOOSedm
	 1ygjBCOhkbctAEtF0xQwPoyOCfi5B11ALPlUVQ7Av9JRcpZw7LMF21+qUu4CP3f5ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/GoyY/b";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74591606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 04:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74591606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/GoyY/b
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1565164c88.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050684; x=1797655484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=m/GoyY/bnCQdfvVd+TvN1AdXZVvC+ssTtrygL5lH8ioS0rEipbjiGMYqYZOb5GuDiy
         lpiCNqNDEondTu08y2S82ELdxKOfX580NSprPbO08YH7HGz3HfPQwH1p+8j7C/5acxve
         T9AB2ogRAyYOrSrzeEx97xLPkATk2tqMgPYblshGocZy/MIRr+/jR/0zrRexTakCK9Pu
         Nae0eivssv4YqI3Y4nOXZ6E9169qmyLftNRBozgf1xcjvux54DmLQgUn/8q0kWh6jrNU
         R8wDacVwqM4BFgH4kHxzb1ZnwcMyBJNTphkSFZl6nEblXmeRFjP/2KEbCH6kzK1mVQfT
         W29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050684; x=1797655484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=PYFRhP8T7soKGhPyQdddejki2IfiEnVpoVhRsCEavVWyHuI77dS8zmwgVXLvvOYmOt
         EiA6TCzaKaltC1EVuHbe3nbTvQFaHyQEExf+0w7NwoDWgjQiBPmvntgStueOVpPcXErJ
         gE6wCRCJGwsCGKYx3IULejNEDbCxCM4/o5ZeBR3FsTctpyGPN08nVtnSvkz4pIWvgdHq
         OCe+IhvQKZQ+TAS7sUSTgnR7zAwX8fv/Hx4fwjvvCPaj7EPap2UhGsSX9QAoBUhLJ26K
         mxuYRaAMmfN6fMbSoqlx4fsNN7/MPBc8CxKHykXaCffXpBsINNYs7mH3KrBwOklqWz9x
         76NQ==
X-Forwarded-Encrypted: i=1; AL+hErH+NfIsPaCMz/opPVZHLvuKJJi4zKsG5FgkwvX2sPhuAl05iTAPNNwArp4DpB8i1x6AOeXkx9U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CrOtXcBWHVppTzl/Xu1IhD3qduV/MxfHaAHWhI7lMgpvrmhkM
	c6DFQfyyiFrCYGTtc9fuQkUE7M+f+o4QEFqvmhp4WukHsafgZYIgk6WY/ojEVg==
X-Gm-Gg: AZFdTZdsKLlnGAeHdFpHfl7eoQ9YXGZEUQnkPs52HQSryQP4x/nP3JyFilKanxbOiey
	/sEzSX/CS1N+IEotC1ymzqaZQSkZjZlFF3O/IIc9haNpWHB1DSd5euceUA1cp2+yiwu6t4aI9Ee
	lHdBmFD/x0O3VPqYkzcSS73IldNnOaJoLZrkeEBgYRRYOSCoTTKn2zAUHM2IQaUHU68yx4drSYx
	NYbfSYkNi2/1mMDjWS4uaDph2I+iVS8aqAq3ARuFkdMjw3Gqp+10NhV+x3RULnP9HdWXwhUZ2Rw
	GL71x2dqnJSBatSWmKn4oNy9+6JGsrCniKwb0paCn/6Cvhneh7U2FdvaKb9wexXmkXcR7CKzxw/
	3svIbCkQWuZbBkZEK3ozHNqHhN0Z4D9ZNlg/eGSyT5/8hX08mTlv6Xlsa7OdYJc7DPR5+deMaKS
	GGCs3SiRKm2pvAHHDvLEzU2X2mF0rzWMzMuwnWpYuF4OugfRonvq9sbmJsEW07gS0Z550lJby3U
	ZG9Z3u4T+mQ/ggeo3VQtNrEPDQu0amHmdhL9o6VxGNeS6aOBiPOvXnCguNsr0lGI3vn16dFj+ac
	gzcPeHrgIWxPEQf4q3Mklx9uSG8l+IrfYcxIwUOX2aj6lRZFKcUE88bJRQh0QKVl8EXriUCwcfV
	h80qZwfMw/zz8ppOKqYCOs3gcWMcSTP2VudKewM750PY3/6a0z4Jv6Bm52G0rdulwrTnE6HbEHz
	aJSuLkvkCJMK3mwIHDH5vxczHGQ9wokJalrPcZK6ks57tBslIjpZ7DjIg75gA=
X-Received: by 2002:a05:7022:b153:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b614d973cdmr3400544c88.11.1797050683541;
        Fri, 11 Dec 2026 20:44:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:43 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 20:44:25 -0800
Message-ID: <20261212044430.1401390-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212044430.1401390-1-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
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

The 4xx watchdog cannot be stopped once it is started. Leave it running
and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it
before that, as the core's first ping comes half a heartbeat after the
stop, however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..e47427f35f67 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
+ * we can effectively disable the watchdog by setting its period to the
+ * maximum value, which is period 0.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +181,19 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
+	 * the disable sequence resets the board within milliseconds. The
+	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
+	 * running and let the watchdog core ping it. Ping it now, as the
+	 * core's first ping only comes half a heartbeat later.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_E500)) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

