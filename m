Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978400;
	b=JOqZGAkb/Fm5o0cND6zAn5uc3RrF+PwpvB6vyPtfjD0QUR1u17dAi9DgszO3k+2/e2uU
	 f8T5eNjDuHm0jPYNrC6WZQdtNuaSjA0DvK+8iXy8vyUf7Pc5PCfgcC0omxJRWvBp8aX9P
	 QPwfBc3LBqVC1oJDnMUYzu4OaHqZF67PLMzbZPkLYjm6YOmr2G7ue4kysVXHFv2NWIy3P
	 SX1OT8iyPCFWAZ5xiVrVmTuqpwM/dTNJWVAFAvI2w7pvk2McB9YeyA3vp8kobkRUXmNOb
	 tHaQm4JFaRlH/DOgfPgVY3fvDuqgleBujQJpvWTwEtfHCWTeN9orX1/O6XWjVlHSULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wkVbYR8JqH1/6iv9yoeSzk6kwDUyzISMxM6xl6sAOGc=;
	b=CD2JhQUzVdOcJNOkm1j/nhb70FNGa2eUQHBSRk/FLjDNB8cz7R7p2wLXJcwVjGrpAE4e
	 8g8AJghoGGaXVAo6cYl2PQwOMir8XJalk6SOcbdgfJYk3f0zpxDbI0pCTiT9KNX2tg1Zu
	 ymcgQgkAJDnW06eMdVZelVzyqxKNr5ucJ4wCmpzLyIItVnEfmGddEvfuSMDK67FT1QpMK
	 PF+r3n2BqNMeuJCzyBgmJPwTdmb1mGurfrMMo6qRlAuNRqYw6GRhNXSu1mO5P7Ef6R1G9
	 jRiz65sx5tgYrP1RFSEsdsayNw0rSFi9E6j2VAsThk887IvPqqQpOnPfg15LOL29eOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=XNGX5c4S;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879A9606A68F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879A9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=XNGX5c4S
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc28257948so5374025e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978398; x=1797583198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkVbYR8JqH1/6iv9yoeSzk6kwDUyzISMxM6xl6sAOGc=;
        b=XNGX5c4S8xnPQ6WiqmS3NqnP7Ctcb8/OrJjlEKgCeg49jvHS9XknrRpw8lZzQzPsSi
         NrEgMKbzmqCBfO2Eu/CdTKn9ak+cSWAYF9lCJ5RQQ4Nkhz5W31sF3yfq9juMKImsqI/c
         JQSULhMA1qnrMedm05SN9E45E8vBQfsNoSA0vGKPUKJ+V8TibAYmYY/0uldaHu+fJZH3
         oRgAV5cQUIiylzHPKF3whOzX3+5FUnxaTjPcQIYjlUxvdFbIRAO3c+bOkTNcUMmQ5fVY
         8iIaqCmjFdWv61NXfKCP5X2CpzTulovd7+MC4eIQScrvyvPIp++Q2JDZJK/THqpakr/1
         1lyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978398; x=1797583198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkVbYR8JqH1/6iv9yoeSzk6kwDUyzISMxM6xl6sAOGc=;
        b=QeKu3iSLEoK//9k0dGWZyWDtBi/w1tVp7bUOqPc7JH0Th1WrQ6m+0e0FkdEaub7fiU
         s9knO2cR9Zj9xU/0WJOzBGUcmHQ5QfoNCl6L2Zxw1NrWsvMqv5rrnO1aCAgs5oBjf7eT
         EWe7SIIrooSUuJFBwFvYFbZANkXlSr8vXpVQ+HnU8V5F6qr4DqjMy3RkH9FIzZjkl5x+
         5LpOxo92td1YDwD8dfKL29Vg5zXLdIfB4DgYRhUAGzhM9GShhh0M4higMZ1WhLDq9iF1
         NB2pPUh/QAp2d33l+KzRyRAiSuuN/GzE+xQk7QRAB8tKCcLS8mes4s48WnEsUqmnuLji
         4TaQ==
