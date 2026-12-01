Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119064;
	b=AXaesz1mfvXMbfFuVjTzqbCczJ88u2peij6PADrj6w/uN9QUECHPZ9ME4zV/Vaww9xdK
	 nCKnZoBXBowzZreBam3oj1vaApx3gjI0ByNeuuOn0gwh3t7/Fq4DfFD/okr0QY9T80lUQ
	 b+rmEiADUTPNUHu+Ax3m9xvqea1RD+1pMnem3vMQxMk6p2yQuGv4YrNETHjs4pweeUcUi
	 FqNhV+21EYnms/X04EN51bWeL+xbuEKMGRqOSOykhEuyrGXn1OCqrL1qCLtqdleOUwiSH
	 0yQO2yORb0do+fwVigE616fwquiplO+nXhBfwSAmwXSvEWPVoYE+bF3EFfRwqLJbuEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119064;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=rru2hvclvxzehdRqUgbjHD8hKOisGwBMsHx32y/upjA=;
	b=DZ/aEZFRjQJA9Wm1UHOgHGa52smYUz1Lj4Y5BTkPIN1PKFTEzD/7l9S3Bv/Tpoc3t/BS
	 +0NDUS0LLNrdnXdNfqB3Or357OHPSD3YxIgX6V1J5UcE4TZ6yi5rowBsfC9xKoXz5AV7S
	 VT0kiI0aUKKjsj9W0RgmLYQQOivaUOcZKcyfMJ7dnkVNa+qScaZMndgTE3wKCouzJPuna
	 GpfpCk6XwAtKDLStvcM6HWerWuTwqqUb/pcKdHzN9qzuXQw2rtTowMLP2AJbTTJA1K3ZB
	 wK255D8DcIznsusfTUv/4XHVA3aU7Rveb01fx3FIItcmba92lfyk2bMVc/ut4PlAInw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LIk2kO1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCAF606A31A;
	Tue,  1 Dec 2026 09:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=LIk2kO1K
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DE7F4201010;
	Tue, 01 Dec 2026 10:57:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119060;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rru2hvclvxzehdRqUgbjHD8hKOisGwBMsHx32y/upjA=;
	b=LIk2kO1KN6nWioeT39PH8kwU6+WGIw0717kCPWkPIvvDQMIAIjT8uOldaxVHF3TLblglFx
	/diS8sEKQmXW6GSY5SYgCvwI4F/Pnpsl//VFuijpxdeYXesrSIb7c3CR9NiOhmn4S/hyf+
	Q3ByuZ3HUDLOBy7uqrea1YjlvdrfWz0MG0SE1mg1WRq9g+J5CIIljVthCEF0opAZXDzf4h
	Dsrz5urKB2pYEwGrm5C3J200nBlH/aeznYmYBA4dstw83d85fT22cPDdufdwnoASeFHSbJ
	HQr3ehFpoms9c6qlWwQzW6hclaMJ44vgmsW4zkIb5EKh0XqAFt9isA5UitBWnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796119060;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rru2hvclvxzehdRqUgbjHD8hKOisGwBMsHx32y/upjA=;
	b=gCfS9BEcxwWT6H6nicpJ35EV7310jwV+BmwgQdu3qgQDGwcWFylkPVVM5ASnWvzp/KDkCg
	hColI42hzwmLlKhvr1UHhXGFKWkCPnEgnh/rJgz66fMerXPoV+jmym3PlM2Tpi+92NwZ8G
	g9NWeyLImv69ZTO87NeFU9A+cKaU3ZhMZnB8lzm1yIY3ZupHFCZZum0KiLZGkA4X1zDQPo
	K+lYsLsTyERlFKPlbKAzSdxq9V3TGCZOuEW9jEaBMqSKqndTFbLEyqtcmOvPMAVGq3EgxV
	jy6scW+czUUTsLisqBdj0eyPZh/fDfDB1i484qqhNPRXUTSJI0Dl2a0F7zbhkQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796119060; a=rsa-sha256;
	cv=none;
	b=FJlykpFGMY64VGIAGACodLiofKIwnbL6q5DO5bYkTpWJNyh5COWMxF5th9Yc6PptPqC1cR
	mJzG/O/Xjq042zM/rIcxp3qAEAayIFpzIPcCla9fjyhJCGBLF6wvRQxnFD/yge1NJnJUJK
	dG2/xQYqMY4exLYzD3AlltMiNkija+O/XJfdnOusCAjIHqM5OeFDepNXq81Qh0R6l2di5M
	Z0Ua4a+MZH3z/czIpK3LNG4UOsJNCK2XEmrzkOQqxqm7hxifnCPv/ajI+0ZqFcJx29nXqB
	Xhhq2ykZpg6SQkMGzaySvB8St7976APQhghadXAohy+0KIynRpsKUMQWQtDkAg==
