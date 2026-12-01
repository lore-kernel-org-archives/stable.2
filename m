Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122360;
	b=s1+QNH/1BFNi0ItUAATSkNNEWxhn8b5saaXRHqDqKyx6LSJueQcr7B1PQpitcBNFfplN
	 Eoe5JM7SSPNnhKzOoY/KtFDAxeLXGj6T2WrlTSNaMoDjZKfhA+VWPKCwtfd/r7qFRe2Kl
	 TK6WrbLm/kQ1Y7QH0etpI3EqJfjZZtqUv5Qsut+OC5W8HlwSM25y36W2cSJzMIZn0Vh+u
	 t49+NggxaUjvE0KPxp/zTRCxN/S+nZbGAdFcCCIzca8WwpRQLKT7lvtWYjXosAurvd2C8
	 w3sR0DF4GwTbsmZTe4A62iR0zPh6ThERD1duKgCaHIyYlfBVYmXocZClzI/IL0dkB4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
	b=bs1G/Pk9IrAHHanqRMU+C12sSNlKMzHU1x+PmlB+BGPQa9GckzI2QmQa9MjcxDNVCl9S
	 xXEXvxZkRCo0iDKE965mcpaHNckmPTLBTRjB0lnbeRozPQ3EUsZYC8u7DeE45ti0EVk8I
	 bjWO42jpos5TP1Gmv/QARofbj5P97JW5Wu+q2b6sX53FnHnOakQXwitpEiIvPgiyv5arz
	 X/4ewzYsH4xxg9tsJwEiJwxTG98VA+4JuWJK4qKJaoz1prZGCqWqjE0T48J3nJNOWNqTp
	 RWzcKXF2iUaz/tdhiwE2ShT58fg5hsYmzf7m0vhT/7eNf7nVjEZjXh4KhaTOFoZGOCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA45606A333
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA45606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-51f2e9e6987so8455071b6e.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:52:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122359; cv=none;
        d=google.com; s=arc-20260327;
        b=rxmqW/e1JVdE/+x6F6CUwfpH57ShxHJlp8N2ZWAN2KWfTHmbgJtyURoW+B33kzDeAr
         ciGu4hmHpm0nY8GdzQBdolwPt5gJx9recOHhObm+oND2TCbjWiX5NVUoncbhSWgfRlhB
         0haFTTtQNfgGJx7naULLuAyxCveVl8ABpDz3LB7HmcIHBLJ8mSd8k+a3GGd90Mfa+wVl
         NT8KcE8JclSf4asSvGShPjn276zSIc47ieTIejwEPlbKJW6NoVuNnioc9rNuscZLP6ZD
         fB02LaB2a17SCxE4LEYbM0EGQJRzKJSc4vbwXyB8oeebMaI6qlW3rP1OkEXKk9bX6+md
         +zfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        fh=b/GG7WBACeJBZwPaHz+Jmkkbz/6zpkcieRBXhizvACQ=;
        b=GxDvbwcUt39s3UPP/ECj5TfyDZQ8n+JkTp5qC6bOv+n5PRFIshEoLbaMuGnGpTBxgu
         niZHdSq9fzWRY+83coU8GD5ZCRgpAbfQpuxX7bwKwByRJQhcJFgIVzRvbBFXpp7QqpzX
         hmF2Bxu5DCJXp1BmjwWji2yQuz4FT1ef86BOAlJpcjuyuVOlU8EYMXCD2jD4lTZvxAlJ
         wWw6NNXs6tmrVpsQ03391va8/4k3DZSbBtSUUCfCFd3kw30Nqg/RBrKjlGZaUnVklP2F
         7S78n7ghXX40VgjCTcmNpgS39bk8SRvE5sq694/BJkc2D/AYhId+tWGOdcX8lGM9ki/D
         qwXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122359; x=1796727159; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=NEfla1zWCYRnjuQiDIGWUeBITPGkXZBmZ+OMTNywgLB6BB//+sXVe8bokP0fu0EHka
         e14krFwuAfPRvH5Jfd48gQs9Fazl0SK4/DWFQ4oap86RMMn+PGVeZd5gvzqf3xPmySGc
         ksyUOtwAXpEtYZOxW1f2az+5Zz0nNKAYp2tfhP3GWPPbCAN+0auZkwOE92BH7sOExv2Y
         G/1RfZKjHo4B6SfZ1QKZ6DMNl98ubp5h2SR4Z8NjvD+SBQpPYiQNuHCxvdAkst/N7+D9
         QQMkLGfxmfeVoBrx4oXAy60u5OPTr/t2OZ/xN3L3m0QCgi3Z+7enLQVRQRLX7CvySIZF
         rj7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122359; x=1796727159;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=rikXeXAHAG1KuVklD7JDgs+LwFJUHVcx/7DNwjpDpC8YLk8swh7TzipGYcEC6rWKzv
         ZyVmRXwSn/996K1tgw8WpuYyfnAN3WWkhR4FJtvEnb8hASa7V7EiuTrx4zMlESmTPFrU
         ZyXFOo6cjGIwKOjhscnOsdPogcG0WcTfuh7gaKHJcSfbdHGFJKJU6SLZhayASXzkFd6/
         Q8swg/vZqlfqRGRenamXiAkRPC1D9GAZHU+GI87vbLUuqXU6SJVmTjBHhvM9SCJqBfKQ
         SMVSHb2duc4o2tKusbpA/2LO2bK+2gZ4EUpKf27ZQZHbKOApg3Ql8mtXDiffMDIOXYOz
         9dcQ==
