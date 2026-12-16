Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451849;
	b=MxYeDWBVbSqPubk6gkZYioJ+OjkRuuLQXa2Smb03THoNIzpE/eu9Od2nU/I00N6zSYfg
	 CXoKN1OexMx6J9zLbanYB6AizVWAp2h00+j2BcMRuRgPvuWmN9iJAmRdldmh8NIIwMe8t
	 40ICYomwg5WwjpijI6M7bryNM2L/jbz6zsd2c3RIw9gtL6L/EdY9dKiw+1Z2ONqtdvoDB
	 W8bgIqGmKn9D9Ehh2wTrPb1PEPXro3YLfB16OoiOw/9TIDAiGQGXK01QAgNxzjh2EVVQX
	 N6MECU+xdlqom2ksDJDKl+62bG272C9H6QBE+J4LxJVPGPoKszAWCtz+AWZkLeben3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GRdv1kN9QzNK4YjonJHwr4UMC7wVMJf9zx03oZBy4xk=;
	b=M051pDvkRTlZ+Qe/fJWvhyjg23OnJpThY2js9MKG6RYP/mPAb8nJSnIteCWndvXrDTyD
	 pc2S7/wErvjl/RYwBSBb74XE5txUutdE5qX16vT/JEBgJys94q9zCiyfQZXYgRfO0yiOw
	 XzC3yWLF3M5qcOm2KhYOt+E1ievwbmbD9yuCp0MpTmH3A8McqCyMi9kfRxlOmert0KCZu
	 36B+VGWkdZyHXGyiDAZx7AspZG7BIbnq5voHWOwG2kTnx0y/IZifUroK9KVirPiaIw5kl
	 dfHpWbw+fKCrYRSwLObjWYrIKWmbkPhmMjsYL+K4FWu7qtKQvVMBO0/ItkljLNzIsXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcXQCtNs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7044606A680;
	Wed, 16 Dec 2026 20:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcXQCtNs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62181F01566;
	Wed, 16 Dec 2026 20:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451849;
	bh=GRdv1kN9QzNK4YjonJHwr4UMC7wVMJf9zx03oZBy4xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mcXQCtNssYelXFABu6Gp2AoAn6MonRbY3MLDXpD8sBdh9+xLqNJEfI4Kb3fi64S3G
	 0EHrsydYWBIleijHy1gMDA0KOdQdNThZ0M2Vku3CUWzRdm5bGe1mBTT84jCYUNFvFb
	 is+dtmp/5ImKwAb/i4QoAoNDVND7n20xvMTjuG6ZeyUDmIIwFQl00aJfUc58jOt2Ik
	 16ZDxZpTu4bulcqWghqPkRv4+6rFPakW388W4O4cYyw03Jo/vAx+b+FooLpzJWm2yT
	 8QpxT9+hodi5PgBFQIKe76x53DNLAA45PJLKpL46CDmkTUP5p4+hAYdPG2Pt0uIG7D
	 FRXiN87agVaFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Peter Korsgaard <jacmet@sunsite.dk>,
	Laurentiu Tudor <Laurentiu.Tudor@nxp.com>,
	Alex Marginean <alexandru.marginean@nxp.com>,
	Song Hui <hui.song_1@nxp.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] gpio: mpc8xxx: Drop stale remove callback and mask IRQs before free_irq()
Date: Wed, 16 Dec 2026 20:10:20 +0000
Message-ID: <20261216201030.3124056-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216201030.3124056-1-lee@kernel.org>
References: <20261216201030.3124056-1-lee@kernel.org>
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

v3 => v4:
 - Read back GPIO_IER before unlocking in mpc8xxx_irq_mask_all() to
   flush posted MMIO writes before free_irq()

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Add a devm teardown action right after devm_request_irq() to set
   irq_teardown under mpc8xxx_gc->lock, mask GPIO_IMR, and acknowledge
   GPIO_IER before free_irq()
 - Guard mpc8xxx_irq_unmask() with irq_teardown so a concurrent
   consumer cannot re-enable GPIO_IMR during unbind

 drivers/gpio/gpio-mpc8xxx.c | 56 ++++++++++++++++++++++++-------------
 1 file changed, 36 insertions(+), 20 deletions(-)

diff --git a/drivers/gpio/gpio-mpc8xxx.c b/drivers/gpio/gpio-mpc8xxx.c
index 54ac69f96628..19a9534a7f8e 100644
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
@@ -320,6 +322,28 @@ static const struct of_device_id mpc8xxx_gpio_ids[] = {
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
+	/* Flush posted MMIO writes before unlocking. */
+	gpio_generic_read_reg(&mpc8xxx_gc->chip, mpc8xxx_gc->regs + GPIO_IER);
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
@@ -434,15 +458,11 @@ static int mpc8xxx_probe(struct platform_device *pdev)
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
@@ -454,6 +474,11 @@ static int mpc8xxx_probe(struct platform_device *pdev)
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
@@ -461,14 +486,6 @@ static int mpc8xxx_probe(struct platform_device *pdev)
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
@@ -502,7 +519,6 @@ MODULE_DEVICE_TABLE(acpi, gpio_acpi_ids);
 
 static struct platform_driver mpc8xxx_plat_driver = {
 	.probe		= mpc8xxx_probe,
-	.remove		= mpc8xxx_remove,
 	.driver		= {
 		.name = "gpio-mpc8xxx",
 		.of_match_table	= mpc8xxx_gpio_ids,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

