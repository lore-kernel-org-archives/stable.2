Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978409;
	b=aKJbpA1JuKGOQgbR7hrWMMnfOOKC4YoHeUgyzKOmYpPfWGDLWIgde5IN796ZSGrBf7UV
	 7oNKvz45YdImPzdPbauMhrmiCCMxz9iGcLEupBFDk/8DC07AP+4DqwEN+e7wqauUDbo2s
	 8bZHSQeX2dMpb9XrlPb8IPaFVNRLpYQiJB/zlzG0P5w1sQPPsOxaGgDFh5z2oC2+/14UR
	 74OL1Cp7iZLG83AWHNdOC3oyry7ffg5Agw0TDnHHPWFlSh/IEW84EAgT2LEjXIg/OlHo/
	 PTfsIezC6NsNAtGS3ljBUM2iWWT5jXw6tRsmYNV2NM631F2c3F6mbJRysfyWLwOeLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
	b=awyBpZ4Ls4KKRqq7sRuRVVaLMFi7gTu2cg8PXXZGP8uTYcSUOxQZubyNEAxajdu+BWHN
	 BQyCVwF1eMAn2h0BcZCwq/e5bXO9wNG0bzpS/tJrlz3cle5vAK8F1PjoFg6qYusZd0y6P
	 /cgqxpkYt66GbwN6TlBv8mL6WheyMeR3Yc7hm0AU8Riop/R/wFR955rzeQ1MYDId3VA9l
	 LW3sRIRPuNOfQ8ek/oSr6cSVcSEUdIAr9OdyXKP2hJNxc+RFtHwJwoSOiorAihc799lxG
	 tnGeGTyCTAsSSO6DYGf4/KTzWBgia0weyHieDS8dVVJ1g8+7Y33D3fF6fajvNwz5AyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=TmTIGU0A;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57F4606A33F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57F4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=TmTIGU0A
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3413465e9.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978400; x=1797583200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
        b=TmTIGU0Aqoh9xRb01MvV4z/q382/cMUaE/HhtJnYJsGPeRA8cJ8DacN9AW7ShZntHN
         Sl57iqD5M1XekVXdH4Bk8hGHG5XHLeg03UlQSuBJ5a2Sz+8p/7yFFWA4IfWJBg5lKwlW
         oURSY5d9DQ4QAdRnMqJ/cz7McULtETB2af62mGEty/yH4l3PC4cbCkZRynk7Ix5GdbJH
         cF4w2oAwtNMBrMNXzg/3DzZVQhDpYajc/m2WqLwPTqtwxYugLjnIkTsswT6o9N4xZugF
         45jCYZIETO49hrS+xJK4EqkK+xeTNqa3Rh0hyVu+yqzj2glqjA0u2d4AuCiHTHDvbQ+M
         l+4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978400; x=1797583200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyoRx6slV83XPBwhIFoM1y+fEGaTvWrJLBQgr4k5tR8=;
        b=NmNXeJYPRa9CTemOEd/2w0/cmE2B+uQlpQkJ9HyzQa1GIfgDBePK4VXc1e/L1z6kSr
         vYlMGUAi7fpR9V+CdYtxOX8JYQX0kfCtcTAxtteAcvAwDB1iZuW0+fa5F8gJr5RWEaUZ
         pKf2lHEo3iz0MXOILrkab5tJjNO/HrMz8mswUgBzQJq72DRn+pb4gGHmbYKth/O0IpEF
         sZsZtSDiKiyYdMXthEeie4cC3NqfsnxV4oQW7sBKptEg4NTgdVGVfdSh79SRFOViEr58
         o1xj0otYC1fgyIG65yiJYZAV4FhgDrrDEqBUBdJy4xGw7Z/TB1dytYHfuMgZV40uUTy0
         GGeg==
X-Forwarded-Encrypted: i=1; AL+hErGEIOrR305nBp8UFAzJ/fvAxJbvNWHeOZTRzOF8izsigeUi5nDAvYHdETP56Ll7l+FL1HawrTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wHS5LnAAZ8dmmNJ2ugMAunrkNVG3EP8DjhqMs1qSuU0t8sofC
	xZaDAkpNsk5KwX9BBdsfqhXqHpA3H9vmox6uKjub8s4TT5J74cxzLtC1IOAn2Lw7ZIY=
X-Gm-Gg: AZFdTZcHuQzZ8NRqeZ933XqHoUeu2sR4zOND0EsM8f9C9VhuIJm5O2ZDVVqfelx7jBv
	u4+QICE4zX30QQdI6P3XN5G/qpZotfhbs4Q3LTUv8tIX7cljnPGorQIA6xT+1i1iKWuyF+KbQhs
	obOkPj4gCjzx27qRwVTFgnoBPnWaosNEl4OvKs+dMhjiFqHpRBD17H+fGgqu4OiDZC2I9kbO0Tv
	wAreHTkXMJmE8oqPb7oygJGFwQJZM9NhcCdKAbMgCa6oVGkKVeYumlc1Lk04HGqZ0MAqTjS8pYB
	Yv7DviKS2zZlHf2wRqdxxAcRRZ6mmddBn8B0D27GNhTVdxNSckrigUS82l5gb4BhCfR9J6XQq6D
	Us/zkEiyvfMjh1vy8kuDqm571BVkOASTUktP44QjuJI+HP6PVXYtlHYC7/ayooeaaIeS0C6I4tE
	JeiuOAMJkny9+d7xqR4qW1BPRe1LbNrCqo6j2SvKesanfcxSg6Plp77jOScYNAN0UuGR3dJfqzv
	kSdlu2MA5y9GmnxpWMDIzQR4D6W/2t3rk5tTIrZmRaz8megg2B4vQyCVA+cj55pIwsGhR8qivqF
	eRWpY3j3ahxBcUvrPSf1K6xOWXtDdRVUDrWuDXuEABUjcDgrIxBbNEfrTKDN3eumZpI7v/GTGrg
	SRz05S8mGZfh3uvCDW4H25rEGPLyCL8g=
