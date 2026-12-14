Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260988;
	b=q9jJxBacTfBR2r7LXAg3JBHobyU67KhCwjPrSSS3fwi6xitIHSECPDsbNGCNfm028m9H
	 csv0eVeS3+77xiyoTBq+qiI5ergq2/Vjb3CXjx870FJi4ZncST6ZKzCE08u4s3gDTuALw
	 qJ5a+OHbUOL8xnNv1fOpMqYZJbaxHOudbNaSwCz/zpls7wLQ+4n8CdoFGci0q7PGrQT4E
	 Qj9kpTvSkcrN8xubti8TsQuKA84ljA0NtgNPgsc63VAwx9coDrLkDS/+d8ONRD+5nfw/G
	 X3+1Co6Aheo+QoBHg2oCFpcDSaqTyXpalpyNNIOq7ptq12yRdyiBoZ6qUAXJYgVFBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CURHerAK0jwtSW0AlaLxxaXJtjG4yGzY61ABx6k89FY=;
	b=0FFtKWrzme/GtyiG0+LMH+Iy9hIRydmvRLHDXZ79khcjGvlY0RQFU6E1nAzN18OK0pzV
	 FK3Kr7uB2ZVeN6hQrJWaWQflujQIxLs/Ovw6m0hdZ/k+8l8GuQ2whmU/MDrtzB0J46tF5
	 5PVzRyJALxJqqIYl8TfH1p8wv9woStKDEQsL3Qij8TjqZ6gQJsAcfHW9FSFQhs/5vJlqA
	 oVwmqviwIds+1yQLWjsfPN8aVyDYhbzCPPzqox6TCBHhbwy6/ClpaxRsSCKgOGoJgMdgM
	 T9iE0/qI3cvBMylDoA+5A3yvqx5Nhp3LiDnkh1xgJdfqjZn/fsd5FFbRDPVbXU8xaWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ahg9ifWD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAF1606A684
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAF1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Ahg9ifWD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso2430346f8f.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260987; x=1797865787; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CURHerAK0jwtSW0AlaLxxaXJtjG4yGzY61ABx6k89FY=;
        b=Ahg9ifWDrxaG94LTAUYg63pAUmCXGpnp1UDc9FwdqAC/o40vMIOS9kT4oRi6CylNOA
         Cst2N/BtTUOMC0M4zq6/KrDx+2ikxEB4bNqOIErwVt4qZZsGOC7LdaE9asgW0+jLlNpz
         x2Q626psUHSfsSFU0kgQnUPHOaHBC4HCDY4H8xR8angtkgEvaVz5ybL+954++M/Y0s1c
         AXnmef3HMKf5Fd6B6AYmVjT/VVmJCkY7vKDbHqoOtWjE3huZ+qGOJHqnwB00KU82vcU6
         gYDsdrlHgkHZOEkEasct54arnFaxjKvg1/6GJTnP7npt931VRY3Y80OE4rU2ktEH+JNA
         Xysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260987; x=1797865787;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CURHerAK0jwtSW0AlaLxxaXJtjG4yGzY61ABx6k89FY=;
        b=D85Wma+aBgjp5WDEtsep00ThLas3PrP/DfjdXCFU4lLiTyuYKbClQZo2uxqvqV0b5A
         rmFyDstJvkB50oPEkv+YMJ11T5zNM1zXzweJe0PLl3RYFexCKBWqwVW0ENbXFZn63div
         0EPi2IddLmKNg1RRHNGTVNmzu86JqN4oBPHeUQEdXnfOLy7jkWiS+v91Vf1/qoUzBmMP
         T75A5AkYRNOCrZAJGKDn8L+WGyOpXVbXSSL2ZejHSFjFshaMZ0nElJ/2S/sCbyNX2EgL
         9JmAtvL95g5wqG5UK+HyB3kv77mfs7kxs+VSEKstAM+a2I3jNgjyMKe48dj3p+YwmyIT
         xhTw==
X-Forwarded-Encrypted: i=1; AL+hErFfu8q3w1pICsfs2TelB0zgy6mLaMF0HuPqHk5KRhHqUhm4YRZBmQjKLZOFOOYXE1wE+BLmDSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEfpAi3MZvifyGDNsZKd1GUHNvXcyTYGptFNH7ZEqv+3cZivba
	RklF/KOM0uDMPFgh7rTDjG/JJZtlDatb63nooDvoHN33lMGP6wJR/8GD6VbxVIq8Axg=
X-Gm-Gg: AZFdTZdyVRl2ZyVUJx6P3I+QEqVCNlNZ0TDy/X73KDM07xzkBvAHhzR/+ntSZMKAHYu
	/obQ5XLwbTcQsJRIL17H0ax2yIN1A2YfiXq+XImkb52S8PhXMMgxx8OB1STPvCltcYJGy1h0KzT
	SVr5WutihdarnuMpUglO01F7f57AGbdsw/qIMDh+UaCCt389bFx3L3IEqOq/zbrMj6V4TjtDw6O
	4V3kNvpbuTbGe8V6NOZpeX4NInns8d9i9gdF6qCEAAdEFzfxKutMS4FVT1KMQLmDAs6WsiUk22J
	zBXXu/VEknZJG/FYGZXMUoVBmreOynRxRyPdiAHmwEnF8jvGGuyJczpdOqo85V890f+kqQfsM7W
	DKAjHRhiEY4pC2n9I1r6YhkZbxvQyjJlpF+cL1FiSlEKdVVBBttG1i9rS288n05njR3AByHKDue
	UeSCjZKGMUnWRmrsRPGbT99ZC72gtcbQ8xiZ6Q10R3pSPyKhOBfcCFkTDM29/20M++y5BQfE7Ra
	6Ydn2kL2cweYE6zD15Ri8VKQ1BT87uF5R+BIWn5ifmT17edENgIPKiWhFqkfUKCHbPCNkevm6a/
	6uXGDh0hvV+EALncVm0lYOFLlQov5LJjREdpCFo56qFDCYYOzZwRa+kDabzkde/UCSsWT0PWVtQ
	YbYQdRr5j3PjmWl8KVrs/3n7Q5CLXi2o=
