Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505104;
	b=JZ+5Yh6qjim2TfQtZqide68ZPSVTJgFDL9PpMTsMihWtABHmg+qFoK0cgpoIgXlKLMkC
	 1E7PEoH5MhoB5UVt0sAXVAU+U7Ojy74KG3v0XvDJIeaDORl0WwZ2uV4oy8tdDjPf46r1Q
	 HvET884hOGD/22RtUKOCsiF0uU5cbgv0wFE3McxQUidrjLDWMVjypuuTd4wc7sPk1hl1B
	 W53qW/Mhp1wBf1RtRCmbeCT+AkItR6l7gb0sxDBnJHLSJNIm+/70zPx1U9PSfbanSRPpx
	 294lhSZdkYrONdPJAE+uGzUMoHZQpic/hsUTW+11L9dGkFZHC8w+M2HbaBfAMRPozxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505104;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6M8lK/IsM5BwA2MOinEoQfsdnKJfdN741tqfS8cFsMU=;
	b=2Mwftf6KkgO8EOgCCiTe7ZnY8lMNtDoXNWvpNZSZk5tGQF6lhY3PevY1ee+0W0PbwEdp
	 e9MuKHk16y38W14ALSWugDxq9DYWJTsWBphztWW5eU472efmi7xYolo104cTAiQc108m5
	 XTVy4WYGrk9eyVQxdohm4pihwArjTSpbIAUeMx3UHyhuJi/w/f5MJtcvy26Ev5jsRr69n
	 px4JSiPqxuNmm1QfxvpGecp2fJOfFtRyFcxRIYu6XplnzrruMRj8S7ncbNwu8lSjDUVt+
	 lF76XVKdudNFmXPhVhxJoj54Ub6BSqJ12kk5s/IrxWyVDm9DJy6l7y+1ftNG8SQi7kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7nrQqZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72356606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 21:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7nrQqZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FFDE1F00A17
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 21:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796505104;
	bh=6M8lK/IsM5BwA2MOinEoQfsdnKJfdN741tqfS8cFsMU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=n7nrQqZL9lw5Opyx7/kAmOOgBM4r5NL+FjnHu/3lPJSOzGgVFKvx7prskRMrXckpB
	 qb5qHVgoS4ww8vQjhBh9wJ45ztMsSN3Dt/IzOnKGZuYz6S+l/jBRxd8phsP9vkSfCP
	 xEX0aoQvQsvGUrKfd/iF6ojEOOfJyfWmR5VNg7k4dGWNFVSzJU4ycJzzwet2UGqkzX
	 OLU8KTrOSxompgdJagwPUGGx1K5DlTAya7BpFwJJRiXn2xp3fozH+IwptTiVcBCFxG
	 BDcT2t6YdWPjJwaZYXK4vhFJv8hPK5Q+gSDVMV2Tg2viWl1FkG7UCfMybVTcvz+D8Q
	 ba4pTuzDCKM7w==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so14317041fa.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 13:11:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGBh2MiPTNx9XpxleG94WpU3N56zONj84sR+8ep2dzQGQFK9JbKA6RFDAtKylskPeUFDq3e9f0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoMqoNB1K/udEuIDGC6/OcRayRIZSKvXWlW1ShH2Q5PNKAXeEc
	ZMwBh8icHpHIXSumgEfvkbK0XEXj40Z+bhaZkIem8980zDHNG/mYkkLK7bCVyPCoyEEmfwUrFoh
	ARAvZOcYX0x6ahlAbpJV6OXpltVsAspg=
X-Received: by 2002:a05:6512:3993:b0:5c1:4fda:9a09 with SMTP id
 2adb3069b0e04-5c38621e73dmr1394470e87.63.1796505102864; Sat, 05 Dec 2026
 13:11:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:11:30 +0100
X-Gmail-Original-Message-ID: <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>
X-Gm-Features: Aa3M54o0hGUNsv_6fyAjVvom9dZ50pbsM4kC6jBE6ZHevVxDwozrfpTx5s3e4h0
Message-ID: <CAD++jL=WWLxQ98g-75RuGBSgyeEM50sc1SQVi3YZ=1h9RLHtiQ@mail.gmail.com>
Subject: Re: [PATCH 6/6] gpio: cros-ec: Fix firmware node reference count underflow
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com, 
	linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:47=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> cros_ec_gpio_probe() attaches the underlying EC protocol device's
> firmware node to the child platform device using device_set_node()
> without taking a reference. On teardown, platform_device_release() drops
> a firmware node reference and removes any attached software node,
> underflowing the protocol device's reference count and prematurely
> tearing down an attached software node.
>
> Take a reference with fwnode_handle_get() when attaching the protocol
> device's firmware node if the platform device does not already have one,
> and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
> before devm_gpiochip_add_data() to clear the platform device's node and
> drop the reference. Because devres runs in LIFO order, the GPIO chip and
> acpi_gpiochip_remove() on the parent device finish before the node is
> cleared, and device_del() unbinds the driver before
> device_platform_notify_remove() and platform_device_release().
>
> This preserves ACPI companion attachment for acpi_gpiochip_add(), which
> inspects the parent device while cros-ec-dev does not propagate it,
> while gpio_chip.fwnode is also assigned explicitly.
>
> Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
> Cc: stable@vger.kernel.org

I dunno about that, nonurgent fix I'd say, stable, not so sure.
Bartosz will decide.

> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
