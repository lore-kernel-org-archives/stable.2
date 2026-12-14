Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260991;
	b=n0PFfGZmSvFqR8hWPX5ijyojrla3Fq5q5+AA7/GN3H6HUfr6bmo3ASf3/OYa7n6XYtMT
	 wL02tg6k8JFoiHOoEUNJmNbg9KBQ3bPz4V3ARK7ISn6TAbKfg4WI+G6mxIzMG++bJkLfM
	 qbGTZuIMLwq+kY6DcWg2qQfjAotUfS8Ef5ZXrgQp/gWKbYSTd8FmCbp34zuP1nLFy4BQT
	 oIsDLDzot50GNBPnI2y2ZWdMbn/+GtHqgsBoS8wKW3vBt2XMwy6RFftecMeTNvsGLToic
	 jCNU6a0CYEUCpk4qDfW58a47pZ9N7eXOwTcuo1mZb0fKbC8h0KY+6A+N34J1sE6AB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
	b=1Sl9w8lwMQ8dH8n3rWxls4DreoUL+pXtGZ3qWajOR9PYkARgI+Kp2J0iWQZzmU4H7h4d
	 Td6lnZfg+uQfQ9cmXaRoVxsz2x1QMbSxVGgpLcJ4veMZOAj5UmFLS/r6ejxl6kgj2qCCo
	 5eN8FIGTWJ2XN4LU8QI0mCySZHc/nu4UNx1r3jlzm0XUU6had68FQBic7fVHROlbxzaqJ
	 ArBVRfiKKHpmI9NruZqd8C56UB4hfmc0iQdw0C7BkpgygTVHVhce3PUVIEDLRTn6dEz9R
	 uxhP++FnH+stYMcU3hPG0Rs33pYWeZlP0ffgGgwOVLCmlP0RRswBO8aJtvW5u8FqHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12501606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12501606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=UlPc1FgW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1865386f8f.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260989; x=1797865789; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=UlPc1FgWkvXpT8sfYuQmONwdqUW6XWzn+D3isVgsrA+9rIOcTf2Pc9TnDliBiz8eNq
         GuxqJcRWqEepqcPbFeocsalLc66UZMhBFYIYxvNY7BeEgWvwhvnlVc+vTkknPlS+UE9f
         WbaF5ZfaXr2x6kbo7bN5FOVRxnDijDoz1jNsXy9aVUUkPJEdXsyGN9ixvYRlgHRqsXuQ
         Yvll1nSqJ/i6SArXYfLzt8zLHHuf+C06BKHCWND50EO2bfI6H1ELABmS9na3eTkPTPCX
         FymKmSpeEJsdE6KNZYWVSruXmLQ0s7QfA00Zm/NRucK3Sn1iohuKjL4uo77YxHk2qVNR
         xiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260989; x=1797865789;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tReRwAo4NCBAdZiOgRzGGM/lNV/LrjBZl8D+ILxughY=;
        b=HXR1+XxP5HcFclIhnoFtSo+/wzQEOIo2g1l4JUF/wTVdKnM8AnDDWkrzVdYT36+i0A
         4RI5P2F4xEFKEO291P+xX3gyYtFmLqZGXLoc08m0k+WdU58U2UxxhCN9I/n+UwIIrXob
         ayFssZk2d1UJGqYKw26Dm004gJ3Q/kyq/blI9nQIka7XRAjKsznO+we9gfY9bAi0S+gd
         qQrrdyZ5uSlTowNdtfRVT4Iiv4dh0p0Epr2oaUxeWm6Lh26u9C8FrMTX3DgKVlBRO6pY
         Zjbz/m06oy7SyqNmD6qehCv2+oc21a83FQmT7cVBzQqFDmzfUcgG9snVVubBv4S6XL/Z
         /0iw==
X-Forwarded-Encrypted: i=1; AL+hErGmjA7S1mWgJlxoHc7Huf5QzUxR5Mitnr5iPkGAw+MJiaTP/ydLDZ+Zh8bGJVQu3GwiWC6NUf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVLYrDya4M0bzY9QrEHZH89HD+p4zDAVeoZZxE2qxS51tSzxGC
	nTCZcR6DMdm7sCO6JBvi43Fmi+YfvF3D42yLeN2EbbvA7PZVGQ5dBXrJkEfOrRDXwBs=