X-Received: by 2002:a05:6000:2083:b0:48e:f47:273c with SMTP id ffacd0b85a97d-4e4e23bf6d6mr13534112f8f.8.1797260986708;
        Mon, 14 Dec 2026 07:09:46 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:46 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:32 +0400
Subject: [PATCH v4 3/5] gpio: pca953x: Re-check level-triggered lines when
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
Message-Id: <20261214-pca953x-level-reenable-v4-3-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3723; i=alchark@flipper.net;
 h=from:subject:message-id; bh=O0Wk7GEwSCX6E/lmEZEJ0+JVoPku8IgX8l5W9ev2+Bc=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK0P5b70xWLfh2tTd65aErnoxmqJrCUbDB/JX+udf
 WhtopbWlY6JLAxiXAyWYoosc78tsZ1qxDdrl4fHV5g5rEwgQ6RFGhiAgIWBLzcxr9RIx0jPVNtQ
 z9BIx1jHiIGLUwCmuu8Pw//CwAkdn8xzn+TfsF7ZfuuyedVL+7VMT2QvbGZ6+KJvRpUjI8PUqWv
 nlYWrvjIx3XYzRWXnFfPVv3M5i+oW9VYl/1T5k8UFAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A consumer that disables its interrupt until deferred work has cleared
the event finds the line active again on enable if a new event came in
meanwhile, but the expander raises no interrupt for it. A FUSB302 behind
a TCA6416 loses the source's Accept in most USB PD negotiations this way,
and the sink keeps issuing hard resets for tens of seconds.

Wake the IRQ thread to rescan when a level-triggered line is enabled, or
an enabled line becomes level-triggered, so that nested handlers stay
serialized and never run under the locks of whoever enabled it. Hook
.irq_enable rather than .irq_unmask, as the core disables interrupts
lazily, without masking them.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index 977dfb4aea20..a4aa84f93ec9 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -232,6 +232,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	bool irq_level_recheck;
 #endif
 	atomic_t wakeup_path;
 
@@ -840,6 +841,17 @@ static bool pca953x_irq_is_level(struct pca953x_chip *chip, irq_hw_number_t hwir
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
+		chip->irq_level_recheck = true;
+}
+
 static int pca953x_irq_set_wake(struct irq_data *d, unsigned int on)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -872,10 +884,11 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 	struct pca953x_chip *chip = gpiochip_get_data(gc);
 	DECLARE_BITMAP(irq_mask, MAX_LINE);
 	DECLARE_BITMAP(reg_direction, MAX_LINE);
+	bool recheck;
 	int level;
 	int ret;
 
-	guard(mutex)(&chip->i2c_lock);
+	mutex_lock(&chip->i2c_lock);
 
 	if (chip->driver_data & PCA_PCAL) {
 		DECLARE_BITMAP(latched_inputs, MAX_LINE);
@@ -905,7 +918,15 @@ static void pca953x_irq_bus_sync_unlock(struct irq_data *d)
 		pca953x_gpio_direction_input_unlocked(&chip->gpio_chip, level);
 
 out:
+	mutex_unlock(&chip->i2c_lock);
+
+	recheck = chip->irq_level_recheck;
+	chip->irq_level_recheck = false;
 	mutex_unlock(&chip->irq_lock);
+
+	/* The chip only interrupts on input changes: check the levels just enabled */
+	if (recheck)
+		irq_wake_thread(chip->client->irq, chip);
 }
 
 static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
@@ -925,6 +946,9 @@ static int pca953x_irq_set_type(struct irq_data *d, unsigned int type)
 	assign_bit(hwirq, chip->irq_trig_level_low, type & IRQ_TYPE_LEVEL_LOW);
 	assign_bit(hwirq, chip->irq_trig_level_high, type & IRQ_TYPE_LEVEL_HIGH);
 
+	if (!irqd_irq_disabled(d) && pca953x_irq_is_level(chip, hwirq))
+		chip->irq_level_recheck = true;
+
 	return 0;
 }
 
@@ -952,6 +976,7 @@ static void pca953x_irq_print_chip(struct irq_data *data, struct seq_file *p)
 static const struct irq_chip pca953x_irq_chip = {
 	.irq_mask		= pca953x_irq_mask,
 	.irq_unmask		= pca953x_irq_unmask,
+	.irq_enable		= pca953x_irq_enable,
 	.irq_set_wake		= pca953x_irq_set_wake,
 	.irq_bus_lock		= pca953x_irq_bus_lock,
 	.irq_bus_sync_unlock	= pca953x_irq_bus_sync_unlock,

-- 
2.56.1

