Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325014;
	b=JTlwjdUdfi1ke3LTej7VNpJZmfqHeBYkThFCM3Kjlf02OnCnwZbNgeR+72W33qiomWg3
	 UCc3EMyFdqbPtcBjaLGymWYuoHttRpYh1nTnECSIN+5TYNNjQAEi/bS5YHWR2lJnZg7xS
	 YC8DrQOexHRYtyEQRtvEoEowxHI2DRzBHFcpl9GNpcQ1irj9IbG7sl3UKYR4XQuR2PLWD
	 uQGgoswul5wL++JR9cIuGtc9P+C8kDMaxZMTjsYGep9YiEYksyXpZ4vEquX3KzUgbF1mI
	 0pUczv8RdnIe+dK/hYcmwYS0/LP8bqAwYrlPKMLIw0p3HfCyEjEOwdpiPfF8JEUqXvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:Received:MIME-Version:Received:In-Reply-To:
	 References:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
	b=rKg9rc7tkXOTnoxalyyZfLUQyac1kdtWR2nLrRg9kZPhLvT2zl4EL+9vC4gDJIJLnZ05
	 VbmTCiTwgFwpUbHe0yerlB9tV7HK1PAlQu5ZtSt7aniXoOWz6QUHc2Kisvcz6bRj8fYXN
	 5I4cjmiHV4MDRgpZlRjmt7IgL/fCJS8TZmQoqRLEsDMBQjoQwowwJSwOeROZ7gueuJnvY
	 CibCgmhvdIN35yhPfslTytwt3pgzu6GCUl+ZNfAovrlrsxzSzscheGtD7pVwu3GB7xUcx
	 HolwjEWDV0DnrgOzcmeonhKrDrsJtTfZV1j6IRa0FX00paUVlKiATpxLzoV9plLBz0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H/PDFufT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE91360A2612
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE91360A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/PDFufT
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67583c777abso211539d50.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325013; cv=none;
        d=google.com; s=arc-20260327;
        b=ew24lUa/EZT/ZPavaikCeKQEnQlabd+Y9iHQSYsht4q9aKC1nTY7Ii7A1Na3vuba2e
         BXnFG14yub6GtK2CBKEiylCSeEU5JV23DzBb0L7RTG7jFrMUok3IDh5DlQNYWsZO2v14
         ZepU4TqFxBkfq/4jhuFI9wOr+7kjgweEiPPbhd4cec0wWeZNJtQi3AiI1HV3ol3CNkmW
         NUwQOlSnAUU9s0YPVLCfSWGp6Q6yZPOoHegKM94XSenZfV+6fsXmXcYQFOFLtRFEFDMS
         OS7UQrNXYuBb2b/xuUHgoejlBn+4tXQ99Jqc3cflQMPTHcdc8pL0Efe+UinKjhDN5ZQZ
         bhrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        fh=NZneTzuevWlkqvHB9baB8lde4gtMxlAgvZVrGNRTilY=;
        b=HE4phlR2CiFidl5Nqam4NoYoLdF62pJ87Oqq5lo2H5Dk6xvtEqK7pPJStvLrgDLjFB
         OUkg/Dat0UUilZyc98lw1o5EkU3mM/qKWHJCkdMfdy1y4OXuqtqGfE0rUYocoADzFPF/
         xxTlZbqp7l1HQKt0Ynzzo9jcQ4EdzqEEB5D9pQYcFJowpZsDczTwIFCxwtZ0GoUc2fwB
         6t9QFfsfDOkSYASryYxPXHVSnP0oqrLazA+5pM4FGz9Lfka9VjvELil6NgmatRzVAI5E
         qye9TTNawgDASqGjSV2C+6qcDRjnPbnCwFyg2qF0Wp4V/Qctew9obaS6xZ9BXD0ksN7S
         u5rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325013; x=1796929813; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=H/PDFufT1dhURyLEYArv61Gr1xSA5xfDm7eDRN/eGXeFwVGKR//eF1xXnl3MU3D0oG
         OiwJ0EdlikspFm18Gw38Bg2P4/nI5XNm9rfq6G0ngvddDR+RGNpi5AZxEs6CAlhESOfx
         AS+kbGoK9306ETqLIMLSZSf48dZ3nM3HfgphfDl+yeEhetnzOqGCTEVFabzle2IZLV2b
         dgFEBnSEf//Hflbv3PJiGDXAkBAN96wNALxAQwcAGhC6b6WXCFZoacazxfNaUXuU2q+s
         E7eCG/glenJNcPKzkQe7JTyLle6tDlsJsjNPRtCAcg0zUniaFUqgPUhk/h7d0s8o2aR7
         J2xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325013; x=1796929813;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gNwsJ4zmo0gMp38Tjvm5r+eG0gWtRCafovDFGifCycU=;
        b=FhANtm97VimR4gDBi9mgmX7a7x5DsPUO+Lo3P9DHlqGs1zcpA1IB7C0NteyLa8mFpV
         m6xV8ZN+VCAQbfLE4JXppCg9f97+Y2WRm/fe5C3TsHjgIH5c8KB8t+p4kPF3RNnBzZDf
         Uv3+d4v/Y47lY7/iGRc5YXBdkF66dduzkVCoiePpzS9rmWouHOUzMOqHPrr7rFQ8vZ28
         qKrozjAmtdNcZAqOpEccpqk6GlaafX/AaMksF/Nges+f1lUQgH1/IEQXqhykKp26ypxS
         +Wrq+VCX+oRwxda4T4Wt15XOPb9NQ9UaQ2lXXf7mU9683V3oJ6ujiWqoIubrd6WFHwAD
         bY+Q==
