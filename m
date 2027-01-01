Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817535;
	b=NOP9HZ+1VeGO6gsiptzrRgsyIkyk1wFe/jt1IG1Bdm8+/r9jD6wtKO335Fuq2Oll7YHc
	 7hTBlEzUsoYKsz2mMuAzliSKZb+KEjSKuQMLzGHnjC/tJTcZYmxYldBzwEtQ+H1YTzlyZ
	 EHqYJ1fWukyu63voZa+RaQFQn+sL5CfKrAXmnux8i2gUMoDjOr+9BUAZKXCzZLurAbjxB
	 6QAKnm8+WsmPWm+WRajOvznRaKSlCWEl4le705aT6sndQjZ3Eyu+n3oKp8lEC28fVgv24
	 fp5bZnxZTmWJe1FcSW0frZUD/eP8jYxbfMN5uqsTyaGzGbcPfXotHCsIj8fMGKH7x4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817535;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TwzKtjxsEf5KzCkqMn1ACAh/SZ53TOf33Azyi/4yqVA=;
	b=XP46uBXO7iws6dJypDhFwsD+ImpqhslfV9mmsyXDHqHPD/eWrYOTyuOqlQDWNCQaO5/G
	 htYB3EIUwr9lDnThihkr+76uPIlJxqM7LUIjqeoUAIMVhN4Os+GYvfajlM0n0IwSuHQfj
	 AIj90M2YQnKw3Noy65fqf72al2Fm7NcR19eIl5+VWQ0TJl2j2yeB26Wz++mmHl7yV+8Us
	 9TYTljyWWAf3DzIci651c1CVJv+s7u+jgD3RC9gSmPMs4xflTBOUvL3pNISkRr9gQUMWv
	 pzjydnMLPjdw5VEwnW5lwx+bp/L0Qyl0KC8l+Q2LggjdNuHpl+pxO8BdGJQ3l9nGklA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8dduzzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B320A606A31F;
	Fri,  1 Jan 2027 15:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8dduzzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC8551F000C4;
	Fri,  1 Jan 2027 15:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798817535;
	bh=TwzKtjxsEf5KzCkqMn1ACAh/SZ53TOf33Azyi/4yqVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n8dduzzRf9H3vAULmCy2VHxmbdbSLSkfbA3dN/lKuIfoQpycUn9ji2CZ2T3M6k2xy
	 08HBsUGNIITW5ZLA6rVcZZQkB8TR9oou0/5ocrWho9c7iwAbUxNAzKA31kk/HDpjZx
	 hwKDfHYhCBUVkBbVCr63kgF2CI1xvHFaI2PeqZf0D1mJrezdZmo7qd6v7+1H4Et0cl
	 BcvfPOAIHAPjI6dgeLOTyKv9SyrG/tVi4eI5TzP4loEvTUKtz5NDVIaxbuVYG0KApx
	 tstAykJCrvBQp7YQNusTuUotexZEpfDL/0EE2Saj3z8Fd/gdRYZhlyKDcRsT2vtAt0
	 jHqKw4NKgD6zA==
Date: Fri, 1 Jan 2027 16:32:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Vincent Whitchurch <vincent.whitchurch@axis.com>, 
	Stefan Wahren <wahrenst@gmx.net>, Andy Shevchenko <andy@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
Message-ID: <azfGx-9WRGuboKa8@monoceros>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aqnxyu3gtedohxy4"
Content-Disposition: inline
In-Reply-To: <20261230001118.1580405-1-sashal@kernel.org>


--aqnxyu3gtedohxy4
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: gpio: Don't mark the chip as atomic
MIME-Version: 1.0

Hello,

On Tue, Dec 29, 2026 at 07:11:18PM -0500, Sasha Levin wrote:
> On Tue, Dec 29, 2026 at 08:57:33PM +0000, Sean Young wrote:
> >On Mon, Dec 28, 2026 at 01:19:42PM -0500, Sasha Levin wrote:
> >> Don't mark the chip as atomic. pwm-ir-tx and clk-pwm then use their
> >> sleeping variants, which is less accurate for pwm-ir-tx. No board in t=
he
> >> tree uses either of them with pwm-gpio.
> >
> >That's really disastrous for pwm-ir-tx; the signal it generates is unrel=
iable,
> >specially under load.
>=20
> The flag was wrong from the start though. 7f61257cd6e1 ("pwm: Add GPIO PWM
> driver") set chip->atomic and called gpiod_direction_output() from .apply=
() in
> the same commit, and that call could already sleep back then. So .apply()=
 was
> never really atomic.
>=20
> >How about moving the gpiod_direction_output() out of pwm_gpio_apply() to=
 the
> >pwm_gpio_probe() function?
>=20
> My first version was close to that, but did it in .request(), so the pin =
is
> left alone until somebody uses the PWM:
>=20
> +static int pwm_gpio_request(struct pwm_chip *chip, struct pwm_device *pw=
m)
> +{
> +	struct pwm_gpio *gpwm =3D pwmchip_get_drvdata(chip);
> +	int level, ret;
> +
> +	/* The PWM may still be running if it is requested again. */
> +	if (gpwm->is_output)
> +		return 0;
> +
> +	/* Keep the current level, some chips can't read it back. */
> +	level =3D gpiod_get_value(gpwm->gpio);
> +	if (level < 0)
> +		level =3D 0;
> +
> +	ret =3D gpiod_direction_output(gpwm->gpio, level);
> +	if (ret)
> +		return ret;
> +
> +	gpwm->is_output =3D true;
> +
> +	return 0;
> +}
>=20
> .apply() then only sets the value, and the chip can stay atomic. Would you
> prefer that?

In the absense of a reply by Sean: Yes please.

Best regards
Uwe

--aqnxyu3gtedohxy4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms3xvkACgkQj4D7WH0S
/k4mtwf/bJhvy90mVwH4tRWIN09GYn3PMWfewns1vCgQ0FLUM2kV9vlc89zVWVv/
CgiQ+HOXnTC9YtBYTOijJmL5yqrzgBv/w+RIB7pZ4nIT9Cms1U3KS6ZRl1Ul1XmR
s4Fyenr3M790zpRRKupoxUxS2PvbiyBB5/9v3T4Ktm0/aAkAhCu9FgfwkxZ3VgzX
nIWHoI1z81KmtNn4damroCQGo5DsxHk2MSor3Ru/W6TYcKBp/xKsDo76d1B9xe8A
l6Oh/ppUD7D0RNRQAzsfpc6vdTmKzE4lrQxqnChZtCyocjF9mpDeXimoCOOxwnMN
Uy9U6qzD8AENQm3HC7BEYaBknwVfFA==
=KeHM
-----END PGP SIGNATURE-----

--aqnxyu3gtedohxy4--
