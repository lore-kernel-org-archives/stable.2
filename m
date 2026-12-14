Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260986;
	b=eWeFA7qhrK5L4hIhJ8YFGhmQ6Pb2y+vm/ncPPU2DeGsefpP3+X2gpeC4pZ1CfwhqQhuI
	 TgQ+JUS/psN8nDXtJEcDNaaQ2Tt4Y9m2G7Q+sE2hzLmfWgm9dRungefdPyZUa28n6G5na
	 HJmNuZzsPN/BEj3eqsU+/LOsDaR/RZEsgr+Cm+WYq+0j/Mukg0IECoJ1nWpB9CDS1PR88
	 w34vfudM71wMRBpDS6kL4iBE+tb6M10Wws4mjSTDw0+FcvoqlUfKxdOZbWtpPuCW+1K7E
	 u0qO0118SiCjAJmcTjzKqapelAUfGm1Y/JU1Zoh+gANwON1a4RF+UC/0SMf0+b5DMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
	b=F1JbXFFOAnpwle7v9kdEUVS3FBhnijlThk8pzQRO9LSydALCha32+ni3R/NsSjrwMrzZ
	 LVFTm1WAHuEL8ZTRzhVE5ZnCQx8RqLlf2D3HQ24l2mrTYNsxa4/Ja1GqLyntgriOu/2mc
	 EU7H43ADTu3Le234h0NC5T77CIkdSywXR/cDOWFmz0Kp3QAFjOhYOCMxcU52b3Pvy1FzQ
	 2Ciy2jMYrYrVlPzeS7jLte7dQZBGA8DaxBNprqMrIFmN4WmEocNIZakLmo+54EPG34wyp
	 7/Ml+qg7Y0poFGd6LL3r6aJIJhBl8B2eeezdF08xV3bIkQUwhzuNDjUOFeGPDx+D5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="qAW/ItbK";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0B9606A33A
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0B9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qAW/ItbK
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55b2b09e44so521426866b.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260984; x=1797865784; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
        b=qAW/ItbKfzFLMYwt0XG02TCn28N+6OW03wBgEP1FZpAuzXfgV8Ed7L8EIsj7Y0OPft
         BICYjXacwzTfHf0JesC9p9vg0IVArWzObW3hH5DmdRSzkR0/05cB7rePt6sQtmtgJmsV
         6PJ+RRV8cSYdy7t70ZvsqVq0QhRz9GRcVEPWMlyxmdgYfEzjLoIcSHH8p4ZmcIivyKtJ
         h5wjvarO3Wa8+gBaAjUEUryR6miN7LWlTxik+y1wgmstCNG5xAZ8C4Tg2fDlOFVVwk83
         PUiX/oI+d6aJ0/WeksN81Eg7QVY00Wax0E+I11n+JTb9BIYIUz7FwXFK4ZJ3TybmEkuF
         Wrxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260984; x=1797865784;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R8bHw0rObKXsC/NE10VeWcqCHCrE0sfydFpBbYaihUs=;
        b=xUO+k3PhkQ+9CE8H07u2DgXOUoB2rzT3VrTINUG5IrkOWHEt31OqCRmmxZFV/Uxgm9
         K95jYc4ktnyM4MOM4nBzouYenywJGZa7n/AcjLLohoHg/TDRWq6TMgddI4gCiSbuX1pN
         avx440pZgpdW/X/tWpXEDiBn6g/qVNY9wkKQA7X6Jtr+gWOKt982QwlVM8y+TF02/Hxf
         IluaOE9YLy4VojJn6OfW/cZ8Ih25FR7e0ymDOwNm5t79FxLQ0fwGBQNoUqN3PwnGk6M4
         fNAYp4wo4lXixCyjLTretyeV3tn+ZlL4iCkU6roQP072g8iOPx8Z574o3OaswWZcxJuH
         BONA==
X-Forwarded-Encrypted: i=1; AL+hErF0a78rNcS0uECRK6A64jKr4qSZHXHg2VlM8qumqJqYYqS1Aw3V7UEWJbsuJXUqCAhgA9JojC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVgmKJkAqX49gdGrH3i0MuCtj5DzeA0KywQNCejQc3PuQHOwzI
	QAMR0NBxvaLVrYJ1Qtc1JWFDHbWF4bL0MmwVT7Xd4cU2mF9cfsGXRGZzPH+mdzLAa4I=
