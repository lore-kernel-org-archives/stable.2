Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481984;
	b=WvaJO3KInaAtCVfkzhZYe5cc2WJu8zmJcJ6kXyITV21WqC0cp/Guzu//+e+tNX/Uy7T5
	 pg1imwckz3B5GUna8LyRrzbRuXq0i0mm+n0surp7tND7iJPpcChujceFgqfiwYxXTeFxR
	 dy/b5wNCwaNwpP/BGZN9QTwAIiv2TWOFo7I2zZQoUDoVXZUphQixIVNEizkJJKhuM8v3x
	 absFdjuEFrKhk5lRdzPT8B0xTO0GE9atpeqlULBYPGkORO/r0tL4avxEI0EaurF0Yolef
	 xVMCOUJHOWfqOvVOT4TabsD2QiQo7byMBtIsH29T0npSrQIDgtByaKdNm+eaxo4LNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gEMN/ZatTWBqLSvy1Yfle392hbF6p1k8U/d5L468zc=;
	b=iSSEMMy8Fd/TlA+7n/AX6uzDvcWWv9CUqjSTZxp0j2ZQ/I0E/EfM7Bum01Xl4GyVfMEw
	 xL0+7CH/B9CDuKZ8xEPqC0+4cq4jz/L2vTsFSG7es6aSKcvUPI7rqJqBzVhd8He8KpZj9
	 NU54t9qhOx0N8OL6GleO8rGk/R6Kq9Ecc9HqHKM+Qj7RtYssTXnXRNQu7NBz1VsVw+hGb
	 eB/N6TYCAAiBqSK535onfsBkMOk9DgVw6rSJPzb6rVQDLMnCl2ofNDSN5JoydLJUsBkWW
	 NvPC54/s83ex09Zhu0hLsKNTF8AgStjofCIjTKPyCdoKnhJYoBSc0uKCM5xFveMKEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asLh8Hqk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E668606A31F;
	Mon, 28 Dec 2026 18:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asLh8Hqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF4F1F000D9;
	Mon, 28 Dec 2026 18:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481984;
	bh=5gEMN/ZatTWBqLSvy1Yfle392hbF6p1k8U/d5L468zc=;
	h=From:To:Cc:Subject:Date;
	b=asLh8HqkaAPZhgHJEMmdTKxltaFnfzSBD1jgbpCfauPA+M4TKlq+OGJik3YkxJT7e
	 /9m5fgZRbllaaQt94/fbpaOv7AwrjzdXl16/Hr/r5T++HA+39CCCXxb32CngKVpvaX
	 L9lGAQ+ELmm2saIC1X9kvknbBhrSBvwasEh+pVASxtnf4s/JHz2GIw3pAxBlQWug9d
	 HHs9M0utjWiZ8ZngKnfSeaLW9lg4zY9cSBkkVmx8PmNMzcyLwarCcxHWfSw9kvwyix
	 eESbsIqmM7Vzxndl9a4LUvnfgsaUJOo31w6EUHj6KI71BmwNfyQEmC0/tAs/ZZ0JB1
	 /EJxKwnRML+XQ==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Vincent Whitchurch <vincent.whitchurch@axis.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Andy Shevchenko <andy@kernel.org>,
	Sean Young <sean@mess.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] pwm: gpio: Don't mark the chip as atomic
Date: Mon, 28 Dec 2026 13:19:42 -0500
Message-ID: <20261228181942.662708-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

pwm_gpio_apply() calls gpiod_direction_output() to start the PWM, and
that can sleep. gpiolib also sets the drive mode of the pin, which takes
mutexes in the pin control core if the GPIO chip uses
gpiochip_generic_config(). gpiod_cansleep(), which the probe function
checks, only covers getting and setting the value.

As the chip is marked as atomic, the PWM core calls .apply() with a
spinlock held. Enabling the PWM through sysfs on pinctrl-bcm2835 (QEMU's
Raspberry Pi 3) gives

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  Call trace:
   __mutex_lock
   pinctrl_get_device_gpio_range
   pinctrl_gpio_set_config
   gpiochip_generic_config
   gpio_do_set_config
   gpiod_direction_output_nonotify
   gpiod_direction_output
   pwm_gpio_apply
   __pwm_apply
   pwm_apply_might_sleep
   enable_store

If the mutex is contended, the task schedules with the spinlock held,
which can end in a crash.

Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
sleeping variants, which is less accurate for pwm-ir-tx. No board in the
tree uses either of them with pwm-gpio.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 7f61257cd6e1 ("pwm: Add GPIO PWM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pwm/pwm-gpio.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pwm/pwm-gpio.c b/drivers/pwm/pwm-gpio.c
index cffdbcdd6bcc9..5977cbfbf0e7e 100644
--- a/drivers/pwm/pwm-gpio.c
+++ b/drivers/pwm/pwm-gpio.c
@@ -204,7 +204,6 @@ static int pwm_gpio_probe(struct platform_device *pdev)
 				     dev_fwnode(dev));
 
 	chip->ops = &pwm_gpio_ops;
-	chip->atomic = true;
 
 	hrtimer_setup(&gpwm->gpio_timer, pwm_gpio_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
 

base-commit: 9fc2e359e62c7ec5712215a280cf4e01eeee3d9c
-- 
2.53.0

