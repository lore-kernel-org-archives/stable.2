Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046171;
	b=I9w8l0zB8gFv3WFo/sg9Qli/IP228xXEatjafSiSKuqR+mnV6jABU6ov1+ioagOerXvz
	 wk08l9iB06lKzvn3fxaCG7akMeyWVTdJR+TBTWyP6j92Ao8KTmceNplW0OXcvUwUikIT0
	 vlSdpxjTrwcyyjJrzHXMFbEQDFPia4E4gTIKPp107WoQQIYmmWGOirOI7KndunT+q3Qnq
	 3CBTaz1ivbK1cDeC05Vu4m/abyl1YLErhiOQljKPpVQ0ofhyR3N2OXnK38RcK2wUuyItc
	 46FgEvURfPAgy/6ykbPKrIeMDrxasYmd7p4n4JLGwWNMzg19JHJMaYp6kNxnVyNyCLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
	b=fCd7WYrO2vRN5n0vYdLOxtxdGEsNlY59lkY/hIuwgFe676loQc1M/sxC5p4T2Ml4a5Hj
	 ZqGe8zcR+qKrE/08ZhXJT+/Gdn4CdVUxTPpFKvDBjU4MMLZazzxltwufb3LLxen1laInd
	 UkumMnKu1HTIOdcdor4iSJq+0v2rJjcp4ekPi4eSkQMiV1nTbDh20JHtVpgcnOtVu9oIo
	 NUFXKFWiJeyEkKf15q2UzmLmMBD8XtvIzltzuAH1g6iTaIjdWxlpUF3DebBmxGxFCDOJL
	 4vp8kLmgJxEFXYPITfc54BetxKv2ND0Wn3BL5oq/bXwxHTKQ9rPlkjvCbaKiADJe2Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKodOL8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8EB606A32C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKodOL8f
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70bf1671c21so5944574eaf.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:42:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046169; cv=none;
        d=google.com; s=arc-20260327;
        b=cvGzTEi5S9BgbXli2IQYukznK+MRxRBxr7EreDOKW9MtdUT7GWFL1RFbB85RpUwYi2
         PLurvHckSyKPau3SlnWHQOpiG3e9P1rOBxSir8XpSLcSBKjNtWKDo2SPrJQm7RtDOVKN
         mWfTJnxNYdYZRD5nYa/2CWzXeo0XRUEI07GlJ1KPWccisMlhJY7f9r3gIWSgXYHpKfjv
         AH9ykb1EouALSrLqD82NJWsbu/yMMMmZyiICo2e8RjmLyqC1a7i2rzoEiLFeIpBozjnq
         u/3DB9qm0HNYaaNiK9EnEla2xuGS8/0exZnlGT780iyRVmGuA7fAhA6ohbcSG4ZbBM9Q
         tzkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        fh=YMpKOhHiSfL5EAoTibM2uDVWvJoZyVubKfM17Xsfc/4=;
        b=MOnq8zURsAHyyGBHXX8okv8LgQrOA5HK9RV4R+dIFYkLUzXZPQIJV+UPpRrQepl/+R
         A0GsgOxSBu2MiU/YNOepqTh8zPM7wxuJL7ZV579KBUE5g33PpANwpUwxFLsizZCUm7PZ
         93HnM+I43JSTqj14Z1y8FS6JBFSKbQQDoe+EWziOCd6VNyZBmz/eeuw1CIq1rGxf4e28
         ELN2hbWZr4+EOQxFyvAJsdqfWpMgJVC6uuhBS+XD020pbhDGmm3MUm4RfOwqIZR1h7gs
         WSQLMw40mz7n4xJLEkIGWFIDqQjO9D7k0cTjzVHg+NKmhPYXqZ2H01t3/J4hJ9L48gho
         HUzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046169; x=1796650969; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        b=aKodOL8fixsMohOxlkY5yJ8RHCdYY7FIj45zRIAI0aFK4yot2E7gz3AZLtqGS/2yeq
         8Z7dZIlwCzP3Npoa84hXaa5kmsLmLUuTRCjew/o8x/KNDPPo68tMSRLuYG6e3kGCbzBf
         8in0+q1Q0mB+Qy8dPGaygVv8jiVst6QVKIpi227oXUluJtB2JfW3D3ph97aTyZonVUCP
         Whv/Y6YEjHV/yoXNDqGX0Y1pXoavj+0KBcCqlaIj8IgjOYf18iG1F+7LawZHY96DQTDg
         QkMNw5dMkXIJlDWNgQlpGgIp13ZuSYkLkeECY5mo3Px4SQbNTDCB+fomnq5rL+N5umkk
         NDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046169; x=1796650969;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        b=hmX8jDSqAFQDSNeJ2nC1hsAe2MY052ufnmpuv2xkZLnpspBakAJNlaC94RjG6dV1lp
         48h+nDwSBHMMPlyuCM+JP1MzDVDKpw5MKNSATHUnIH7hx6HSshKe+kZNCkUcbl2LQF3r
         uKYQddPxPaA0roBIEMYQzH/Rcz6fsw4RXJX3F51v9+B+qFTYzHr5Pw/d01psP1EZrtLt
         73T8RgXgzrBTPl2ps3SNYN/3psJcSgRXDslzlP9CvsBCJorHjlVT8CdkVV3KuDADk0/s
         8IdWXfSo6TIJCrlWAWCT5+2jbsmJdbAYTmq8XhXUwp2kkGC01wqLQAtdVaqSL5y1Qj7a
         /ewA==