X-Gm-Gg: AZFdTZehmFT27EuNXb1f13H1Mm1sxyCizDLKa5LukMEB0bdrMwNIzDVh6J4DDXy+5ke
	o+LYeV1NtqIsllr67XmVxkjzVZyVHilK2FI07SSuB61CpZ0equ+kDKNo4ZttsLecLJXqOfzkSU2
	ucuYrkjeeCn2+r2FWf3otc/aBkdxSxdLo+UERY/Bj16EJ++OCsz6hmd9hzoQUbTIhIse1JqNDEN
	PxskiYzl3IaEODIoO3OAXo8ld5jlBudfqss64HX2zisMnn6gSfKv0qsZZdDpaALahZ0O9FcfOWW
	hvELzKKOWu6Z1g9QJCcPUgRLsTzdj2sNKdav1ws/v1tONuMJyU7A/H+9i6+4CASuFMTujMHHpVq
	WxmhHnxbkcqDtDGIXcKU3Gomb8vHV43uhzX9b9DrQhFCZpcsB+sNih9BYQ8asKk4QFdXtyOeGN0
	WWll59I7ZdZGkLTOzeCbVTQMfb4k4g7kSQB1jL5QteAPZVuZ8Jek0k3t2gS8Na2msLXsv0WrrYH
	BW9qD1zXyN/08/i0DPj/RijdNxP4a46sI6HajPDtjquQ+iEX7yipiFYKf7bsNGHwVnTdomoXUaN
	/U8xvNJTr+6tDHAbVTJZq2Zy2d2tSTPy5TBmlXl/AH8hA/aG5NWWSe6me8hUUE4FraSV5ofwdWQ
	sUYvhDUpqgevoHxkAylsRjcz4XEIcKwjv
X-Received: by 2002:a05:6000:2888:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e4e61055e7mr14400916f8f.48.1797260989506;
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:49 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:33 +0400
Subject: [PATCH v4 4/5] gpio: pca953x: Abort suspend for an active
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
Message-Id: <20261214-pca953x-level-reenable-v4-4-8ad94586bc57@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2745; i=alchark@flipper.net;
 h=from:subject:message-id; bh=mQMZQH7rTtX49IQ2KYa1rRPS/qcEL7VP23Qi67tGioA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2/YHiua7KrPou77XmRq9NdPBYEefxMmHPT++lpW
 ZdXWpWHOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqhHhGhm73J+zLLedn/zc+7Vw2I/H2gUcHFkwzWKwzrzPuU1/1sxuMDD92lc/
 PN5Dacu3Prcy8qTffz1WoCj78pMvF9s7mtcpH6pkA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A level-triggered wakeup line still active when the expander suspends
raises no new interrupt, so the system sleeps through a wakeup that a
level-sensitive interrupt controller would report at once. Abort the
suspend if the inputs that the handler last read show one, while a level
that changed since then still has the expander's interrupt asserted for
its parent to wake up on.

Fixes: 417b0f8d08f8 ("gpio: pca953x: Add support for level-triggered interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpio/gpio-pca953x.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index a4aa84f93ec9..04f1da2ae10f 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -24,6 +24,7 @@
 #include <linux/regulator/consumer.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/driver.h>
@@ -1171,6 +1172,31 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 	return 0;
 }
 
+/* An active level raises no new interrupt: wake up for it right away */
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+	struct gpio_chip *gc = &chip->gpio_chip;
+	DECLARE_BITMAP(active, MAX_LINE);
+	DECLARE_BITMAP(low, MAX_LINE);
+	int level;
+
+	guard(mutex)(&chip->i2c_lock);
+
+	/* As last seen by the handler: a change since then keeps the interrupt asserted */
+	bitmap_and(active, chip->irq_stat, chip->irq_trig_level_high, gc->ngpio);
+	bitmap_andnot(low, chip->irq_trig_level_low, chip->irq_stat, gc->ngpio);
+	bitmap_or(active, active, low, gc->ngpio);
+
+	for_each_set_bit(level, active, gc->ngpio) {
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
@@ -1182,6 +1208,10 @@ static int pca953x_irq_setup(struct pca953x_chip *chip, int irq_base)
 
 	return 0;
 }
+
+static void pca953x_irq_suspend(struct pca953x_chip *chip)
+{
+}
 #endif
 
 static int device_pca95xx_init(struct pca953x_chip *chip)
@@ -1493,10 +1523,12 @@ static int pca953x_suspend(struct device *dev)
 
 	pca953x_save_context(chip);
 
-	if (atomic_read(&chip->wakeup_path))
+	if (atomic_read(&chip->wakeup_path)) {
+		pca953x_irq_suspend(chip);
 		device_set_wakeup_path(dev);
-	else
+	} else {
 		regulator_disable(chip->regulator);
+	}
 
 	return 0;
 }

-- 
2.56.1

