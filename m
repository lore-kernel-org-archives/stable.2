Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484822;
	b=b+G6UwFoaZsPl1MA6rMX8R/x7/vrDCAwkugZ9TSOc8n2DefdTCoiz41QvdQOZs0RELxP
	 PMsTNuu5yhf5Q8k3egTqoMJIT9jMs2uLCQF7+7lGVHePmCkAIPU2p29SnbiYmwRZY7bcW
	 jTNMfqnLgavc705y4WtALlgVLXCYBGotuzhuZ71dS1jirPefPkgxp0yxuHzhRfCP9sMtL
	 oy+k5qVEo+l3Ka9lzI/onSePQX4+97W+uaCKgnWOofTZ8MdOJkuVAV+dCaT6UEzv41UbO
	 YO5WzQMY9NIww6ZCx+EJYQBthwT8TovK7XA+cFgt+W0QnduzTnk2hUBzZYayhh8a6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=92fAJ1L3ZLKZ4GRyEiSz6ro9brtiPFWDAbjNW50VQIE=;
	b=2hAAU7YOIgbpOkRfCTc++2RfVtLYfq2RoUgcj80TJ03cKqbl9cn0om5u621vDj1KZu7h
	 k08av9VLW5/asej6cO6gnHm/+NYUJ5x/gbG5zgSqvRpjeFyfMov/JPdoeWBR92Bub8MOS
	 OrZ08PjITZg69SW7vrsWgMVEc5pL/KZdQGmNFCDCF3bmqVlg+tvJtUCFayQ7v4HqPCQ2e
	 4j/f2h2FcxNeV/YZ7pZD9jlpqNnIRPXE5givCxmhFSKz7jhBcjdxBUP49g9Wmo0D9kxnl
	 ZfwfC7cdYPZHvPIExdgIidTWMyYjCxhhZCbi6lqG3npiqcPPeXPT3V6185h+lNWddEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMIVgjZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B05D606A68D;
	Mon, 28 Dec 2026 19:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMIVgjZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875431F000DB;
	Mon, 28 Dec 2026 19:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484822;
	bh=92fAJ1L3ZLKZ4GRyEiSz6ro9brtiPFWDAbjNW50VQIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hMIVgjZ8A9UbdMiYEI7i65UUb/QWC61aEdHURRujYnGrQzsIALlksD9c/0xxFhQC4
	 J588z4CYsfmn+RPFk2aOh27d6YL2WP+gbPaoytVtXMRI+/GVER70kr8jmQQOb7BN5r
	 VyQ2v6Qm9OSa8lZNnnClVUDzqb4QJXr1NZeImSP+ytwcqQs25u4qaCCnsn15eFnp4s
	 t8OlE+8qsmC0mmf4kNcaXuR2wZI8utOuMEx9+/ue6t9xzIG5Sorlbsn4+kzP13svi5
	 GZ5C7oDP8scmp+20fHBbcQeETWBVpoYRr16lwAuD1QcF8f6V7eAYCIX9/KKOrrhmff
	 OaJ9lV3YnJr9g==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] pwm: Register the GPIO chip without holding pwm_lock
Date: Mon, 28 Dec 2026 14:06:59 -0500
Message-ID: <20261228190659.818652-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228190659.818652-1-sashal@kernel.org>
References: <20261228190659.818652-1-sashal@kernel.org>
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

With CONFIG_PWM_PROVIDE_GPIO, registering a PWM chip of a waveform
driver hangs if gpiolib requests one of its lines while it adds the GPIO
chip, for example for a GPIO hog. With a hog below an adi,axi-pwmgen
node in QEMU:

  WARNING: possible recursive locking detected
  swapper/0/1 is trying to acquire lock:
  (pwm_lock){+.+.}-{4:4}, at: pwm_request_from_chip+0x84/0xb0

  but task is already holding lock:
  (pwm_lock){+.+.}-{4:4}, at: __pwmchip_add+0x240/0x770

  Call trace:
   __mutex_lock
   pwm_request_from_chip
   pwm_gpio_request
   gpiod_request_commit
   gpiochip_request_own_desc
   gpiod_hog
   gpiochip_add_hog
   gpiochip_add_data_with_key
   __pwmchip_add
   __devm_pwmchip_add
   axi_pwmgen_probe

The probe never returns, which stops the boot if the driver is built in,
and everything that takes pwm_lock later hangs as well. A line shared by
two consumers (CONFIG_GPIO_SHARED) has the same effect.

__pwmchip_add() holds pwm_lock while it calls gpiochip_add_data(), and
both pwm_gpio_request() and pwm_gpio_free() take it.

Register the GPIO chip without pwm_lock, and before the device of the
PWM chip is added, so that a hog gets its PWM before user space can take
it. Only reserve the id of the chip until both are registered, so that
consumers in the kernel don't find a chip whose registration can still
fail. They get -EPROBE_DEFER and are probed again later.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: e7c9b66b1069 ("pwm: Provide a gpio device for waveform drivers")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

