Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031865;
	b=4jTgNLLj0TupmNjZ0JmcLZ5O29jhmjoztIf/q82pMxK40+BYZx0H70zWuWmMaduauk4m
	 fJrnMdn1PVqPOfnwfiZPiUMKOF/qnwDBG6WUlSHWISk5LGf8jduGPWFNeKIztkJ0Ql1W1
	 6BtGteFRpAo74xrZO8Zm2cuXvThh6WNTC8YpbukPEI5mEB6WalgJ9b5M0I023zO0DoNUy
	 IV+5+4rk19zheAubW2v4CXPTTrbRIDUgzGQZORSjHS1zLMcNfPoitl3ofdj75LX/SAHb+
	 9K2VD4L6MEloxqu6I6bzCPGwzpaG+EZZzM2G0nannZgDSBv0dxhvnUYOjIOaeSFgcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031865;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=OnecBYYO9kl9DMGnZsUjJuohkppBT7epvLmqnwpJ8aQ=;
	b=BSsbwRwzFRidk37OtECPGjbxJRaf7++LrZdHiu50Qze37dC0hQLMsaa6MgkXs9kyaInx
	 zqwIWghCSRzHk/6yWI9gQ8RCwc8iJQM1jIBR1U+dKiy/z1AEdtQvewgn2T1n9jvkOkHzH
	 VSDGgp0uIa36h9XVNALE+3tM543Z434Ozxx+810zMFV/CduNb2l7OMweln43bhrHE5XaD
	 hJVwxEymRBT1p3+vOQ5HHjahQ1XIxiBqAAe3tRwkL8guBgA+A17O6OFtgDvndG3SNBAo1
	 cKDbLYODO4++9uH0QToDtZqkq/9j/EHZMY7uRFuHtDcY0pheuj961l9nuc8RjWzluRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qU989V4E;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE72606A320;
	Mon, 30 Nov 2026 09:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE72606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qU989V4E
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D3689C2AC66;
	Mon, 30 Nov 2026 09:44:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF3C86007C;
	Mon, 30 Nov 2026 09:44:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85AE711EA0D1E;
	Mon, 30 Nov 2026 10:44:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796031860; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=OnecBYYO9kl9DMGnZsUjJuohkppBT7epvLmqnwpJ8aQ=;
	b=qU989V4EwT0IxdUyZ4j0kx4SfUgIYt+H00k0yypxZMffeapwS0hmQ89xyrl/NIaxzkfkrS
	mbs2K+sWV7aF0x6KhQ7TerNN2r3xfZ/ei+T+tXqr3Zct/oOih63KnpWWaYb2qzBigUWLHL
	uHXY4PPLljPYy+WTFIAtsfGNhS9aCJetsJYdQKAn7jytu0dUFIRIU0IOoTIXpvKsJs3rqm
	A6tvy6/rO+u934huW4lh2Lj2MaldSCS5ZCfRHZrKNDdvF/pftUHcdHDGHVw/M2ATz3YfhK
	BYk2vXv/b4cMH8KtNbxW1hIMGsBYuB0eTctj6ckTefcd4p2tZvfRwbT9x2VBCg==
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
Subject: Re: [PATCH v4 4/5] pinctrl: upboard: fix I2C pinmux-select set
 CPLD GPIO OUT not function mode
From: Thomas Richard <thomas.richard@bootlin.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
 Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-4-029071f417d5@gmail.com>
References: <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com>
 <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-4-029071f417d5@gmail.com>
Date: Mon, 30 Nov 2026 10:44:11 +0100
Message-Id: <179603185159.2236070.38743708349831159.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> The CPLD I2C pin mode setting through pinmux-select is not correct.
> Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> 
> Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> with `modes` to prevent the value of `mode` from being 0.
> 
> Cc: stable@vger.kernel.org
> Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP boards")
> Signed-off-by: Gary Wang <is0124@gmail.com>
>
> diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
> index b9af6dd93c34..bcd2dae9969f 100644
> --- a/drivers/pinctrl/pinctrl-upboard.c
> +++ b/drivers/pinctrl/pinctrl-upboard.c
> @@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] = {
>  
>  static const struct upboard_pingroup upboard_up_pin_groups[] = {
>  	UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_uart1_modes[0]),
> -	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
> -	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_GPIO_OUT),
> +	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_FUNCTION),
> +	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_FUNCTION),
>  	UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_spi2_modes[0]),
>  	UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2s0_modes[0]),
>  	UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
> @@ -710,7 +710,8 @@ static int upboard_pinctrl_set_mux(struct pinctrl_dev *pctldev, unsigned int fun
>  		return -EINVAL;
>  
>  	for (i = 0; i < grp->grp.npins; i++) {
> -		mode = upgroups[group_selector].mode ?: upgroups[group_selector].modes[i];
> +		mode = upgroups[group_selector].modes ? upgroups[group_selector].modes[i] :
> +		upgroups[group_selector].mode;

Not readable, can you use a if statement instead please.

-- 
Best Regards,
Thomas Richard

