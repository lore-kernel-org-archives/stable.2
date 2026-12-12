Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118644;
	b=P/SZtRha+lkSNoWJkBbYEd6qE6MsDAF5OFj5/ozu+OdqNZfEEKVC47xb+Oa1bIliQIwZ
	 6AumC5a0IqKAcYuCO25igfEIf7+teupTHy4by9a850orWl1wHSeX3M8AKeO7sG64jnpG7
	 1fMKw5MrIcbou6h+SAOx6n3CNnLNYe+UpInfFlML3IbIfuViH8eULd9vlNZX1wLCQ0cE+
	 peHfP+0BsOjVg9PAEPui0KLgrqkIbe/3oUQ0WfUGsYiU8hMlu40IzZllQ60YoXhQOKhc/
	 m1T439gQnToo3iFNPNScwHRBR4f1eDddfmEjKHtT1a2PZW31r0PAALQhpz1cmyiZUqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
	b=J7v5nLhVtr6pfaZ2na9fozcoJC3D+Y6LNpFz/dqm1ugHOnAqj+vbdz8pkICyI3L1Ww+v
	 0l/panW8flR/BG1gN8A4oOIa4et2XJlkKmyv4rre8H6jZxzHZ78VsjIh8T6gH+zZCDbVn
	 SoD9qlnS+9LZO37nzG8mQaEE+faxPqemTZovgfOmzTEC9ars7G41SA5YZlf5EV8bxG3Ux
	 KELpU6N5gCEIl3VJhqQryvZu+8adT10DgaEdwgKHIClbIgA64XBzTRed7I781NXgx3MZe
	 XrmHf7z87+HggSUVmI1JuXc3FqYLrsJGV/Vf9nvXralgyezYewIwZwiQM3krD8hg56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvXIOe+n;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94626606A330
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94626606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvXIOe+n
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so3430007c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118643; x=1797723443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=JvXIOe+n/LUqPuQryTI/cPClQTyis/Ciyl19NCUeMRNtGdCHg2bQLZTr8qxpaYpw+3
         XArG/QVgF8wp0JJr5eTj7BYbiCJI4ELt5fdjRkiDY68+fagtkL4MHzy0m2mx2vO7nDF1
         okcvJ/QJUjRJSqs3X4lgDa7vg/Tgn2UKGLfh9xrA4vu4KKVPQ46V0/sAuLc3s73TxbNi
         CumrQsBU4uHRvpE0bdQxZGy+hdtK7q7Pueb2hG4IoqB4dmJVZLJ40gVPbrTeqjQtm+Oa
         qZbE07fjFI3oEBx+6DZaOwG+hKdJ/o1pxMRQwqn10LPX/01frHMs8uFvsWEZSEhIPQ5+
         GuOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118643; x=1797723443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M1GXxs6Y5csoN9ewv0Blz93XXvZuu7C5B0Yqn0t/vgs=;
        b=lif+F05ntdidf9FWF1EAyei4KMKmyWLmJNTfuhTy83odKSRsFt1TkkOwZHEOWZ5wGY
         l8pwp/B+AU7dgJ2PwrQC5EJYzKD0iwMelXbChj7tR9OeEv7Ac5jsn3MnpogIIWlMK6tz
         ieEijIyoCignQ5t8eFfzfLBUWTgxqV/TTJ/gb+v2TyKn33WT3eivJ1kjBvOdzWy9JaW+
         gYjTf74kBtNCHiteuH5aeeo0jVhuMgWGqsb0quGTSJUbYScbtdsxsF4dIwP7tJYec3t1
         uQamwfJI1QWznF9zdHBjiXYy+2zAB7PKuo2FkoE++xckZAKCx3QLbGxv4K8mKZNg2e2E
         w7ug==
X-Forwarded-Encrypted: i=1; AL+hErHTC7Aa84CUl2rP0n4tQHvHsaURejPb8egSrsQ+m8FRbsbCl/CsMlFLR+JupvMwjqLmmpuh1H4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8A/dQyMGO8qBCLFK83KfJvJohmZfByys941jD7q+XzCiBiHgGz
	pEActhMKWNVuPRhbmPsCD3tbT46xpo+yNRy0ZRPPu9uQcEJ4ZM+VeNm3zOhevw==
X-Gm-Gg: AZFdTZe4BAbEHQS3ecqtjch5Dsz92aq2vQZ2QMOACrZ120YRMY3Aajsx3/ywtnjOrsu
	Rz4R44NxMgPJ5PAsVC1xHrL8KrzTE8GQHUhUmw8Rd8Hov9VamRB2TQYkH326u8g/Jzg1irDiZCI
	IerJESqGIWX/vnzED0WvPpTmX7MFvB6be3DaXPDYALAC2MbBZ3/BF4k0UIwpn29PaF6NUCE4GKi
	xyMbfY14CPFnK4LdyIkFsCIfRcMlLCaIpI4m4HRTjCsP6oi6Fwpe27jwTHC3LSHgre7MQfDJH8b
	jVNnWwc7SuT+Td9WMo/eZnoQZ/r7SBIvNtNb93KsuET43Ib8jWHA+4tCRBBWbDQ05/5IF5jNlVI
	jKVjnLjipdGmBtVIrF/i2NZGqepN8g/jQgwhbxufhGDiLcZLMZB0m9yAFaqkn5Us7FdcBF3EcMN
	5nE778K8STzzNOvF2/ph0jSzI1DmTVwfIdXxYBmmtsCw9wOL4S8sy+21aK/qNlk22i5cKyVhu67
	kacNaVpOAOf4dMCH3xhwdmFx4he1+IxSZ5ldoUfQQ5RlzpOZ58OvMFHi7KkFh0Rtl9D5bc2uP+y
	iEjt34KGxGt4z/AAxIPx/8zrHxWSxM9KCmcvxItksPCXkNHOZtFs1tXnukhTmH9FcEO3msSRB9f
	Gf942IvuVBzeRBwTmNdak4oGNTdaEk3Y7UGFHxXxzsRIB26Gy7JSTESNywDVzxuoLcXMbdLlfFB
	JHV3X1jZTr8TcFJgx96Ni23UO92jdLNXujbzDM7GU1eSZS/SuwccEqxm/9fvK7/dz5rmkbsbYRS
	S1GWy2F
X-Received: by 2002:a05:7300:434a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389f63ab70bmr3670990eec.24.1797118642502;
        Sat, 12 Dec 2026 15:37:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v6 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Sat, 12 Dec 2026 15:37:05 -0800
Message-ID: <20261212233710.415874-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212233710.415874-1-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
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

