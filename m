Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843137;
	b=vZfOeJv44tUIzBckZnUR/5ftV2gOlro2VnsA0v6Dr0WLT1cxU8pk7BRFUkLgnKHS3wyM
	 /Rda9s3OxOYy9pW2znXmozmBu8Cb5QhAsEgfOO/uY87m2O5L88+dBv5TuXHKQPJYp0eqO
	 K0i+ldHmmYY3XC1IhJyyo3o1tc2SC/r22RUFARVMK/sER+sdhY5GYdokQU/JAoZejEp2A
	 BeMQUxOtoX0ALSVukJqwwvQ+jz25IWzEheIUhauk/VOndBtl0DCPHbIigWzcKl9BUefjM
	 l1YlJqZkhvzp9Fjmm5cfpcGsIwW4fM5ZI8V0yExObEg5pTsDmFLsD/W6y23gcLjk4Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D1XrYwWTuehAuEbNeD/ClT3wPUbrvr403J/PKYUzrQg=;
	b=c3vFbmYyRtOhJxAOoUUGhlQLkn0D0qU2CGx1d0g7wgVSonifvtNx3IxWOb7Ji9fH9e8V
	 HLUqclEmRXOHr4uCGgLvZY7+3lrM/kc0zmB4FHaEn49eJlkWz5G2dWtZ9AFigUX+rM9OT
	 0cFM1LItTvE60zu1h1jbMwFivECzFdZNHEJN2ZjU9k/lshs6BBMCiTfl6MCLGWZ+V4W/o
	 xq5ympiEhqQPa+4ic4foQeEhU8fjpLKZr2I0R7r9LQbYB8Cr5euLs8mgL66AC6YRslhne
	 Sx5BZkUhzzYvXlbks/t5TRWS8/vSu3iBNHOMKjFtfrQn/1r3i1MJVtB2affVEjeloaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W30kOe36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8AB606A31F;
	Fri,  1 Jan 2027 22:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W30kOe36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8201F000C4;
	Fri,  1 Jan 2027 22:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798843137;
	bh=D1XrYwWTuehAuEbNeD/ClT3wPUbrvr403J/PKYUzrQg=;
	h=From:To:Cc:Subject:Date;
	b=W30kOe36S4YotURfpHTK8c5L0Yo0N7HKbdCCjflw3V5Q87wYcjC32qeG1H+NQupKt
	 8j5Kl1cu8ltlRGq1qtHUBAI4BCa5bt1b45rgTkbkoWkxSo2cVPdFwp0+PkwuvZ8EQ3
	 BaBHq0PFJbK4AY1uwC3iyFG+joEknAJNM+aSxArl+IY2kbfxo9eGGZ6B3pTVi9SB92
	 EUZ8oAsPlxDW2wpxDCCkk2YTwnAE6KpKLpZdAyL1u2uWPy3my7W1Nyo2L3b7+VLIpA
	 FbQ0xqITT2rRxza5EoHSU7KljJ/90C8CjHAkiWDx42iSGt6qLk4u0VOZukJbJMNKKC
	 Go3ddC0/evO6w==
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
	stable@vger.kernel.org
Subject: [PATCH v2] pwm: gpio: Set the GPIO direction in .request(), not in .apply()
Date: Fri,  1 Jan 2027 17:38:55 -0500
Message-ID: <20270101223855.800667-1-sashal@kernel.org>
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