X-Forwarded-Encrypted: i=1; AL+hErGktKYf8ifVcp04JN/x9tFMLGecOEs2cB7LBA08WH99dJy3l2TUjqePaX4RSwct1LS5uNnVqa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iyQuHMyfGSbew/r6W0ps220pCglmkV9ODhYdfuM2Z8BPC/iXK
	UkIZX1ETJjuj+ed2vxM5kyVpNSBFqV5e3I4xiYdFTzGJ1NwM7QPOVumhoI7+zXaEoiwNiF+nnv+
	wcgEr4y9I7wccGtCZpVSwY+fTv9sjjG0=
X-Gm-Gg: AZFdTZdp9ADl6j3awm1AYcCwlkHAHHiBMS1zzkmo14TZSjMEMfPJKs5D3bmFYDm4MaZ
	5mTgJWlt/Sax1JIR1QLUXYuB334ektNNkbxezqm4SmQvW6M71/+0no+GTt+cp1TklWR1L/H6UZT
	9mfKTh2Z7RJqaJnm6rerqox7+3qcJ9yPwLb7LmRpstikDo94Ry28tkjqPSpJqgXRtUN1idQWeik
	qE8SW/x71zFc3R2FjACBXSc5k2xqppQrXBFBQZb6h4/n5S+vGFySjTOEfq6bEBBTNCZis9anAy2
	3WPZWFt/Ij12vLbkelEBMtMeieKfvKw8GwfZSGHMxNGJJMijmZcAPqI6MuFG0Q2nqFk3qaOx1wv
	NiPgPszJb6WPKLWRpSnCW01bnWakTcxqTXEQL0IkFp3MnjRnrxfssmyytlf+0gM/nS35uOtx3G8
	fm7N79H45+sJ0=
X-Received: by 2002:a05:6808:c123:b0:4b3:3e1:499b with SMTP id
 5614622812f47-57a095fcefcmr22212417b6e.6.1796122359565; Tue, 01 Dec 2026
 02:52:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:52:39 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:52:21 -0500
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
 Tue, 1 Dec 2026 04:52:09 -0600
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Date: Tue, 1 Dec 2026 02:52:39 -0800
X-Gm-Features: Aa3M54omwAYlFMEKwLZpYi1bR3O4EqokubbCr1hrV4Cop-yUBJDcvnNtrMB4PSs
Message-ID: <CA+m4KrAgvrdO6G584aB5MbzA1GssMjTxgNfw3QyW0M+1RyzHvA@mail.gmail.com>
Subject: [PATCH v3 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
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
index ebb58d4f4..f60f3c299 100644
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
@@ -333,56 +339,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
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
@@ -394,8 +407,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -405,7 +417,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -440,7 +452,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -526,6 +538,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -551,10 +564,14 @@ static void gaokun_ucsi_remove(struct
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