X-Received: by 2002:a05:600c:e557:20b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bc279f8be6mr20107385e9.11.1796978400260;
        Fri, 11 Dec 2026 00:40:00 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:00 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:35 +0400
Subject: [PATCH v3 4/6] gpio: pca953x: Re-check level-triggered lines when
 enabled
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
Message-Id: <20261211-pca953x-level-reenable-v3-4-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4086; i=alchark@flipper.net;
 h=from:subject:message-id; bh=npAi4KvsQ9bpxaj/8L448rhWzWdrlDLfwYzfobZ3dMw=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7vabz81JcWmZCLTvh0bnjZfnZzt0f77R8A+1eWLN
 vH11US1dExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVgoUMfyVvZUSxRgk3ssnPfBJx9f0Jewv16ImXa6sj8y7WdU5nTmBk+HzJSEf
 +0pz3HR8NzqT+1f+wS3Vdx0WhWUVhT7eGVek/4gcA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A consumer that disables its interrupt until deferred work has cleared
the event finds the line active again on enable if a new event came in
meanwhile, but the expander raises no interrupt for it. A FUSB302 behind
a TCA6416 loses the source's Accept in most USB PD negotiations this way,
and the sink keeps issuing hard resets for tens of seconds.

Wake the IRQ thread to rescan when a level-triggered line is enabled, or
an enabled line switches to level triggering, so that nested handlers
stay serialized and never run under the locks of whoever enabled it.
Hook .irq_enable rather than .irq_unmask, as the core disables
interrupts lazily, without masking them. Leave the rescan to resume
while the registers are cache-only.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 28b3ec2d0061..c030bd499607 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -234,6 +234,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
 	bool irq_level_recheck;
 #endif
+	bool suspended __guarded_by(&i2c_lock);
 	atomic_t wakeup_path;
 
 	struct i2c_client *client;
@@ -841,6 +842,17 @@ static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_number_t hwir
 	       test_bit(hwirq, chip->irq_trig_level_high);
 }
 
+static void pca953x_irq_enable(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct pca953x_chip *chip = gpiochip_get_data(gc);
+
+	pca953x_irq_unmask(d);
+
+	if (pca953x_irq_is_level(chip, irqd_to_hwirq(d)))
+		WRITE_ONCE(chip->irq_level_recheck, true);
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -924,6 +936,9 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 
 	pca953x_irq_bus_sync(chip);
 	mutex_unlock(&chip->irq_lock);
+
+	/* Once i2c_lock is free for the IRQ thread */
+	pca953x_irq_level_recheck(chip);
 }
 
 static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
@@ -943,6 +958,10 @@ static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
 	assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL_LOW);
 	assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVEL_HIGH);
 
+	/* A disabled line is re-checked on enable */
+	if ((type & IRQ_TYPE_LEVEL_MASK) && !irqd_irq_disabled(d))
+		WRITE_ONCE(chip->irq_level_recheck, true);
+
 	return 0;
 }
 
@@ -970,6 +989,7 @@ static void pca953x_irq_print_chip(struct irq_data *data, struct seq_file *p)
 static const struct irq_chip pca953x_irq_chip = {
 	.irq_mask		= pca953x_irq_mask,
 	.irq_unmask		= pca953x_irq_unmask,
+	.irq_enable		= pca953x_irq_enable,
 	.irq_set_wake		= pca953x_irq_set_wake,
 	.irq_bus_lock		= pca953x_irq_bus_lock,
 	.irq_bus_sync_unlock	= pca953x_irq_bus_sync_unlock,
@@ -1059,6 +1079,10 @@ static bool pca953x_irq_scan(struct pca953x_chip *chip, unsigned long *pending)
 {
 	guard(mutex)(&chip->i2c_lock);
 
+	/* Cache-only: keep the recheck for resume */
+	if (chip->suspended)
+		return false;
+
 	WRITE_ONCE(chip->irq_level_recheck, false);
 
 	return pca953x_irq_pending(chip, pending);
@@ -1490,6 +1514,7 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 			regcache_cache_only(chip->regmap, true);
 			return ret;
 		}
+		chip->suspended = false;
 	}
 
 	/* Only once the IRQ thread can read the inputs */
@@ -1511,6 +1536,7 @@ static void pca953x_save_context(struct pca953x_chip *chip)
 	/* Only now: disable_irq() waits for the IRQ thread, which takes it */
 	guard(mutex)(&chip->i2c_lock);
 	regcache_cache_only(chip->regmap, true);
+	chip->suspended = true;
 }
 
 static int pca953x_suspend(struct device *dev)

-- 
2.56.1

