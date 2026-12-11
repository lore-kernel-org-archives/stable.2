Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978402;
	b=O1vz2pO+RDgT72EaFuGt+RhYxSMUmtYqsqVYHge+3VTDkWdKRA4tXH1LURRCQ0RdJYmS
	 z0AgdDzKm14zM+D58egWNtTV2F/O4INm6yzUSC4lo7fpwPx9VPu+WvCp6M+BCuvX0QvUJ
	 hjov1DrlB5HXXwMXPUH4TAKpDv0YXpPWurBhGm29rzrJH5hiLcAW1V/MS4UUJ+H+K9XY9
	 /qfFCAJsXzD/VkDBr22wGfc/QSH+IwxMLAcowPYVOqXJRgi3ir3mcPa26bb6GuIvUdvoc
	 40pM4pFtFqYGrHjWjK40NvloyBgTJkGIaTjh3ZlNYx+yCQ9dnzBds1t3/rIeI5AeG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uvOuBiiYkns/D/44CaMtPcf7TuFJDkOg4IuAJMr1uaM=;
	b=106P0GWn8BBPYy/mqz0m4OejLotg761eoqguNIIhHwOEMOFXbYv/ThT42CVFuFkadXOm
	 jPqct8I3tDiaOn5SHNtfEIGBcFDbdHwAMXnQW19hFn9VDBATo2Mx04KfNOzWHeHOLNQTa
	 gbbq2pEWuzPedOcL0JHjgl1x6FLtIx5HJBgjdapBG25JgrO2DuZyOPFwAB71TpsGMBCwP
	 uYx5RJrq0ghG2balJHUd0KlaSX6fMfGETv/1MbQc7rhCobK+fIvElBmEW6LM0Zk5beM7k
	 s535b5i9lnUqV4NBttAA9zkh27n4a+DENfqPiP7k69/9dosbIaTzVb7JuRXZfjE/iNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KnZMJkLV;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92770606A69F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92770606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KnZMJkLV
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4965885e9.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978395; x=1797583195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvOuBiiYkns/D/44CaMtPcf7TuFJDkOg4IuAJMr1uaM=;
        b=KnZMJkLVVjZRSk0fshLl/usZhsI3puCEOh/WEGdM+gQzmA3eM4hUgDq4KclNTygvYx
         6GraokJzvQ+Hesg5TNLeEZllXv+ZmmJdYT8vvk0YLdWMzpP2z4uF7meQ+gwr9olgMy/p
         gwHmHlXUqbseyP0iicAitFzUC3ZEu7lFgdyeEGpYT/x4dHxfRNN4i7ImVMq3DQO0EZI/
         kgrgjhMROYuBrQmxTRM7x/Nd9rjorQJBPqoIaNeRpJO6v97Cq2htSd6YNOmfdf7+8x2s
         v2XFu6qmte6cfyi0czTTVN1gKvCURWl71zdoJrqoMtRZYWjQPcZvYrunBGQxujDmkdB2
         NlSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978395; x=1797583195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvOuBiiYkns/D/44CaMtPcf7TuFJDkOg4IuAJMr1uaM=;
        b=qFMktCoG6BRAuLeoored2jZqBa8zP1frV8ZiTFTKCStnFY1C2sf25sRhYrMaD5G+Zn
         el7eNEJeZBnKnvXswfno0Mls+UlsfHBUU5FxVYCj6gEWrNjsajxJkEbWsb6pSdt4KQjE
         PReVVKbP2dLB5i/uOamfFowZWPIOelAz87udBWtq+W1z7A2txugVsf9cLmZ1KG5g28F+
         HPrCi7ZMq2DVyV/9H86ZH+Ey7ClkuxV9Lnkb9pa7D5iBRK8mF/6TJv6hHn9D3ZLeqRZf
         nDOCYNQpw/bIGWLl9OcIZWfwNzTgqjCdNHQE4km8dBPheeM0iWa0ggx7KPRnjTR7XpDK
         om7w==
