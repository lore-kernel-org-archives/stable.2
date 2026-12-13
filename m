Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180163;
	b=NMYR6/B4e/VIKIrjC/WRTGol0M5GkNx5SjIsKEX7mNVt6li6HksjAB98lGj2ryEUEEHA
	 +p58VKRbhkLXiMD1iGPmlEubSX33vU+zYW5IGRID2Xwce5TkzpruEhwRexw589wWn2ARi
	 96jZvdVgE9hH1mdOMSEqZZ0Jz7XIS3Bs8lg52cDgxMdLE+v0g2OTte669FjEo8S+6e3FQ
	 ADijKiX0tGV6WXlljFZvHlllwmoy24RmwvpfQEYNeam0LVg2+6SHLIUg86aqMq0nUTIiK
	 Pygp4LEMP2nvg88dMJv4yrP3NY2EQMg9FNBfFVO1eHfy2iTx00thcXTvRToauLvrS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U/izSobH9xSX14ozw07K6Qx8z8OJ/5HZTnyGGhHuTkk=;
	b=MY2T7wS3gDuIKlyPbmOeTQiIGOIGenyrKd9RhDnWH3BJV4wJ0X1kTjxNQsimqvIeufbr
	 jNRw8bEwXudh+IXvPkPWGG4mXk3wqvtBm9qDaXcked3GbJCiTH1vQQEHXT8dPGEwij48C
	 5KBUS1GRA+093fnzIr/P5dNLG5SvFd5Lkw/4ByUPcGCoG+fO+66HUvtLum3UPg9qmJalD
	 XvAEWpoCTE5CHN24OsTfTF2rY12RW0iaga8vSoZUDirSrfApBnrdH8JFj8bOZtuaKTsX3
	 Dl/55e3k6d7/FtSsi1FnNta8VjYtaEcwHdw8Q14FNGCPQhlZ6G7jWdqt3N16MxhVJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krmydagX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EA2606A31D;
	Sun, 13 Dec 2026 16:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krmydagX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BE131F00936;
	Sun, 13 Dec 2026 16:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180162;
	bh=U/izSobH9xSX14ozw07K6Qx8z8OJ/5HZTnyGGhHuTkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=krmydagX3iZ2MKXWDBLaOuM7jkhBItl5ZlObx9zrLwZrY96JffbaLAmoM6A124+V5
	 4gdMvRohl6j2XEv9Y5XhF4FAx5RqqtNdaGYliM8nsYyLU7txrBUi6E08jEnm7b1LKP
	 s3QYB3Hj37qQw315Uw+XceiMfsL4o4ojEfIlhWHsJOonW1NWRj9sDK/WMQNKR0mVEK
	 c0ChXl6dTxwSd9scvBXXrH7llVALZ6rLzTLdqAR/nKetX5xKZS/xdo9e4v6qU/GdT7
	 +JNEzh+HwhTOXZZIdHQgiNU/opU3espmdSxSnHpYPPKtJlhM2xla3Yuew3vNuRPOMX
	 r5pYye6mNaYyw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Song Hui <hui.song_1@nxp.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 7/9] gpio: mpc8xxx: Drop stale remove callback and mask IRQs before free_irq()
Date: Sun, 13 Dec 2026 16:40:34 +0000
Message-ID: <20261213164134.3360665-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213164134.3360665-1-lee@kernel.org>
References: <20261213164134.3360665-1-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mpc8xxx_probe() switched from a chained IRQ handler to
devm_request_irq() with IRQF_SHARED, but mpc8xxx_remove() still calls
irq_set_chained_handler_and_data(mpc8xxx_gc->irqn, NULL, NULL), which
corrupts the shared parent IRQ descriptor for sibling controllers on
unbind.

Drop the stale mpc8xxx_remove() callback and register a devm cleanup
action right after devm_request_irq() to set a teardown flag under
mpc8xxx_gc->lock, mask GPIO_IMR, and acknowledge GPIO_IER before
free_irq() detaches from the shared parent interrupt.  Guarding
mpc8xxx_irq_unmask() with the teardown flag prevents a concurrent
child IRQ consumer from re-enabling GPIO_IMR during unbind while
keeping devres LIFO teardown freeing the IRQ before gpiochip_remove()
and irq_domain_remove().

Fixes: 698b8eeaed72 ("gpio/mpc8xxx: change irq handler from chained to normal")
Closes: https://sashiko.dev/#/bug/linux-0a7973a1-38dd-4b19-9120-a3aa08d02cda
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/gpio/gpio-mpc8xxx.c | 54 +++++++++++++++++++++++--------------
 1 file changed, 34 insertions(+), 20 deletions(-)

