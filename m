Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068941;
	b=NvHniivqPAFP9BO5D6oOw9+Dk+5zeZP3zMeKGC6L7k2JSbRf+Ufqspyymv+p8CXY8Oqh
	 glpMhtGjf7xNIpHxT/HkREBNrUZQMd5z10AutPVD4v6S13M27jzL3xwZ3IYrZuFyuBmCf
	 GbFbiRlN/+fF5vC8P3B0OCipL+C0/HXkm3HSIaGjTFskX4XFFkLguSGu/XVjjqsikKMXE
	 /NkQ7AR/2p0EsL5g5G6GMeC4FX92l0xSkq4jRU8ROlyJREVCRWBleFbJ4xty4Uf27V/jU
	 qJANVeXhFv7NP9bYmHyL143iUbdI8t9KukbmHbUQa2dbR41ZUB0tUD+Wpd4cs1TfrXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
	b=M5QM/bB+kTlKQhTssQoB8VS9nY+scsCUyhtkEcJebCihvBV+aJWtiE61k5wx8jEJP8pQ
	 10H7i9e+oDXuTNXyF/ZB2b+fiJwu0fnRpcI1QiXmNAcES/5cOzsWZn3kiN7witKszoezf
	 5jQr3orH8tbsAUUJ0t7UoS43eJF/oMqAbzyhSFAFVEQF6j/a+QkKdd4oKAEr/ui7wncvB
	 HSFL4z0PkpGFa11Ikale/z9vDE8nwLXRioL3yFimjbzRB/FZpxt2HSXzpRixC/s/8kJif
	 cPByNsegdg83vmC9HX2kNEeDKhbzm2Y9TFl9uNyVqStgrKBbqGpCYJ1/snymEyE0XJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDEqY0v;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC92606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 09:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC92606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXDEqY0v
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso910895a91.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068940; x=1797673740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
        b=kXDEqY0vjROzqQWYxri/+Ci/NIEb6Ewj9Sr934B9EG4fzqqD+QefOpevDucJK0mwuq
         IMxzoxpu5m1R0bsirOtn63k2kD6NYXb2X7/odGb1gwEx2noyonofyZDZiLZ2Dd8JEqKS
         485T6qwAbPSKVNHNEkeZK22gH0pVwzfOXsT2tGU33pXhwdu5sTCQt14iPdNYDI29gQTJ
         fBDrd69xG0DT2UpJyrpjLONn97QlQkRgnaJvTqoLPyGwkg63+BRnB2FNWGpfvQpC9pNl
         KuCsCDukpW3YFwDk7Yz+QsTuvbV/4ofghHjNt1h80vZaUTwUSqXKmxQUpsSLApb0zZ0o
         fJiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068940; x=1797673740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3atovkeq8k8oNExYgo57QI0kBPCGexqqQQcTQ8Ha8H4=;
        b=XxhKnpu0NlNF62ZLG22DuzgzQlhYnIUgPgrqB1r5M6wOWF0Bt3bTMVMtkcJDDTR37I
         azxOvRY5p/YnPVGFe2oSfGUei9jq4PgkG0wo9FzU19azG9TIm0H2ToyFjfsn1mt1nbqQ
         G1IXQb+6hhrOlGW01n6kSfFwl/ahplihGZfEdKOlGe4mPrT/YqTe2w0AYsrzKTD2xM9D
         sJ7kWE6KZIzHEKEw/kDAVYsi7Cz49dwbM9JqKgk0sqJaEVXj7EgJSAEv/cf2l0TCiMOC
         M9kF9TK/B4u1jov+IkVE19eq/IoMgxN3ogKlY4wAWHw4gZ1bFXOV3rLps+ivBvZ5nExf
         O0iQ==
X-Forwarded-Encrypted: i=1; AL+hErEKbhmljw+EcNdwRPWOZAzBnPtEnA16Zxx/ZUchC8W5O+wmuHkAy0J0dg0LWKcoekLvBjAajRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEF9wEzFDnMbRQMFrDGBfbWc+AOZhIQUhF+2dewJQzxRc8wEAx
	urX89vrnn4krtWe11/ri9hMVOqAZQeNPRInR+3OOUMyine9JXXjiQfl/
X-Gm-Gg: AZFdTZdZt/RYh4l7TGDpcQM9pOad18G7e8G4epjNwjr6bqC2czgHvakg7UqcQI+TFh5
	V1nnrHNExuH/8+fuNMMwDEjiAZEUBUbkEx89ztJSw8cXrsrOSRkTBRx/+A4nrU0pcdkJ6OY7AM1
	PyzA9EdaxX4JgYh3jsdn1Bm2h3f5cB4g3Yb4ArpfpHa48t3uWKUE6faBxztCuYals9BcQFIgbGM
	hEVY6EwCdzQG+g+wUngwiChZaeZRDVzKEwrrqkoKOxARca1cRMz+hcVhkAKPqPt+hZ4GqOW0tRG
	UYn8tUbH/Fqd94yJC6YLRVD5TM/qS02FClqBk7w/hGn5LeOcCdAcukuhSF3RLW35Ada3Yzwf60c
	Mo372fvQlcMH16WxkuDISMhRZ/rIYn2kuAk4HEnRPP8pKtUBH4Abodtxmuim8BmSADz7lyzSbJU
	K1jrxapfDYsxlPaG1MBIg3Z9MU4akVPh/dmvW0BjuEDauYKjvQLFGToO7J9RLQowa9akVFdqmpH
	ATQftFPUE1zW39TnwrRc55HP38lYRfbLHA0ouSa8Ii71zunMSleHVHKZaoF+8L1mNJ3McLQ4eMF
	RmIR8J5twJwCSK2HTGVjCMJu/fhkP3MCrhQIZd0JfVMBD+9MZTmf5oAS+SNSR9NOy+amG4ONQcK
	loCUiI8VIoS7FvmMpSMx6JD5YUj25eERtbiUVaZupCo4Qyyj+QPk1DvexjsUFoCG/Iskof6Sidy
	wtCVziS6KpadI0bj+CyTkYUYOxSK1j1+GHkc8pEb/txW4yHC070zJ8BiHcWfW4
X-Received: by 2002:a17:90b:3c91:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b8ea036353mr256793a91.56.1797068940419;
        Sat, 12 Dec 2026 01:49:00 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:48:59 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 01:48:40 -0800
Message-ID: <20261212094845.605218-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

