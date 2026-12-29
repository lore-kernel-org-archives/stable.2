Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577862;
	b=KpE+OihxzEDrdRoOubmgJLczxLm10pwNbG8RVYp9Z9aGlhw1ZMoslVS1Wu2i1KkMJK7N
	 FmCy3DfqD/xuTJZ3JXJdLGZiPyT3An3Hl5mGMKNajeEbulrdduRUAY69+ByLdKDL8yer2
	 3k5k5tjrL0uEhLfrjAgxlAQ66wHxlPRpsxTVyWuqYjxtxayv0Sr0Q5aWlsqjM/u8MPL4G
	 mjb/kfLYSFD5tQEG4iLbvoJQT2ZkYpty4rVqaTbVeIpPetaxBtDuLl+RhwUSsrkyExkS1
	 DgaRH475B2iIexS2szC/La9Jrm0HmXm4h7kCS95bVYV1oYKnBdX7MO7qWQQHtqOK8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577862;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+KqdKx/MQcBJN878hIIlBMBXz+xIaDCNoMtGOQl0b58=;
	b=uLlzhkVAP2KPDWC8sDJ5g77QDMm9kVfSPutKjNqlXO8EcuZcleG5VK1kSrh2gsIqoJNH
	 bH4Sgx5KrmJrOK5guPZxdxd7KOIO04w0pmBUM34c6eFi2s2tkNn+nM/8C3TlLnYAPBIyF
	 boiiLGZTViCL5fCZ5izUw0rCv8g5iukNN1TqJZrnq6xOrHRkR/zjhC7vOt0mBmJqBmyZB
	 IEtTSMGgA7drKvt7gT6JURPbyxxYyylzoKnTaZWHw4vcOK3OMUAJfLz3msxdo86vxVpVi
	 VfKvipTZS+5W5szfv5NQe+CoJeV8UJrZngb1APXGaR/yQ5EQMpkapKr5XsukoxJAZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=HIHnxAPi;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DC7606A31F;
	Tue, 29 Dec 2026 20:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=HIHnxAPi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798577853; bh=DYi45hYVpb6ogvC/SaZZpnCQWyyfqGLDhXwDMPGfAEY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HIHnxAPidiGqukKlh1BGGXC+cIUQ8G6QN3OeO5+tOZVzM/qR8ZQy1GEQqAsjbWhMJ
	 kqiU3qXmb8K1OAcIqVUStAe7qzhAP3958l40MSE5WhOOu//Bs80Aw+JEFNKQKsS4D+
	 f/LGXnyu/lFspUTAUAdZ99HbxsGynlLwKs4sBG9zSGM9+iy9KjBtAMP5H1nJKGMU4f
	 E825VXjwddHjuljqGBI/OnAtlCuCe7a+28KcXgG2aXmVyVM5SW5/9zqnhzall4oEJu
	 OONTTTdrATrPOu6qSWe9oIVBM3y6iIKcPueyCDiuLT2E0HSs2GF56qg1vHOWxea9f/
	 KOFcOMIqOxI0A==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id E898340B2C; Tue, 29 Dec 2026 20:57:33 +0000 (GMT)
Date: Tue, 29 Dec 2026 20:57:33 +0000
From: Sean Young <sean@mess.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Vincent Whitchurch <vincent.whitchurch@axis.com>,
	Stefan Wahren <wahrenst@gmx.net>, Andy Shevchenko <andy@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
Message-ID: <azQevfW7S56jJ7cP@extorris.mess.org>
References: <20261228181942.662708-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228181942.662708-1-sashal@kernel.org>

On Mon, Dec 28, 2026 at 01:19:42PM -0500, Sasha Levin wrote:
> pwm_gpio_apply() calls gpiod_direction_output() to start the PWM, and
> that can sleep. gpiolib also sets the drive mode of the pin, which takes
> mutexes in the pin control core if the GPIO chip uses
> gpiochip_generic_config(). gpiod_cansleep(), which the probe function
> checks, only covers getting and setting the value.
> 
> As the chip is marked as atomic, the PWM core calls .apply() with a
> spinlock held. Enabling the PWM through sysfs on pinctrl-bcm2835 (QEMU's
> Raspberry Pi 3) gives
> 
>   BUG: sleeping function called from invalid context at kernel/locking/mutex.c:623
>   Call trace:
>    __mutex_lock
>    pinctrl_get_device_gpio_range
>    pinctrl_gpio_set_config
>    gpiochip_generic_config
>    gpio_do_set_config
>    gpiod_direction_output_nonotify
>    gpiod_direction_output
>    pwm_gpio_apply
>    __pwm_apply
>    pwm_apply_might_sleep
>    enable_store
> 
> If the mutex is contended, the task schedules with the spinlock held,
> which can end in a crash.

Nice find, that's obviously a problem that needs fixing.

> Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
> sleeping variants, which is less accurate for pwm-ir-tx. No board in the
> tree uses either of them with pwm-gpio.

That's really disastrous for pwm-ir-tx; the signal it generates is unreliable,
specially under load. 

pwm-gpio.c does check gpiod_cansleep() and gives a probe error if the gpio
is one that absolutely needs to sleep.

How about moving the gpiod_direction_output() out of pwm_gpio_apply() to the
pwm_gpio_probe() function?

> Found while analysing a report from slockdep, a static lock-order checker.

Good find but I don't think the solution is workable.

Thanks,

Sean

> 
> Fixes: 7f61257cd6e1 ("pwm: Add GPIO PWM driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  drivers/pwm/pwm-gpio.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/pwm/pwm-gpio.c b/drivers/pwm/pwm-gpio.c
> index cffdbcdd6bcc9..5977cbfbf0e7e 100644
> --- a/drivers/pwm/pwm-gpio.c
> +++ b/drivers/pwm/pwm-gpio.c
> @@ -204,7 +204,6 @@ static int pwm_gpio_probe(struct platform_device *pdev)
>  				     dev_fwnode(dev));
>  
>  	chip->ops = &pwm_gpio_ops;
> -	chip->atomic = true;
>  
>  	hrtimer_setup(&gpwm->gpio_timer, pwm_gpio_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
>  
> 
> base-commit: 9fc2e359e62c7ec5712215a280cf4e01eeee3d9c
> -- 
> 2.53.0
> 
