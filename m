Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820741;
	b=FeugbISAkCYZCAlHLe5hkaNxID//7fDV5+G8B8jVoQESOMcgqxii0BFTID9gtiNMyfan
	 cxPPdw3NlU3WyZICm2plBMm4FBuRLs0tONXKoK0WweNxED1plqGOdEbC0MgCPyqPLoOCB
	 JQax9b6o8QylrFb+Z5quNVPk1oW70neb/3asg+gr50i428vzdFtvN/YCAk6u7ZQUJb1TO
	 qR9cO6/KLfYs9Qbld26RBbQNdT2H+Q2+t7Biu4vt5HpY+IptS1+wwkY8hm0Yz3BgkjhQO
	 EYeVJVEbv/hEF1+pDfBE1iU6i+5X2MYI7LE3m2Zo016bxUR/CNOHdbElGERtf7srjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820741;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XEdqDuNSbt4fkNKYLZYsVR6cQulyph1b3rbL2KUrCck=;
	b=c1LoxIy06aNYrBEsJckGhUkIhQq+++WOrLIbcsmc/yjv7vZ3Hk7TSSDnsw5oGlyQrLTF
	 0Ja5Dhh0BnUFKp2GwSrLr9LSo22fBgJqYCyAS91/Hjnk+IKljqxg8EIzGrrIeOmsZWnoL
	 O2clg5BTJQjX7uAesiZf9OxTmt1CB2uqbLAN/iOq8KAv6UBKophKPA2MSXHuHAOhH1B7S
	 /rOyyUMrcBkpoPX+OVuc7ELyfy+OGZTg+XnZ1apWhiueCBuskNZfRB+6/qwnPrTbsxl15
	 DAqRjX+0/F0TFyPsD4wSLsDwhupnI2ha2Z7h0agPHnLiJ7jJ6iDbzMmIyNgRuUUHcAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=d9tLioCI;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DB5606A31F;
	Fri,  1 Jan 2027 16:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=d9tLioCI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798820733; bh=d3/mYOyPJ/xDQp8WQiF3Sr3PG6tVTURvmW0xtFCAQbU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=d9tLioCIbOktyU3R7Ve2ep5Bc2H3IIA+5XfaFla72AgDhbFOI135QdWjh+uF8wadw
	 +Y/PCO6xcdEcPAooUCOQwd+WVdv0Fklgwi2YthP+QnH/rsImo6hi3uV8v9zJC4yY/T
	 Wi4mw4t8KJSfGXOHC7C+5RHFSUtrzG34nvfhJ9V7wzBTeV1vtp1bKfiEq5VSgxDI+H
	 KBCLumtIDXytbt8JYrXxz/FcgXDa8KtOcWUisSrTwnsUMRlJHbqJeAF3XwGs43ajLT
	 x6hPu/wlh23ymwi5/Sd7YPoXXFybZfegyDIHHneQtmKgfqNGv82URNCyh9bd10a+U3
	 zvgUcmTuAju6A==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id 81F8C409E1; Fri, 01 Jan 2027 16:25:33 +0000 (GMT)
Date: Fri, 1 Jan 2027 16:25:33 +0000
From: Sean Young <sean@mess.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, linux-pwm@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Vincent Whitchurch <vincent.whitchurch@axis.com>,
	Stefan Wahren <wahrenst@gmx.net>, Andy Shevchenko <andy@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
Message-ID: <azfTfUxWHXP3vnFH@extorris.mess.org>
References: <20261228181942.662708-1-sashal@kernel.org>
 <azQevfW7S56jJ7cP@extorris.mess.org>
 <20261230001118.1580405-1-sashal@kernel.org>
 <azfGx-9WRGuboKa8@monoceros>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azfGx-9WRGuboKa8@monoceros>

On Fri, Jan 01, 2027 at 04:32:12PM +0100, Uwe Kleine-König wrote:
> On Tue, Dec 29, 2026 at 07:11:18PM -0500, Sasha Levin wrote:
> > On Tue, Dec 29, 2026 at 08:57:33PM +0000, Sean Young wrote:
> > >On Mon, Dec 28, 2026 at 01:19:42PM -0500, Sasha Levin wrote:
> > >> Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
> > >> sleeping variants, which is less accurate for pwm-ir-tx. No board in the
> > >> tree uses either of them with pwm-gpio.
> > >
> > >That's really disastrous for pwm-ir-tx; the signal it generates is unreliable,
> > >specially under load.
> > 
> > The flag was wrong from the start though. 7f61257cd6e1 ("pwm: Add GPIO PWM
> > driver") set chip->atomic and called gpiod_direction_output() from .apply() in
> > the same commit, and that call could already sleep back then. So .apply() was
> > never really atomic.
> > 
> > >How about moving the gpiod_direction_output() out of pwm_gpio_apply() to the
> > >pwm_gpio_probe() function?
> > 
> > My first version was close to that, but did it in .request(), so the pin is
> > left alone until somebody uses the PWM:
> > 
> > +static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pwm)
> > +{
> > +	struct pwm_gpio *gpwm = pwmchip_get_drvdata(chip);
> > +	int level, ret;
> > +
> > +	/* The PWM may still be running if it is requested again. */
> > +	if (gpwm->is_output)
> > +		return 0;
> > +
> > +	/* Keep the current level, some chips can't read it back. */
> > +	level = gpiod_get_value(gpwm->gpio);
> > +	if (level < 0)
> > +		level = 0;
> > +
> > +	ret = gpiod_direction_output(gpwm->gpio, level);
> > +	if (ret)
> > +		return ret;
> > +
> > +	gpwm->is_output = true;
> > +
> > +	return 0;
> > +}
> > 
> > .apply() then only sets the value, and the chip can stay atomic. Would you
> > prefer that?
> 
> In the absense of a reply by Sean: Yes please.

Yes please. 

fwiw https://lore.kernel.org/all/azUgxyCFRcu7k53T@extorris.mess.org/

Thanks

Sean