X-Forwarded-Encrypted: i=1; AL+hErG6VAWKEiaiqiOpW6bpSKoXzlCuUgx1rQhhICDPG5J3HpJVT4jJLLhidxnT/HwE8vow/Y264Eo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c5OsiRIKBDGj9kcscpWTSZej50mfViB785exKdB7hDnhv7EPy
	y371fccSLiW1Tl68REeIWY48Kl7Q9glkHDGi/O9odR/ctZqsHtChuOgPJNzjDsJcI/M=
X-Gm-Gg: AZFdTZdIk02cmJLa0a/P+Ybo2p5IP7Y8ML+2FVnckugOVpYmBMtluCrq7F0QS6CuT6h
	prhPogSklVNvBe5K5o4uzIPI3v9Pljf9IURzUV163ac7OWhpxG4QEgaZHH+QZVb8lhKeguWGICp
	OAr8FsLYCQ0sVYgcHrOV3LJ36qHEpHKCkaN49D/wkEqkzidFTOuawArv1nIfEFcwMhUWvm5CBBB
	w5nAY8dU5h79UTvUbbFUowkaVAnVy5+SeVtERgCBgjOEOJA125iYUSeu2i7MuZ437SwbleRzZzc
	iZdDqh5MVRBQK+3wKf4Cgl+/OHUd9FCqhtVRuakjMrxynFr1E8ESoXjG5SHw16dRNBHvRt7nt02
	0+j7TLURv3RYIsAPaAp4FS6ejJgenQ7NsoDWBUW9jdaBqTW1vqK7o99Yc6zALLyB3DOC/YIBCaB
	gQ77RiahFN5qAdkBFXneCLKxSAJ6lSXkTTBBSMB8IU2P7GvivrOk7VAYWzPuy3ZvDCT6KnTpya7
	S2SkQPLh1I7oA7CSUXxKN7zUDZq/T3Vk16EbWmlNS4IOaYjAa3HEXydQujj7zRdHfCqmv6N3+Gq
	reDFT/vMgARdi5nNrpBcN/IYijcD2NG91xvUoeTLpyBoGeugIQxyR/dZo80Dwak4UO0f7Nb5m/h
	o9aVSCYjWhOaEGzLFE6oLfNjyP01iBCQ=
X-Received: by 2002:a05:600d:11a:b0:4bc:222d:fc13 with SMTP id 5b1f17b1804b1-4bc2799f866mr24789745e9.4.1796978394975;
        Fri, 11 Dec 2026 00:39:54 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:39:54 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:33 +0400
Subject: [PATCH v3 2/6] gpio: pca953x: Split the IRQ handler and bus sync
 into helpers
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
Message-Id: <20261211-pca953x-level-reenable-v3-2-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4069; i=alchark@flipper.net;
 h=from:subject:message-id; bh=KmJ0q5OF36piAAnuAq6zREexlh+eA1F5fSlhTTW/BQ4=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7u6+szr5IgtQVxXq/hZyq3uqs+cvFmGRetgvoHvC
 /FZs4/wdExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVdUGMDGsYztcJZ8mWr7Oay7+yoXpzcFSyQ+FKhwkfFnZkvsx7/ZHhv8fr/zL
 2i71DVz/dkHDH91ph99trk5errP2jtyxApbSRjw0A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Re-checking level-triggered interrupts needs the handler to scan and
dispatch more than once, and bus_sync_unlock to wake the IRQ thread once
both of its locks are dropped. Split those steps into helpers first, so
that the fixes that follow change only what they need to.

No functional change.

Cc: stable@vger.kernel.org # needed by the next three patches
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 66 ++++++++++++++++++++++++++++-----------------
 1 file changed, 41 insertions(+), 25 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 1af8af80dc90..ef560a802ecd 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -860,10 +860,10 @@ static void pca953x_irq_bus_lock(struct irq_data *d)
 	mutex_lock(&chip->irq_lock);
 }
 