X-Gm-Gg: AZFdTZeyVZQknvcOMLdUaTlFuCl/LBqF69BsbEMR8D3MUBlWdhfIjh1yprFv9Mi554p
	Kwv3moqJN4i6/Bbl9Jr9PfzYsT4gDjMWHHgfoMBH611MGYtxgu6aGBP1VfNc9gwvY6aDh2ZQHAN
	xL1TZGD5w6UL3CBQ6lXl+GEdmX5AepVsttLh08QJOlxHTsxUIxbEG8Rg0fDw7H5+3isnj0GOB9o
	8L5YUu19+er0WUajsA28hbT3V6ySJcr090+AfS6HRhytOA8Bu5q7TxDTl8/aX5NnGeWR5RiDs9j
	GB8LRs124ISWjRLK+FKOeStUMgAzxIGg1Eppas9L2iawkKJAqg7slbqKuX0eswhdQp5dJu9Vd7G
	9cEXbZHLtTFmVYJn+wI+v92Th6iX3hmJ7wR/fo8PTqf0xi/FS+b02M29/IopvtcEeniyuBpFCBu
	ML/ZQXSYjbNyCT46T9Vla2fcWFQsgFajh5vnG9pS7GMwzoBOtGJA/K2Uz9JrN90iChlGrPsC/XC
	FcbzmWTUOJJBnPJ97IklSHsVpB/j5b4QKN+DVB/e9KDtGruG3o3IK66+O7h87108wD+2S0UeftO
	UcgDPVw08tdf7Zrz5vIX1z/GrarKdgiOthei4mF/OTfVEPs179+K1ZJCvNp3zeVr64Qr9zOH6Si
	xPsLJsc1E0vFDUFp3LdWV6oy0A9GRI2A=
X-Received: by 2002:a17:907:9620:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55f384080dmr411471066b.4.1797260983943;
        Mon, 14 Dec 2026 07:09:43 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:43 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:31 +0400
Subject: [PATCH v4 2/5] gpio: pca953x: Re-check level-triggered lines after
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
Message-Id: <20261214-pca953x-level-reenable-v4-2-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3581; i=alchark@flipper.net;
 h=from:subject:message-id; bh=7yC1EvIS+jw0MwcX9hKsY0ILEr4owF3KkZr4KdTBwBo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2r/rn4bYVEwN+7LznanQs810ZNPOIm8THhqm1A4
 bmdGv7mHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1x8+MDJe6rrz9fnLjrc/6q0REisKU1Y+Ee5y/9XNO8ao/yUJdk1oY/plfXHD
 wwPVs88uhGQ9v5B8q0JyRqCn668iq1sk6XHuZDRkB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The expanders only interrupt when an input changes, so a level-triggered
line still active after its handler raises no new interrupt, and sits
unnoticed until another input changes. A FUSB302 behind a TCA6416 that
handles its interrupt in the IRQ thread stops getting interrupts within
seconds of a burst of USB PD messages.

Rescan the inputs from the handler while a handled level-triggered line
stays enabled, as a level-sensitive interrupt controller would raise it
again. Stop once the expander's own interrupt is disabled, as
disable_irq() waits for the handler, and rescan on resume instead.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 46 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 9fa9e7349844..977dfb4aea20 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -834,6 +834,12 @@ static void pca953x_irq_unmask(struct irq_data *d)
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
@@ -1035,18 +1041,24 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 	struct pca953x_chip *chip = devid;
 	struct gpio_chip *gc = &chip->gpio_chip;
 	DECLARE_BITMAP(pending, MAX_LINE);
+	bool handled = false;
+	bool rescan;
 	int level;
 	bool ret;
 
-	bitmap_zero(pending, MAX_LINE);
+	/* The chip only interrupts on input changes: rescan while a level stays enabled */
+	do {
+		bitmap_zero(pending, MAX_LINE);
+		rescan = false;
 
-	scoped_guard(mutex, &chip->i2c_lock)
-		ret = pca953x_irq_pending(chip, pending);
-	if (ret) {
-		ret = 0;
+		scoped_guard(mutex, &chip->i2c_lock)
+			ret = pca953x_irq_pending(chip, pending);
+		if (!ret)
+			break;
 
 		for_each_set_bit(level, pending, gc->ngpio) {
 			int nested_irq = irq_find_mapping(gc->irq.domain, level);
+			struct irq_data *d;
 
 			if (unlikely(nested_irq <= 0)) {
 				dev_warn_ratelimited(gc->parent, "unmapped interrupt %d\n", level);
@@ -1054,11 +1066,24 @@ static irqreturn_t pca953x_irq_handler(int irq, void *devid)
 			}
 
 			handle_nested_irq(nested_irq);
-			ret = 1;
+			handled = true;
+
+			if (!pca953x_irq_is_level(chip, level))
+				continue;
+
+			/* Unbinding frees the descriptor under RCU */
+			guard(rcu)();
+			d = irq_get_irq_data(nested_irq);
+			if (d && !irqd_irq_disabled(d))
+				rescan = true;
 		}
-	}
 
-	return IRQ_RETVAL(ret);
+		/* disable_irq() waits for this handler: leave the rest to resume */
+		if (irqd_irq_disabled(irq_get_irq_data(irq)))
+			break;
+	} while (rescan);
+
+	return IRQ_RETVAL(handled);
 }
 
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
@@ -1416,8 +1441,11 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 	}
 
 	/* Only once the IRQ thread can read the inputs */
-	if (chip->client->irq > 0)
+	if (chip->client->irq > 0) {
 		enable_irq(chip->client->irq);
+		/* For levels that stayed active */
+		irq_wake_thread(chip->client->irq, chip);
+	}
 
 	return 0;
 }

-- 
2.56.1