pwm_gpio_apply() calls gpiod_direction_output(), which can sleep:
gpiolib also sets the drive mode of the pin, and that takes mutexes in
the pin control core if the GPIO chip uses gpiochip_generic_config().
But the PWM chip is marked as atomic, so the PWM core calls .apply()
with a spinlock held, and pwm-ir-tx calls it from a hrtimer. Enabling
the PWM through sysfs on pinctrl-bcm2835 (QEMU's Raspberry Pi 3) gives

  BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
  in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 1, name: init
  [...]
  Call trace:
   [...]
   __mutex_lock+0x5c/0xc20
   mutex_lock_nested+0x20/0x28
   pinctrl_get_device_gpio_range+0x38/0xe8
   pinctrl_gpio_set_config+0x30/0xa8
   gpiochip_generic_config+0x20/0x30
   gpio_do_set_config+0xe4/0x170
   gpiod_direction_output_nonotify+0x64/0x1c4
   gpiod_direction_output+0x2c/0x74
   pwm_gpio_apply+0x74/0x1a8
   __pwm_apply+0x130/0x2ec
   pwm_apply_might_sleep+0x48/0x84
   enable_store+0x80/0xb4
   [...]

If the mutex is contended, the task schedules with the spinlock held,
which can hang the machine.

Set the direction in .request(), which may sleep, and only set the value
in .apply(). The probe function already refuses GPIO chips that are
marked as sleeping, so the PWM chip can stay atomic.

The pin now becomes an output at the request, and an error fails the
request, not the enable. The polarity isn't known yet, so the pin is
set to the level that is read, or to logical 0 if it can't be read,
until the first state change (with pwm-ir-tx, the first transmission).

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 7f61257cd6e1 ("pwm: Add GPIO PWM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

Changes since v1:
- The chip stays atomic, so that pwm-ir-tx keeps driving it from its
  hrtimer. The direction is now set in .request(), as discussed with
  Sean Young.
- New subject.

v1: https://lore.kernel.org/all/20261228181942.662708-1-sashal@kernel.org/

Notes:
- There is no .free(), because the PWM may keep running after pwm_put(),
  as before. That is also why .request() sets the direction only once.
- Open-drain and open-source pins can still sleep in .apply() and in the
  timer, as before: gpiolib switches their direction to set the value,
  and some GPIO chips sleep there.
- Tested in VMs only: on QEMU's Raspberry Pi 3, and on x86 with a test
  module that plays the GPIO and pin controller.

 drivers/pwm/pwm-gpio.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm-gpio.c b/drivers/pwm/pwm-gpio.c
index cffdbcdd6bcc9..de55ec35960f9 100644
--- a/drivers/pwm/pwm-gpio.c
+++ b/drivers/pwm/pwm-gpio.c
@@ -26,6 +26,7 @@
 struct pwm_gpio {
 	struct hrtimer gpio_timer;
 	struct gpio_desc *gpio;
+	bool is_output;
 	struct pwm_state state;
 	struct pwm_state next_state;
 
@@ -97,6 +98,33 @@ static enum hrtimer_restart pwm_gpio_timer(struct hrtimer *gpio_timer)
 	return next_toggle ? HRTIMER_RESTART : HRTIMER_NORESTART;
 }
 
+static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pwm)
+{
+	struct pwm_gpio *gpwm = pwmchip_get_drvdata(chip);
+	int level, ret;
+
+	/* The PWM may still be running if it is requested again. */
+	if (gpwm->is_output)
+		return 0;
+
+	/*
+	 * Setting the direction can sleep, so it can't be done in .apply().
+	 * The polarity isn't known yet: keep the level that is read, or use 0
+	 * if it can't be read.
+	 */
+	level = gpiod_get_value(gpwm->gpio);
+	if (level < 0)
+		level = 0;
+
+	ret = gpiod_direction_output(gpwm->gpio, level);
+	if (ret)
+		return ret;
+
+	gpwm->is_output = true;
+
+	return 0;
+}
+
 static int pwm_gpio_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 			  const struct pwm_state *state)
 {
@@ -116,10 +144,10 @@ static int pwm_gpio_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		int ret;
 
 		/*
-		 * This just enables the output, but pwm_gpio_toggle()
-		 * really starts the duty cycle.
+		 * This just sets the inactive level and catches errors,
+		 * pwm_gpio_toggle() really starts the duty cycle.
 		 */
-		ret = gpiod_direction_output(gpwm->gpio, invert);
+		ret = gpiod_set_value(gpwm->gpio, invert);
 		if (ret)
 			return ret;
 	}
@@ -166,6 +194,7 @@ static int pwm_gpio_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 }
 
 static const struct pwm_ops pwm_gpio_ops = {
+	.request = pwm_gpio_request,
 	.apply = pwm_gpio_apply,
 	.get_state = pwm_gpio_get_state,
 };

base-commit: b25e4944ccb8445706bfbf5163f8166a51a3fb95
-- 
2.53.0