X-Forwarded-Encrypted: i=1; AL+hErGdaUuGT0mbygV+hmP/qzqIHc3Aq3n5G/KtJjkJ5v9bu86BmKy20xp7RWy5EPybcTIOmbEFGEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B45oqoC70YXk0AUpLiNOUY229eIz+JvE6xUW1swGZAQeiWQas
	lN+P7UkvT48paAX7jI2NHvGml3PrTIBkbvDA3BkmRG04u4fKiWjnOHUhoJTVcXRtk44kCcesxCC
	BlzjhT0ghbn76K7yeei0oi1FtjjYMAcs=
X-Gm-Gg: AZFdTZf6jnAv74mbaVZxE5zrrnzKfY5VtNVV+AiyE73ZlGuLZqidirY1CdfkjtgYUc1
	YuQeIQOeHz++Ui0lSd+Z30Y+HZX/dAVDuS8pvX6QJm2nLnvpupUPt6qcW0y4r8XCaFmpDAAlICr
	DW2o+nA2ANswNBsTPZJn/UjlmTw2gItJfOOQHr7OKcbGqbBnYcIXV+vIYto6Pku5qFJGtLKH8Si
	rdEJ8tfEuSE4P5Ek5/4UVBl6d3Vp26HGOtRq+Ge6dszcf5kGs4KVq6MK5VYDxRago0ZY/MeBw5B
	eN6cnb6Z87F9SV003TchuSsEybsH3gYlaSQ04eG+MCa1uFnm+8YFeVFF33qkKbEProkgsVaXPYE
	00I2LXI+CkmBZKy3Asdo/O9krcM7NaITWn2ECT87Ntc0X4lzY0fcwJQXCm9B8NIGlug==
X-Received: by 2002:a05:6820:616:b0:71b:85a5:c1af with SMTP id
 006d021491bc7-71b85a5cc50mr14306191eaf.85.1796046169099; Mon, 30 Nov 2026
 05:42:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:42:48 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:42:35 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