X-Forwarded-Encrypted: i=1; AL+hErGk0u4y2Gg9YKXx4x+c9SoGGoqtjzFynQ4QAkNB8D9fm9V3OSl9B2oiw3gyfBgrFTE/TPh7s/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CSLcShwj1z7j7htLBdjAUlXogsFnxwSYtnsFBJ+Ptz98lr0mJ
	nMc4MhuVgM29O2nM+P2ohKaPOJas+/ZnmdCXflkWwMaGn5gKsQewMHbXFRnEvHW3hh0=
X-Gm-Gg: AZFdTZfV18xe4yjw0QFfZ9HgUaniG22nV0fqRoOho6iKDW222T0lc3dtdpaazf9YsOv
	MxHBZZzT9X+dA+2Vg5gw1x1jApNtODYruILwfJwMaQR4qVCh9vvbA1/EQOx3yKiuY8/zFQHivy8
	h/hA6mc+emwc7VoMC60PEOJo0tX3/g7EoimRhg5Cg05yf+ywfnan6VWJ/Tcx/GVxpGjUb9TxkYF
	fz63VoQfyVznEnniCntNPSR0xFWC8NZJdz2FOpQn/35yzPxCB/jjqbDJz2izUKAPOQQ4Tf2848b
	GOH5tq1FV81a+PQS8MaRdhMig4t9VxSOvdHt5Vx7labJ6TfAZSoiiG+YppzrPbn+T2m1Qr8w2Nj
	fPSD/gcHAzyCyGbYkvR1ZHCaqhZDgMt9Us11DBWMFsxHbsWPw7iAiyUNsvAF13cOzm09TzspgUF
	EG30WHoRWcjgUnVZurdJcpINF/lLoK8EyDXlZ2ZgTi7T/SZx/zrZvH/KoXCHmlkg/oQu+fLyHbb
	kE293r4Qs/lFUDimrBGw4w4X3X2fmo78TGxIciu/sVxYHQhcmp9Kz5QkgOqTxe/Z91uhUsGdGLL
	9xkLys5SMiCWdNM04h/etlDHQa10ESHMY0iPZPlPePh6PyaY4gy580qZ082bEy+cPBjk2spV6Zd
	K2KoqzjnnkxvGreRJl6H1eawIMTbnNZk=
X-Received: by 2002:a05:600c:468a:b0:4bc:8f7:5e4c with SMTP id 5b1f17b1804b1-4bc27a0fa13mr29731835e9.16.1796978397613;
        Fri, 11 Dec 2026 00:39:57 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:57 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:34 +0400
Subject: [PATCH v3 3/6] gpio: pca953x: Re-check level-triggered lines after
 their handlers
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-pca953x-level-reenable-v3-3-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5733; i=alchark@flipper.net;
 h=from:subject:message-id; bh=dtvOe/cyqjlAVCCG3vKAybqeQws+lOa070gMEcEqSHc=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7tqmuAUc3ui/wYRtaNL9C1WsHq+Ni8UeJ3le/3sh
 guebO9Wd0xkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVCkUM/+yc12+T4z//55VwkKey8AbL3cLTlzyapHVFNqDbOKE+pJ+RYfPGie/
 m3WQv33VaIWnbHY3vXoZ3vvHYPNr9+ewq1aT3V7gA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The expanders only interrupt when an input changes, so a level-triggered
line still active after its handler raises no new interrupt, and sits
unnoticed until another input changes. A FUSB302 behind a TCA6416 that
handles its interrupt in the IRQ thread stops getting interrupts within
seconds of a burst of USB PD messages.

Rescan the inputs while a handled level-triggered line stays enabled, as
a level-sensitive interrupt controller would raise it again. Do it in the
handler, as an expander nested behind another one has no thread to run
again. Stop once the expander's own interrupt is disabled, as
disable_irq() waits for the handler, and re-check on resume instead by
waking the IRQ thread, which a nested expander does not have.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 89 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index ef560a802ecd..28b3ec2d0061 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -232,6 +232,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	bool irq_level_recheck;
 #endif
 	atomic_t wakeup_path;
 
@@ -834,6 +835,12 @@ static void pca953x_irq_unmask(struct irq_data *d)
 	set_bit(hwirq, chip->irq_mask);
 }
 