The registers in QEMU are plain memory, the kernel was unmodified. No
device tree in the kernel describes such a PWM chip as a GPIO controller,
so this needs an out-of-tree device tree, ACPI or a software node.

 drivers/pwm/core.c | 94 ++++++++++++++++++++++++++++------------------
 1 file changed, 57 insertions(+), 37 deletions(-)

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 91647cbe80e79..597d991b5d19f 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -2450,6 +2450,33 @@ static int pwm_gpio_set(struct gpio_chip *gc, unsigned int offset, int value)
 	return pwm_set_waveform_might_sleep(pwm, &wf, true);
 }
 
+static int pwmchip_register(struct pwm_chip *chip)
+{
+	int ret;
+
+	guard(mutex)(&pwm_lock);
+
+	/*
+	 * Only reserve the id here. Consumers must not find the chip as long
+	 * as its registration can fail.
+	 */
+	ret = idr_alloc(&pwm_chips, NULL, 0, 0, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	chip->id = ret;
+
+	dev_set_name(&chip->dev, "pwmchip%u", chip->id);
+
+	if (IS_ENABLED(CONFIG_OF))
+		of_pwmchip_add(chip);
+
+	scoped_guard(pwmchip, chip)
+		chip->operational = true;
+
+	return 0;
+}
+
 static void pwmchip_unregister(struct pwm_chip *chip)
 {
 	unsigned int i;
@@ -2511,35 +2538,9 @@ int __pwmchip_add(struct pwm_chip *chip, struct module *owner)
 	else
 		mutex_init(&chip->nonatomic_lock);
 
-	guard(mutex)(&pwm_lock);
-
-	ret = idr_alloc(&pwm_chips, chip, 0, 0, GFP_KERNEL);
-	if (ret < 0)
-		return ret;
-
-	chip->id = ret;
-
-	dev_set_name(&chip->dev, "pwmchip%u", chip->id);
-
-	if (IS_ENABLED(CONFIG_OF))
-		of_pwmchip_add(chip);
-
-	scoped_guard(pwmchip, chip)
-		chip->operational = true;
-
-	if (chip->ops->write_waveform) {
-		if (chip->id < PWM_MINOR_COUNT)
-			chip->dev.devt = MKDEV(MAJOR(pwm_devt), chip->id);
-		else
-			dev_warn(&chip->dev, "chip id too high to create a chardev\n");
-	}
-
-	cdev_init(&chip->cdev, &pwm_cdev_fileops);
-	chip->cdev.owner = owner;
-
-	ret = cdev_device_add(&chip->cdev, &chip->dev);
+	ret = pwmchip_register(chip);
 	if (ret)
-		goto err_device_add;
+		return ret;
 
 	if (IS_ENABLED(CONFIG_PWM_PROVIDE_GPIO) && chip->ops->write_waveform) {
 		struct device *parent = pwmchip_parent(chip);
@@ -2556,25 +2557,44 @@ int __pwmchip_add(struct pwm_chip *chip, struct module *owner)
 			.can_sleep = true,
 		};
 
+		/*
+		 * This must be called without pwm_lock: gpiolib requests the
+		 * lines that the firmware hogs in here and frees them again if
+		 * it fails, and both take pwm_lock. It comes before the device
+		 * is added, so that user space cannot take a PWM that is to be
+		 * hogged.
+		 */
 		ret = gpiochip_add_data(&chip->gpio, chip);
 		if (ret)
 			goto err_gpiochip_add;
 	}
 
-	return 0;
+	if (chip->ops->write_waveform) {
+		if (chip->id < PWM_MINOR_COUNT)
+			chip->dev.devt = MKDEV(MAJOR(pwm_devt), chip->id);
+		else
+			dev_warn(&chip->dev, "chip id too high to create a chardev\n");
+	}
 
-err_gpiochip_add:
+	cdev_init(&chip->cdev, &pwm_cdev_fileops);
+	chip->cdev.owner = owner;
 
-	cdev_device_del(&chip->cdev, &chip->dev);
-err_device_add:
+	ret = cdev_device_add(&chip->cdev, &chip->dev);
+	if (ret)
+		goto err_device_add;
 
-	scoped_guard(pwmchip, chip)
-		chip->operational = false;
+	scoped_guard(mutex, &pwm_lock)
+		idr_replace(&pwm_chips, chip, chip->id);
 
-	if (IS_ENABLED(CONFIG_OF))
-		of_pwmchip_remove(chip);
+	return 0;
 
-	idr_remove(&pwm_chips, chip->id);
+err_device_add:
+
+	if (IS_ENABLED(CONFIG_PWM_PROVIDE_GPIO) && chip->ops->write_waveform)
+		gpiochip_remove(&chip->gpio);
+err_gpiochip_add:
+
+	pwmchip_unregister(chip);
 
 	return ret;
 }
-- 
2.53.0

