Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643913;
	b=WzFThLOOKY9NeIdIr+vDLjQ2RQApLe0A/u5QgwJra/DxMfLjHatI2Ifrefs0E4obFcAK
	 njRDtaavm3MR3lEOXoh0OAx6kBDhyw6pR2FyrvQyZisT3uwO8EiuLCf/nn5tf5Yqz3Hzz
	 EOdvCyxQ3kAIQ1ub2UHyLQ657M7jYCIyL3XuGyyXOiFXRFy35K0psj45ulWewo5K5SH3U
	 F3EnOpOa4ZIoy2W0uhJueg7Y6ER2b1lgohBme7LVFZUcO4p3kOmF8KH1nhiMOqp8/pPN6
	 FCdUlGwnsVwI8VPPZz9Lt2rqP9Cw/LQXOE+YU2gxZL4InQfUlKPrflgqk78HJSgHj8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643913;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=QOm09jeIrpwIxJuc74YgnCj2fxjJkSzNcCF3vu3x9wU=;
	b=3Tz4oItWHppUAXEzz4kW/cBoinBzFfO26Q5fz6aIYt9GuijbuVC4c47WbSboNiehKjVy
	 q0vJnrEZ+ryZTMXm/1nTPfN79FKWT8uE+AQXD6CbOBXx5UpAGu9uIAiyWhMihV3SCjKDi
	 PDuwMk0Pf5EOCL36Ch9zJJ4b1eRKiNyhnr/aXWwekDcIryeizc7eUXcgNoJvOVxdWyJaW
	 rJN+VvQVquAcuwTi7LPaLXIUhFX0Bo25BFSsoNjSY1yQ6AKKG8yBKGPByktfobF3SjMr6
	 5YtERXJQE69MlV/qVaefzuB9DYdPfni0QvxfLCM/k6mFbgzqZa8w0nK08xZrJMa5udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=iwqFC+E2;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43F5606A684;
	Wed, 30 Dec 2026 15:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43F5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=iwqFC+E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798643911; bh=RJu1fGbsJa7GmFsVLMJ6pDSFVVJ5aDL42pv2b3vP/a8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iwqFC+E26FvPaepm3i66LGKi/Nrcz9/+hzbbe76WsrYUHa8rxpj5pD9oco3b/5B83
	 EFldr4Z9/OaR+nvOpRB6Z2llyRebYWrF2us97feclK+SE26veD3x8sfy4feh3vEyXl
	 8UJZBmv02RmxyUEejNqBRpnRx3bzedT2ckRRq4coYijlslRdg5C3a+TMdxjSYpueH/
	 MKSGOZ2yY+uEMEg5U8m5X2vBtQio4xs0oXbbOUKMB1poBbs0EK7qCsVcS5m3m0570y
	 OI3O5Yl+7vgxydqL6hX/uWadBgYVTr9Ar4Hyu1uQ0MLMsUT3THQdMcyK5LLueXk+XS
	 xt9tVk2ChfJ3Q==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id 2529140B2D; Wed, 30 Dec 2026 15:18:31 +0000 (GMT)
Date: Wed, 30 Dec 2026 15:18:31 +0000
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
Message-ID: <azUgxyCFRcu7k53T@extorris.mess.org>
References: <20261228181942.662708-1-sashal@kernel.org>
 <azQevfW7S56jJ7cP@extorris.mess.org>
 <20261230001118.1580405-1-sashal@kernel.org>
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
In-Reply-To: <20261230001118.1580405-1-sashal@kernel.org>

On Tue, Dec 29, 2026 at 07:11:18PM -0500, Sasha Levin wrote:
> On Tue, Dec 29, 2026 at 08:57:33PM +0000, Sean Young wrote:
> >On Mon, Dec 28, 2026 at 01:19:42PM -0500, Sasha Levin wrote:
> >> Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
> >> sleeping variants, which is less accurate for pwm-ir-tx. No board in the
> >> tree uses either of them with pwm-gpio.
> >
> >That's really disastrous for pwm-ir-tx; the signal it generates is unreliable,
> >specially under load.
> 
> The flag was wrong from the start though. 7f61257cd6e1 ("pwm: Add GPIO PWM
> driver") set chip->atomic and called gpiod_direction_output() from .apply() in
> the same commit, and that call could already sleep back then. So .apply() was
> never really atomic.

Agreed.

> >How about moving the gpiod_direction_output() out of pwm_gpio_apply() to the
> >pwm_gpio_probe() function?
> 
> My first version was close to that, but did it in .request(), so the pin is
> left alone until somebody uses the PWM:
> 
> +static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pwm)
> +{
> +	struct pwm_gpio *gpwm = pwmchip_get_drvdata(chip);
> +	int level, ret;
> +
> +	/* The PWM may still be running if it is requested again. */
> +	if (gpwm->is_output)
> +		return 0;
> +
> +	/* Keep the current level, some chips can't read it back. */
> +	level = gpiod_get_value(gpwm->gpio);
> +	if (level < 0)
> +		level = 0;
> +
> +	ret = gpiod_direction_output(gpwm->gpio, level);
> +	if (ret)
> +		return ret;
> +
> +	gpwm->is_output = true;
> +
> +	return 0;
> +}
> 
> .apply() then only sets the value, and the chip can stay atomic. Would you
> prefer that?

Very much so. pwm-ir-tx can then continue work in atomic context.

Much appreciated

Sean