Message-ID: <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>
Subject: Re: [PATCH] reset: core: translate GPIO specifier via of_xlate for
 reset GPIO devices
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, Linus Walleij
	 <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>
Date: Tue, 01 Dec 2026 10:57:40 +0100
In-Reply-To: <20261128165814.740455-1-cyan2254650260@gmail.com>
References: <20261128165814.740455-1-cyan2254650260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Cc: Linus, Bartosz

On So, 2026-11-29 at 00:58 +0800, Pufan Jin wrote:
> In __reset_add_reset_gpio_device(), when parsing GPIO arguments from
> firmware nodes, the code assigns:
>   offset =3D args->args[0];
>   flags =3D args->args[1];
>=20
> However, this assumes a direct mapping between the devicetree GPIO
> specifier argument and the driver's internal GPIO chip pin offset. While
> this holds for controllers using the standard simple 2-cell binding,
> it fails on GPIO controllers that implement a custom of_xlate() callback
> (such as Tegra's tegra186-gpio, where GPIOs are addressed as
> TEGRA186_MAIN_GPIO(port, pin)).
>=20
> This leads to two issues on such platforms:
> 1. Wrong pin assignment or lookup failure: Since args->args[0] is not
>    translated through chip->of_xlate, the GPIO hardware offset passed to
>    PROPERTY_ENTRY_GPIO() does not match the chip-relative pin offset,
>    causing the driver to request the wrong GPIO pin or fail with -EINVAL.
> 2. Unparsed or corrupted flags: Devicetree GPIO flags are not parsed
>    through chip->of_xlate(), preventing drivers from translating or
>    validating custom cell flags.
>=20
> Fix this by looking up the gpio_device from args->fwnode earlier,
> retrieving its gpio_chip, and invoking chip->of_xlate() when the node is
> an OF node. The resulting translated hardware offset and flags are then
> used for subsequent reset-gpio device registration.
>=20
> Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared=
 reset-gpios")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
> ---
>  drivers/reset/core.c | 35 ++++++++++++++++++++++++++++++-----
>  1 file changed, 30 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> index 1ae7ca1e8..ce524820b 100644
> --- a/drivers/reset/core.c
> +++ b/drivers/reset/core.c
> @@ -1072,6 +1072,36 @@ static int __reset_add_reset_gpio_device(struct fw=
node_handle *fwnode,
>  	offset =3D args->args[0];
>  	flags =3D args->args[1];
> =20
> +	struct gpio_device *gdev __free(gpio_device_put) =3D
> +			gpio_device_find_by_fwnode(args->fwnode);
> +	if (!gdev)
> +		return -EPROBE_DEFER;
> +
> +#if IS_ENABLED(CONFIG_OF_GPIO)
> +	if (is_of_node(args->fwnode)) {
> +		struct gpio_chip *chip =3D gpio_device_get_chip(gdev);
> +
> +		if (chip && chip->of_xlate) {

Please, not more poking into gpiolib-of internals.

This should be a function in gpiolib and also address the TODO above
(#gpio-cells > 2) and the FIXME below (GPIO flag matching).

> +			struct of_phandle_args of_args;
> +			u32 of_flags =3D flags;
> +			unsigned int i;
> +			int xlate_ret;
> +
> +			of_args.np =3D to_of_node(args->fwnode);
> +			of_args.args_count =3D args->nargs;
> +			for (i =3D 0; i < args->nargs; i++)
> +				of_args.args[i] =3D args->args[i];
> +
> +			xlate_ret =3D chip->of_xlate(chip, &of_args, &of_flags);
> +			if (xlate_ret < 0)
> +				return xlate_ret;
> +
> +			offset =3D xlate_ret;
> +			flags =3D of_flags;
> +		}
> +	}
> +#endif
> +
>  	/*
>  	 * Later we map GPIO flags between OF and Linux, however not all
>  	 * constants from include/dt-bindings/gpio/gpio.h and
> @@ -1086,11 +1116,6 @@ static int __reset_add_reset_gpio_device(struct fw=
node_handle *fwnode,
>  		return -EINVAL;
>  	}
> =20
> -	struct gpio_device *gdev __free(gpio_device_put) =3D
> -			gpio_device_find_by_fwnode(args->fwnode);
> -	if (!gdev)
> -		return -EPROBE_DEFER;
> -
>  	guard(mutex)(&reset_gpio_lookup_mutex);
> =20
>  	list_for_each_entry(rgpio_dev, &reset_gpio_lookup_list, list) {

regards
Philipp