diff --git a/drivers/gpio/gpio-mpc8xxx.c b/drivers/gpio/gpio-mpc8xxx.c
index 54ac69f96628..c3c72b3949dd 100644
--- a/drivers/gpio/gpio-mpc8xxx.c
+++ b/drivers/gpio/gpio-mpc8xxx.c
@@ -43,6 +43,7 @@ struct mpc8xxx_gpio_chip {
 
 	struct irq_domain *irq;
 	int irqn;
+	bool irq_teardown;
 };
 
 /*
@@ -134,11 +135,12 @@ static void mpc8xxx_irq_unmask(struct irq_data *d)
 
 	raw_spin_lock_irqsave(&mpc8xxx_gc->lock, flags);
 
-	gpio_generic_write_reg(&mpc8xxx_gc->chip,
-			       mpc8xxx_gc->regs + GPIO_IMR,
-		gpio_generic_read_reg(&mpc8xxx_gc->chip,
-				      mpc8xxx_gc->regs + GPIO_IMR)
-		| mpc_pin2mask(irqd_to_hwirq(d)));
+	if (!mpc8xxx_gc->irq_teardown)
+		gpio_generic_write_reg(&mpc8xxx_gc->chip,
+				       mpc8xxx_gc->regs + GPIO_IMR,
+			gpio_generic_read_reg(&mpc8xxx_gc->chip,
+					      mpc8xxx_gc->regs + GPIO_IMR)
+			| mpc_pin2mask(irqd_to_hwirq(d)));
 
 	raw_spin_unlock_irqrestore(&mpc8xxx_gc->lock, flags);
 }
@@ -320,6 +322,26 @@ static const struct of_device_id mpc8xxx_gpio_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, mpc8xxx_gpio_ids);
 
+static void mpc8xxx_irq_mask_all(struct mpc8xxx_gpio_chip *mpc8xxx_gc,
+				 bool teardown)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mpc8xxx_gc->lock, flags);
+	if (teardown)
+		mpc8xxx_gc->irq_teardown = true;
+	gpio_generic_write_reg(&mpc8xxx_gc->chip,
+			       mpc8xxx_gc->regs + GPIO_IMR, 0);
+	gpio_generic_write_reg(&mpc8xxx_gc->chip,
+			       mpc8xxx_gc->regs + GPIO_IER, 0xffffffff);
+	raw_spin_unlock_irqrestore(&mpc8xxx_gc->lock, flags);
+}
+
+static void mpc8xxx_irq_teardown(void *data)
+{
+	mpc8xxx_irq_mask_all(data, true);
+}
+
 static void mpc8xxx_irq_domain_remove(void *data)
 {
 	struct mpc8xxx_gpio_chip *mpc8xxx_gc = data;
@@ -434,15 +456,11 @@ static int mpc8xxx_probe(struct platform_device *pdev)
 						   MPC8XXX_GPIO_PINS,
 						   &mpc8xxx_gpio_irq_ops,
 						   mpc8xxx_gc);
-
 	if (!mpc8xxx_gc->irq)
 		return 0;
 
-	/* ack and mask all irqs */
-	gpio_generic_write_reg(&mpc8xxx_gc->chip,
-			       mpc8xxx_gc->regs + GPIO_IER, 0xffffffff);
-	gpio_generic_write_reg(&mpc8xxx_gc->chip,
-			       mpc8xxx_gc->regs + GPIO_IMR, 0);
+	/* Mask and ack all IRQs before requesting the shared parent IRQ. */
+	mpc8xxx_irq_mask_all(mpc8xxx_gc, false);
 
 	ret = devm_request_irq(dev, mpc8xxx_gc->irqn,
 			       mpc8xxx_gpio_irq_cascade,
@@ -454,6 +472,11 @@ static int mpc8xxx_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	/* Ensure all GPIO IRQs are masked before free_irq() runs on unbind. */
+	ret = devm_add_action_or_reset(dev, mpc8xxx_irq_teardown, mpc8xxx_gc);
+	if (ret)
+		return ret;
+
 	ret = devm_device_init_wakeup(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init wakeup\n");
@@ -461,14 +484,6 @@ static int mpc8xxx_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static void mpc8xxx_remove(struct platform_device *pdev)
-{
-	struct mpc8xxx_gpio_chip *mpc8xxx_gc = platform_get_drvdata(pdev);
-
-	if (mpc8xxx_gc->irq)
-		irq_set_chained_handler_and_data(mpc8xxx_gc->irqn, NULL, NULL);
-}
-
 static int mpc8xxx_suspend(struct device *dev)
 {
 	struct mpc8xxx_gpio_chip *mpc8xxx_gc = dev_get_drvdata(dev);
@@ -502,7 +517,6 @@ MODULE_DEVICE_TABLE(acpi, gpio_acpi_ids);
 
 static struct platform_driver mpc8xxx_plat_driver = {
 	.probe		= mpc8xxx_probe,
-	.remove		= mpc8xxx_remove,
 	.driver		= {
 		.name = "gpio-mpc8xxx",
 		.of_match_table	= mpc8xxx_gpio_ids,
-- 
2.56.1.987.g2ec0ab4260-goog