X-Forwarded-Encrypted: i=1; AL+hErEPAfUOXvveahgl2AgaDeT4yQkX+vSElI5hmMBHPl98sc1rlF1d8fCrfLLlIOjZNUeoQN5H/40=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i6Frv0NCbycVlhnyhDpdGkQ/QsR3gwvyKQb7DDagUDcnl8LaH
	zx0pSRljpqeWreHLeiNsxd4Ad4RUAdblX+KjOg9I/3QZ9/y60UZZ6Ss+gjjZpILKDaiEw4pIV9l
	wWyYOCk5S3KtQytjqvrmUSpoRAGlvAzY=
X-Gm-Gg: AZFdTZeRjQG691iRPnFqqAw21WkTDHdUW+d3Sutdu3ccf25cxH828ExzVRwgqHeNu3I
	E1819Q6FOrIk4gITEMd8c9zlgu/1Qfki1FLmELrg4RlQWPBKKAYqSj4cBS1GBc2LaiTUuptVydf
	X9J/9b8kPHSHePZTGA+70j36MEtbVS6WHuxEWeY1L66zHEC34NCvEjNAgQGz61oGx9Sj06WvnmG
	PuFYw9ArQEq8FxBB4I4YjJMUu0xPF6pDV6fHQf/OslpKeSxson2p4Am+f72MsJ2JVJPnK6ptAlH
	ofVgLNLDfLG970L93RUCPMxDDCqbUf+u/zjW3+N8wTVzcFCt+Y9+NXVH6iVdLu8wHAPyNcMPNPt
	qXtRJz6ue8jFiHZ3T15VC2YU7Ie+nPfrw+pDKxNPxcIfPar4gOhdK8Z16HaEj8jLCsQ==
X-Received: by 2002:a05:690e:11ca:b0:67c:2350:f9f with SMTP id
 956f58d0204a3-67ecdfa56e4mr1474470d50.45.1796325012531; Thu, 03 Dec 2026
 11:10:12 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:10:11 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:09:35 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:53 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 11:08:36 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 3 Dec 2026 11:08:26 -0800
In-Reply-To: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
References: <CA+m4KrD==FhrmtZtu+U9bjRX2ySxCVu3C43eRbHQ2a=5RC0vTg@mail.gmail.com>
From: Lee Youngjoon <getfeus@gmail.com>
Date: Thu, 3 Dec 2026 11:10:11 -0800
X-Gm-Features: Aa3M54oiaATvQDoz29A7hI8avY5KyJ1ZJVzH27SLnSz7SxjmEAoWMnaYqIxKnuo
Message-ID: <CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com>
Subject: [PATCH v4 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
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
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 22ffc13c4..3ed39c90e 100644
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

@@ -80,7 +83,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -105,6 +110,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -329,56 +335,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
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
-	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_ANY_PORT);
+	if (!num)
 		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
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
@@ -390,8 +403,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -401,7 +413,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -436,7 +448,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -522,6 +534,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -547,10 +560,14 @@ static void gaokun_ucsi_remove(struct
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
-- 
2.53.0
