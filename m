Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589481;
	b=bM/KDp6gQ+9J4lcJyz/8fX32BzGnId3jVA2akL7/lgeLt8zpeqP4vtRguIuc7cjbkMrj
	 SD/ZNkiI6B+fF1pWrBGY6UjgD8j4h99jQq7V+h7xz5EyCdKyVZxXM6FnsBEcS3hhkR7bc
	 PFIMIbv3w4TBh5bWfppESBLl7komvf8hNyEQeJub2hxM8d9FBJhuKnzSWTphAYuls4cIr
	 mh0KrcnWaCpldBRCibSEJydqy6Ryd9ZcHweq+otJponfyKZm1Jpvl/CWP1hMBo7DHdWlL
	 2r49Jnt2+uHN00DqMEuGS0N6sUZRJgDIaz0YMZeJ/VsIi/l0ugPwl9OuWplXTwvMo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=62SDFXSS2EzX0sfsA0jIIWkxKoQWTwLe1cp3/QH1/xs=;
	b=qFUmE8PJB6gLZ1Yf+6b2xS+wqi5EIgR80iuw55Me3s3O3g/ubVGk7bBo8NMkyBzloP6s
	 /kFZ7etquwdGrnxl+VCF5UOOJFwZ8XTj3GI/UO1pF5LuTgR9ZPbTZsAvynnH6Rh7a1kPp
	 S0VLO6gGxQcxkfDGFrz5fnNwf1aHT+s32Xxqhh23c9DB2AXgNkTQvLgWMB46nTQSY7m7p
	 Ge2uyyMKfAOqvettArlKZvT4MzWa0QqY25xdw3dONz0GvjQ+SUIZiqccAbFZmzaKXvCJ3
	 uubOtKNRmCSMW2ueDZ9O3XzxvMXmUITuXPVmG0nlQekLDhT+BN2FGNsCvyTNTkTArQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkykbJZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7C1606A335;
	Wed, 30 Dec 2026 00:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkykbJZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656D51F000E8;
	Wed, 30 Dec 2026 00:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589480;
	bh=62SDFXSS2EzX0sfsA0jIIWkxKoQWTwLe1cp3/QH1/xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DkykbJZGUHE8M7ZW5IcApor23uGuxPXuT6B8GvofqZ6qYR0y4xybOzeuNUGZF/tWB
	 OIDm4bF3TU5IHo5Zbybz5nvuBGjWY2FxOWu+k0CwLD2bLOH44Rl0vLhdph0UHFliYt
	 XtMf+kDRLIiUlGWC31itX7VG8PHbYPeyWWRsyP8fCpHmKvEZBsDvFB/x9VlESZrgYi
	 7RaYz9jLuj8dJHWGLXe9DmfogH9zEGRDm1p3FyfLOeH4Kyb5RFrX9r34yGf+zsW22Z
	 0YsSl8aBRj4Rvy4shxstYkwLOS2Xey6wMHY/WxoIBj1Q/0t9P9GUM2jVomfptR4yX4
	 u2gOU7Op0fEzw==
From: Sasha Levin <sashal@kernel.org>
To: Sean Young <sean@mess.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Vincent Whitchurch <vincent.whitchurch@axis.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Andy Shevchenko <andy@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
Date: Tue, 29 Dec 2026 19:11:18 -0500
Message-ID: <20261230001118.1580405-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azQevfW7S56jJ7cP@extorris.mess.org>
References: <20261228181942.662708-1-sashal@kernel.org> <azQevfW7S56jJ7cP@extorris.mess.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 08:57:33PM +0000, Sean Young wrote:
>On Mon, Dec 28, 2026 at 01:19:42PM -0500, Sasha Levin wrote:
>> Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
>> sleeping variants, which is less accurate for pwm-ir-tx. No board in the
>> tree uses either of them with pwm-gpio.
>
>That's really disastrous for pwm-ir-tx; the signal it generates is unreliable,
>specially under load.

The flag was wrong from the start though. 7f61257cd6e1 ("pwm: Add GPIO PWM
driver") set chip->atomic and called gpiod_direction_output() from .apply() in
the same commit, and that call could already sleep back then. So .apply() was
never really atomic.

>How about moving the gpiod_direction_output() out of pwm_gpio_apply() to the
>pwm_gpio_probe() function?

My first version was close to that, but did it in .request(), so the pin is
left alone until somebody uses the PWM:

+static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pwm)
+{
+	struct pwm_gpio *gpwm = pwmchip_get_drvdata(chip);
+	int level, ret;
+
+	/* The PWM may still be running if it is requested again. */
+	if (gpwm->is_output)
+		return 0;
+
+	/* Keep the current level, some chips can't read it back. */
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

.apply() then only sets the value, and the chip can stay atomic. Would you
prefer that?

-- 
Thanks,
Sasha
