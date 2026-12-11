Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978411;
	b=hfAaUvO+F/V2TfG73ySuJMgfYuQ8M05p+ngot55IyJ8E3oW1Ch8PIQzOMfs8GzcFAvc0
	 IT639/V1Ztxydh21h59h/Hpc5QjCfu5euva6NzyHr1Q8f6ssKCOTUESvrZucssFyApZoa
	 slIk3yvB9jY8sS/NwFuMVXjnF9sPIBrHaFtctaW/dq0K0kwGA/Lj2VAnII1Rrhry6vy67
	 a2jDuDEZPq8yQUSG6Tp4tVji41G6cF5803ULDu6oyTGlf/b1pJtojuI2ewHQFU4ySp3v5
	 MK75Qh/XeCHH4HWTPDRyU1MWNE5PD5fNpBDXh0A+JJcI1BBuInjsjGtUFZwpus7sE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
	b=qI8UKVhXcLJ6DDrAuJY0VK1HBSWtzPi8P8Zo22atR9IeruuYY5Vxn0LnGzX3Myln6xTy
	 C3wJ26VXjjKwg0AQaU6QvcAozuGKnlFQYxjUBFv5QtcFlMu0s0CYzaCxsHtrCOUnCATrc
	 k6mZfy1qLKCoIxDQzxooWubvjb4gr2mrLLyH86ooN6dqNfq2ZH0LJzEVWtx4oLYZarMhq
	 kagMtGYyMpl92D4UWHt0Lilbp7SGl7FsfTCGXOGlxiyEi5Li84TI7r/+pZwsAgf+8TAHy
	 puiIKC7pZQ0GESQlKLR8C3OEe3KqSpQli3u7riwE6O7yN9OTZbgs826embLCLOKilqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A843D606A6AB
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A843D606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=1+ilGG0b
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so5950345e9.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978403; x=1797583203; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=1+ilGG0b9wuo4dVQAXy0YYqT8l4BW/W55vZ/BnlbgttXcBKpO9He1pq9o4NKrxGT3O
         ct3ugdmAVCZPs89Pst1Mpe0kaoXS6gYyjnqG+kY4CPOfWB8RwozgA/czqANyEKtXC/Fd
         nsRLOSIJod1xhU2Uyi0knTCtaCis75YRa6NPGan2IDBHxL73Vcs500MNZIo/XC062Qk1
         2oByh/e50w9vEZH9rRhvE18xsdu8ddc1OUdkAf1VULAnepOZpqgbmVOI1qUgvNvS3le7
         m1PshISBYjZSl3Isct1QI2GWWxiELBw/kAljnWiO/nvkcVa6Jwq1bekley7eWVGekg0t
         GiAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978403; x=1797583203;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTTtazsGZQU0k4gjOI5kLQzrLw4j4oK754bNuCHG64A=;
        b=Uo5V+phX8qeuZsH71f1+g4Ax7JzFWl7ERh4hoPG+G7GPsmV3dFkHkyT3wbk3EvZ524
         OY5Bc3d/cA1RJFfi499GNltBkX+EgJ2aOSIQLWBVjV+z6nKxvFSOb9BmBTvkNmKymI5x
         Kj5Biwk+BUnNlEA+XrEildPElZhHz1CVvN+ol43rOcv9BpIwLEf5y+tBEw0SguEiVQdN
         rdEEIG+y1qe2aYmADNiRmAXpJ83BA8i11WELAjW+7t2zED/Dix0S6bCywMkl8czQiW0S
         c7bQWGgv98aFtgs/7gJ4DJGpD4NrclKF4J0Z/Gywd5vFd+aTyUqUNjtnIxutMzPnYYZS
         d+pg==
X-Forwarded-Encrypted: i=1; AL+hErGibwXyJenMw21KiBqLIIp1pIDNoQDHxgi2OkPvMJik/ljAoO6ELSHzgTIp7gRFGFsze9pNyto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eW8Bzc8g9gDzCaaegIGhu7AfR9wY/nODcli2FQtKV1FZJA7K8
	6Vgp4L3qHyjTLUxRZmjNhe7+12gMj+/4xaoCZkWihAlHeVy3/3UXzdajLiWleNdYd88=