-static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
+static void pca953x_irq_bus_sync(struct pca953x_chip *chip)
+	__must_hold(&chip->irq_lock)
 {
-	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
-	struct pca953x_chip *chip = gpiochip_get_data(gc);
+	struct gpio_chip *gc = &chip->gpio_chip;
 	DECLARE_BITMAP(irq_mask, MAX_LINE);
 	DECLARE_BITMAP(reg_direction, MAX_LINE);
 	int level;
@@ -888,7 +888,7 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 	/* Switch direction to input if needed */
 	ret = pca953x_read_regs(chip, chip->regs->direction, reg_direction);
 	if (ret)
-		goto out;
+		return;
 
 	bitmap_or(irq_mask, chip->irq_trig_fall, chip->irq_trig_raise, gc->ngpio);
 	bitmap_or(irq_mask, irq_mask, chip->irq_trig_level_high, gc->ngpio);
@@ -897,8 +897,14 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 	/* Look for any newly setup interrupt */
 	for_each_andnot_bit(level, irq_mask, reg_direction, gc->ngpio)
 		pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, level);
+}
 
-out:
+static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct pca953x_chip *chip = gpiochip_get_data(gc);
+
+	pca953x_irq_bus_sync(chip);
 	mutex_unlock(&chip->irq_lock);
 }
 
@@ -1030,35 +1036,45 @@ static bool pca953x_irq_pending(struct pca953x_chip *chip, unsigned long *pendin
 	return !bitmap_empty(pending, gc->ngpio);
 }
 
-static irqreturn_t pca953x_irq_handler(int irq, void *devid)
+static bool pca953x_irq_scan(struct pca953x_chip *chip, unsigned long *pending)
+{
+	guard(mutex)(&chip->i2c_lock);
+
+	return pca953x_irq_pending(chip, pending);
+}
+
+static bool pca953x_irq_dispatch(struct pca953x_chip *chip, unsigned long *pending)
 {
-	struct pca953x_chip *chip = devid;
 	struct gpio_chip *gc = &chip->gpio_chip;
-	DECLARE_BITMAP(pending, MAX_LINE);
+	bool handled = false;
 	int level;
-	bool ret;
 
-	bitmap_zero(pending, MAX_LINE);
+	for_each_set_bit(level, pending, gc->ngpio) {
+		int nested_irq = irq_find_mapping(gc->irq.domain, level);
 
-	scoped_guard(mutex, &chip->i2c_lock)
-		ret = pca953x_irq_pending(chip, pending);
-	if (ret) {
-		ret = 0;
+		if (unlikely(nested_irq <= 0)) {
+			dev_warn_ratelimited(gc->parent, "unmapped interrupt %d\n", level);
+			continue;
+		}
 
-		for_each_set_bit(level, pending, gc->ngpio) {
-			int nested_irq = irq_find_mapping(gc->irq.domain, level);
+		handle_nested_irq(nested_irq);
+		handled = true;
+	}
 
-			if (unlikely(nested_irq <= 0)) {
-				dev_warn_ratelimited(gc->parent, "unmapped interrupt %d\n", level);
-				continue;
-			}
+	return handled;
+}
 
-			handle_nested_irq(nested_irq);
-			ret = 1;
-		}
-	}
+static irqreturn_t pca953x_irq_handler(int irq, void *devid)
+{
+	struct pca953x_chip *chip = devid;
+	DECLARE_BITMAP(pending, MAX_LINE);
+
+	bitmap_zero(pending, MAX_LINE);
+
+	if (!pca953x_irq_scan(chip, pending))
+		return IRQ_NONE;
 
-	return IRQ_RETVAL(ret);
+	return IRQ_RETVAL(pca953x_irq_dispatch(chip, pending));
 }
 
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)

-- 
2.56.1