In-Reply-To: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
Date: Mon, 30 Nov 2026 05:42:48 -0800
X-Gm-Features: Aa3M54rUDgPgS3OInMD3m__KoJRVrsY7TKHYEX_Rr-gr11v-kxWGRKEoxWW86CM
Message-ID: <CA+m4KrCZuQg5s==m8C5HPOJcT9ZzB0LhnEkbWBgP2+1NeunXSw@mail.gmail.com>
Subject: [PATCH v2 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The EC IRQ thread dispatches both connector and USB events through a
blocking notifier. Waiting in the connector callback holds up the IRQ
thread that would deliver the USB event. The first USB event also
completes every port's wait, and those completions are never rearmed.

Schedule the existing two-second fallback on a freezable workqueue and
return from the notifier. Track each connector independently. A USB
update cancels only the matching fallback. A newer connector change
moves its deadline even if the older worker is already running.

Serialize mode updates and acknowledgments from the two paths. Stop
notifications and drain per-port work before unregistering UCSI.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
Changes in v2:
- Add Cc: stable@vger.kernel.org, as requested by Heikki Krogerus.

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index d4c66de48..9b51b60b2 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -8,9 +8,10 @@
 #include <drm/bridge/aux-bridge.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/bitops.h>
-#include <linux/completion.h>
 #include <linux/container_of.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/platform_data/huawei-gaokun-ec.h>
@@ -19,13 +20,15 @@
 #include <linux/usb/typec_altmode.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue_types.h>
+#include <linux/workqueue.h>

 #include "ucsi.h"

 #define EC_EVENT_UCSI	0x21
 #define EC_EVENT_USB	0x22

+#define USB_EVENT_TIMEOUT	(2 * HZ)
+
 #define GAOKUN_CCX_MASK		GENMASK(1, 0)
 #define GAOKUN_MUX_MASK		GENMASK(3, 2)

@@ -77,7 +80,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -102,6 +107,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -330,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
+static void gaokun_ucsi_usb_event(struct gaokun_ucsi *uec)
 {
+	struct gaokun_ucsi_port *port;
 	int num;

-	if (!uec->ucsi->connector) { /* slow to register */
-		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
+	guard(mutex)(&uec->usb_lock);
+	if (!READ_ONCE(uec->ucsi->connector))
 		return;
-	}

-	num = gaokun_ucsi_refresh(uec, expected);
-	if (!num && expected == GAOKUN_UCSI_NO_PORT_UPDATE)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
+	if (!num)
 		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
-	else if (num > 0)
-		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
+	if (num <= 0)
+		return;
+
+	port = &uec->ports[num - 1];
+	gaokun_ucsi_handle_usb_mode(port);
+	port->usb_fallback_pending = false;
+	cancel_delayed_work(&port->usb_fallback);
 }

-/*
- * When inserting, 2 UCSI events(connector change) are followed by USB events.
- * If we received one USB event, that means USB events are not blocked, so we
- * can complelte for all ports, and we should signal all events.
- */
-static void gaokun_ucsi_complete_usb_ack(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_fallback(struct work_struct *work)
 {
-	struct gaokun_ucsi_port *port;
-	int idx = 0;
+	struct gaokun_ucsi_port *port =
+		container_of(to_delayed_work(work), struct gaokun_ucsi_port, usb_fallback);
+	struct gaokun_ucsi *uec = port->ucsi;
+	unsigned long now;

-	while (idx < uec->num_ports) {
-		port = &uec->ports[idx++];
-		if (!completion_done(&port->usb_ack))
-			complete_all(&port->usb_ack);
+	guard(mutex)(&uec->usb_lock);
+	if (!port->usb_fallback_pending || !READ_ONCE(uec->ucsi->connector))
+		return;
+
+	/* A newer connector notification may have moved the deadline. */
+	now = jiffies;
+	if (time_before(now, port->usb_fallback_deadline)) {
+		mod_delayed_work(system_freezable_wq, &port->usb_fallback,
+				 port->usb_fallback_deadline - now);
+		return;
 	}
+
+	port->usb_fallback_pending = false;
+	if (gaokun_ucsi_refresh(uec, port->idx) > 0)
+		gaokun_ucsi_handle_usb_mode(port);
 }

-/*
- * USB event is necessary for enabling altmode, the event should follow
- * UCSI event, if not after timeout(this notify may be disabled somehow),
- * then force to enable altmode.
- */
-static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
+static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec,
unsigned int num)
 {
 	struct gaokun_ucsi_port *port;

-	if (idx < 0 || idx >= uec->num_ports)
+	if (!num || num > uec->num_ports || !READ_ONCE(uec->ucsi->connector))
 		return;

-	port = &uec->ports[idx];
-	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
-		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec, idx);
-	}
+	guard(mutex)(&uec->usb_lock);
+	port = &uec->ports[num - 1];
+	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
+	port->usb_fallback_pending = true;
+	mod_delayed_work(system_freezable_wq, &port->usb_fallback, USB_EVENT_TIMEOUT);
 }

 static int gaokun_ucsi_notify(struct notifier_block *nb,
@@ -391,8 +404,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -402,7 +414,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -437,7 +449,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -523,6 +535,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -548,10 +561,14 @@ static void gaokun_ucsi_remove(struct
auxiliary_device *adev)
 	int i;

 	disable_delayed_work_sync(&uec->work);
-	if (uec->registered) {
+	if (uec->registered)
 		gaokun_ec_unregister_notify(uec->ec, &uec->nb);
+
+	for (i = 0; i < uec->num_ports; i++)
+		disable_delayed_work_sync(&uec->ports[i].usb_fallback);
+
+	if (uec->registered)
 		ucsi_unregister(uec->ucsi);
-	}

 	for (i = 0; i < uec->num_ports; ++i)
 		typec_mux_put(uec->ports[i].typec_mux);


On Mon, 30 Nov 2026 07:41:58 -0600, getfeus@gmail.com wrote:
> Hi,
>
> Changes in v2:
> - Add Cc: stable@vger.kernel.org to both patches, as requested by
>   Heikki Krogerus. No code changes.
>
>
> On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21)
> and USB port updates (0x22) on the same threaded IRQ. The connector
> callback currently waits up to two seconds for an event that this IRQ
> thread would dispatch. Also, a failed port-register read is handled like
> a valid empty mask and can generate a PAN acknowledgment.
>
> Patch 1 validates the EC reply before selecting a port or sending an
> acknowledgment. Patch 2 moves the missing-event recheck to per-connector
> delayed work. A real USB update retires only the matching recheck. The
> existing two-second interval and the first-set-bit policy for a real USB
> event are preserved.
>
> The IRQ wait and the mutable port-count bound were also raised in this
> earlier review:
> https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org
>
> Testing was done against usb-next, building an arm64 Image and modules
> at each commit. To exercise the firmware-facing behavior without moving
> cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
> and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
> two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
> right-port connector change and let the timeout expire: there should be
> one D3 read and no D2 write. Next deliver a real 0x22 with update mask
> 02 and port data 04 00 09 19: the driver should process the right port
> and request an ACK for port index 1. A valid zero mask on a real 0x22
> retains the no-port ACK. These cases replay EC outputs on the host and
> observe the resulting firmware inputs. They do not emulate the EC's
> decision to generate a new interrupt.
>
> The two patches use the existing EC API. The separate EC transport fix
> is needed for the parent to report all short I2C transfers reliably.
> This series does not add speculative firmware ACKs or change DP training.
> The isolated series has been tested in host-side replay. System suspend
> and resume on hardware remain unverified.
>
> OpenAI Codex assisted with source inspection, the fixes, regression tests
> and drafting this series.
>
> Thanks,
> Lee Youngjoon
>
> Lee Youngjoon (2):
>   usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
>   usb: typec: ucsi: gaokun: Defer missing USB events per connector
>
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
>  1 file changed, 85 insertions(+), 53 deletions(-)
>
>
> base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