+static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_number_t hwirq)
+{
+	return test_bit(hwirq, chip->irq_trig_level_low) ||
+	       test_bit(hwirq, chip->irq_trig_level_high);
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -852,6 +859,17 @@ static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 	return 0;
 }
 
+/*
+ * The chip only interrupts on input changes: scan for levels already active.
+ * An expander whose own interrupt is nested has no thread: a level then waits
+ * for the next input change.
+ */
+static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
+{
+	if (READ_ONCE(chip->irq_level_recheck))
+		irq_wake_thread(chip->client->irq, chip);
+}
+
 static void pca953x_irq_bus_lock(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1036,10 +1054,13 @@ static bool pca953x_irq_pending(struct pca953x_chip *chip, unsigned long *pendin
 	return !bitmap_empty(pending, gc->ngpio);
 }
 
+/* Any scan does a pending recheck */
 static bool pca953x_irq_scan(struct pca953x_chip *chip, unsigned long *pending)
 {
 	guard(mutex)(&chip->i2c_lock);
 
+	WRITE_ONCE(chip->irq_level_recheck, false);
+
 	return pca953x_irq_pending(chip, pending);
 }
 
@@ -1064,17 +1085,70 @@ static bool pca953x_irq_dispatch(struct pca953x_chip *chip, unsigned long *pendi
 	return handled;
 }
 
+/* A level-triggered line just handled and still enabled may still be active */
+static bool pca953x_irq_level_enabled(struct pca953x_chip *chip, unsigned long *pending)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	int level;
+
+	for_each_set_bit(level, pending, gc->ngpio) {
+		struct irq_data *d;
+		int nested_irq;
+
+		if (!pca953x_irq_is_level(chip, level))
+			continue;
+
+		/* Unbinding frees the descriptor under RCU */
+		guard(rcu)();
+
+		nested_irq = irq_find_mapping(gc->irq.domain, level);
+		if (nested_irq <= 0)
+			continue;
+
+		d = irq_get_irq_data(nested_irq);
+		if (d && !irqd_irq_disabled(d))
+			return true;
+	}
+
+	return false;
+}
+
+/* Leave the levels still active to resume */
+static void pca953x_irq_defer_levels(struct pca953x_chip *chip, unsigned long *pending)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	DECLARE_BITMAP(levels, MAX_LINE);
+
+	bitmap_or(levels, chip->irq_trig_level_low, chip->irq_trig_level_high, gc->ngpio);
+	if (bitmap_intersects(pending, levels, gc->ngpio))
+		WRITE_ONCE(chip->irq_level_recheck, true);
+
+	bitmap_andnot(pending, pending, levels, gc->ngpio);
+}
+
 static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 {
 	struct pca953x_chip *chip = devid;
 	DECLARE_BITMAP(pending, MAX_LINE);
+	bool handled = false;
+	bool stop;
+
+	/* The chip only interrupts on input changes: rescan while levels stay active */
+	do {
+		bitmap_zero(pending, MAX_LINE);
+
+		if (!pca953x_irq_scan(chip, pending))
+			break;
 
-	bitmap_zero(pending, MAX_LINE);
+		/* disable_irq() waits for this handler */
+		stop = handled && irqd_irq_disabled(irq_get_irq_data(irq));
+		if (stop)
+			pca953x_irq_defer_levels(chip, pending);
 
-	if (!pca953x_irq_scan(chip, pending))
-		return IRQ_NONE;
+		handled |= pca953x_irq_dispatch(chip, pending);
+	} while (!stop && pca953x_irq_level_enabled(chip, pending));
 
-	return IRQ_RETVAL(pca953x_irq_dispatch(chip, pending));
+	return IRQ_RETVAL(handled);
 }
 
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
@@ -1148,6 +1222,10 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 
 	return 0;
 }
+
+static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1418,6 +1496,9 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	if (chip->client->irq > 0)
 		enable_irq(chip->client->irq);
 
+	/* Any re-check deferred over suspend */
+	pca953x_irq_level_recheck(chip);
+
 	return 0;
 }
 

-- 
2.56.1