X-Gm-Gg: AZFdTZd5uOqEu6Mb4fEF9zrrFiGWA75JXfJbxTSDcYeSWtDq6n6GU9dkf3VK2ISR5az
	wTP9DAspRk5o6PA9+FZryHcD2P40amak1A2Pcy7GwpXsdwQl8B+wWa8WJMgEuxKgsgHxpUdKBL/
	mZOJs5DXaOjRC9daIWn+TJWoL+pFERlAgB53UtVwOt8TnMmaAQchKHf5OWuaNHwRIi6Ttg38ijR
	eWtdj1YWVO1FIhfPcutgpVrEUWqH2RufKd/MOLIh+E1woWHs+FvbrLXGpa6ZMKZ0pVaSqhNtOJi
	mGJM093wQLk30qzmubCVKlMW/SFavXqpiMP7rP40YNFuXJZjVOqSgvnxcX2bfIBv5JDH5EZ0HXr
	IXKUdPN4pRGBVgMi2FL+dQy0H59lQQt96wBapKXyyB3jSgBDTfqYtVXZk0wzft9S7cAKVqPnnPQ
	Sp2jO7VZZFVRRBTzlupNWrNJ9DdMbsUK7JiOGFf5CXKruoYtpcjTkkh6JJzbU26siwijVP9Vnhg
	fh0wDBnL/qwVAefcUlBYZld1NpQDBqmDkCaGUSXBwEmdMF4ei6TJRx2HHd+ydujw7iTJdP4N5ww
	0Fh7fpmNfGDL5HNlal0TlbyNdSmiXROgryhpf3d/QkzHlVBb7moaRVsyCrK2Qeco8zBTr3Bo87A
	LfefpRy7vWDFHRnWzdFjAH3TmudfxoCo=
X-Received: by 2002:a05:600d:82e1:b0:4bc:2ebe:a29c with SMTP id 5b1f17b1804b1-4bc2ebea73bmr4928635e9.2.1796978402994;
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.40.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:02 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:36 +0400
Subject: [PATCH v3 5/6] gpio: pca953x: Abort suspend for an active
 level-triggered wakeup line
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
Message-Id: <20261211-pca953x-level-reenable-v3-5-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3964; i=alchark@flipper.net;
 h=from:subject:message-id; bh=93TkM8bFpRXRRYxaaRc70DK1i50Rug/qgSl71Pw5PxA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7t6xm1PvEpkwrmjCQ1vcu7EGCyUtSv5XWxbd1RG5
 axAit6EjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY67zbDf/+8S3wxDgcy1/jfuLbknEXqjamNvq45PGWyct+O+3BPaWRkWHj50cP
 fLvcWZjNs2Va3WuZ/QFd46/kKz2tn6js9/PdUMAAA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Record the
levels that the handler's last pass leaves to resume, and abort the
suspend if any of them is a wakeup source.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 47 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index c030bd499607..29e8928a2eaf 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -232,6 +233,7 @@ struct pca953x_chip {
 	DECLARE_BITMAP(irq_trig_fall, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_high, MAX_LINE);
 	DECLARE_BITMAP(irq_trig_level_low, MAX_LINE);
+	DECLARE_BITMAP(irq_level_active, MAX_LINE);
 	bool irq_level_recheck;
 #endif
 	bool suspended __guarded_by(&i2c_lock);
@@ -1144,6 +1146,7 @@ static void pca953x_irq_defer_levels(struct pca953x_chip *chip, unsigned long *p
 	DECLARE_BITMAP(levels, MAX_LINE);
 
 	bitmap_or(levels, chip->irq_trig_level_low, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_and(chip->irq_level_active, pending, levels, gc->ngpio);
 	if (bitmap_intersects(pending, levels, gc->ngpio))
 		WRITE_ONCE(chip->irq_level_recheck, true);
 
@@ -1235,6 +1238,28 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	/* Filled in by the IRQ thread that disable_irq() waits for */
+	bitmap_zero(chip->irq_level_active, MAX_LINE);
+}
+
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	int level;
+
+	for_each_set_bit(level, chip->irq_level_active, gc->ngpio) {
+		int irq = irq_find_mapping(gc->irq.domain, level);
+
+		if (irq > 0 && irqd_is_wakeup_set(irq_get_irq_data(irq))) {
+			pm_system_wakeup();
+			return;
+		}
+	}
+}
+
 #else /* CONFIG_GPIO_PCA953X_IRQ */
 static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 {
@@ -1250,6 +1275,14 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 static void pca953x_irq_level_recheck(struct pca953x_chip *chip)
 {
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
+
+static void pca953x_irq_suspend_noirq(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1529,6 +1562,8 @@ static int pca953x_restore_context(struct pca953x_chip *chip)
 
 static void pca953x_save_context(struct pca953x_chip *chip)
 {
+	pca953x_irq_suspend(chip);
+
 	/* Disable IRQ to prevent early triggering while regmap "cache only" is on */
 	if (chip->client->irq > 0)
 		disable_irq(chip->client->irq);
@@ -1573,7 +1608,17 @@ static int pca953x_resume(struct device *dev)
 	return ret;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(pca953x_pm_ops, pca953x_suspend, pca953x_resume);
+static int pca953x_suspend_noirq(struct device *dev)
+{
+	pca953x_irq_suspend_noirq(dev_get_drvdata(dev));
+
+	return 0;
+}
+
+static const struct dev_pm_ops pca953x_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pca953x_suspend, pca953x_resume)
+	.suspend_noirq = pm_sleep_ptr(pca953x_suspend_noirq),
+};
 
 /* convenience to stop overlong match-table lines */
 #define OF_653X(__nrgpio, __int) ((void *)(__nrgpio | PCAL653X_TYPE | __int))

-- 
2.56.1

