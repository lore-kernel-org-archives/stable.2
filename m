Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185350;
	b=veoxRu/Ns3qiJ5mgvG7gyCIvVbQ3+zSrI820RU0o/m4PI7A33c+uDUPrdFVxz2ynE58D
	 QO7sXf2ZU+eBwFJ6GGQpiwhTAHnlfyQcmoqVcVW9MItsCsst8AmEga8I6dIvkzW2kTg51
	 izZf2VKQ04zCGpMXV33eqK1r/95dw6vBi7pLFyZwOvClYdgixkOQKKeE0KCT/T/mZ8IoH
	 DTPZkygOFeHlmE6jSxp1yHbfOgYC7kQRelKFZXg0lZx31jLqlAqDeWxX4JcBHGW9wxoRo
	 QjFOdAQuUgiMd5dQngdFrwzZFFEQiAM0YQDkhKcLYMfRgF5RssT4c2VMCaHVCYGiH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185350;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Al9xXD0cj/L8Lvk8uPzRGGmpKWUqvd1lpOW7DPnRdAE=;
	b=aryIkKi2nU3uQJyk+5GYzscYZnJ228H6sgEos/gf/eN1KOJDuyZqYjFTHfJ19HCbXLDI
	 PG6Dq0E9dz4I1B62uWb+FU54HRkcJLSPuY8dSZcJ3+4ZkBW+b0RtXnqjfurRGhW1P1KKm
	 UEBkNdTCKqe51Gc8FV6+BmMzRM9ISiLPdaizfkYDxmpH3vbcH69JEttCBBkOsXLZztB2L
	 VHJaaVQi11Ku/nWVvWcbrBIjsV0Cp0lhMFl4uHUIpselAb/TA2pprbIP3a8lCk4POnovf
	 3FEsuxUtCpe5xjbp9BvZ/QflGy/NIX6bjJqWs3bYinv2W11qejTpNOqn8ASOLlWfT6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pojc85bw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64414606A32E
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pojc85bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 057051F01567
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185350;
	bh=Al9xXD0cj/L8Lvk8uPzRGGmpKWUqvd1lpOW7DPnRdAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Pojc85bwpmn05ZdKR2QYEt8h60XiFL5osOWuxqjYIWgcQiYiAdqF9ar6kPlF/h+5Z
	 kkdHIBjXw11v4CLfBS1TTmykQKYskwBmYGJsUp6wmIPPSKmDt9oZmJf8R8VbYNauyF
	 RL0mRPG3krSqzx/dnc4y3DX/51dt3JI33EVpnh0mWTdLgH/da+oYSMokreTlaB2NbC
	 pX7YbkaMq9kS4lCb+kABMU5au1ZxxLiQa5U4nmF9YAUnNZ9r5qlZZijKKTgLeLIFzt
	 M31bPBb1FeyGLXUBLOH8o/xlFQXeaKNy5DR4glS/0N9q5F0rP6fNm5QWHCosSl3wVM
	 djzGl8zdjV6aA==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b00804c30aso22281961fa.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:09:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGf0wW5hTjTbaQlvDBpiQO7wn0V1nQCP2wEArRKSW66rsVL7gtIn2UytH95wrkknNV6/cdTMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvfXWnT+iE2qjfPUgQQaRXE1bH3G+BPLxNNIIawxt72+bZ236T
	2aFvD0a8tiVAXrh8yZrDySZ7uWu/xE5Pk7unom4D6LcQuMm4rCJdxeI8p2csdQ8dJ6Cyitubbz+
	70xgUqesE50I7etBZff4CkMH129rDkW8=
X-Received: by 2002:a05:6512:159f:b0:5c3:9bae:199c with SMTP id
 2adb3069b0e04-5c5129e651bmr996579e87.19.1797185348784; Sun, 13 Dec 2026
 10:09:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074442.386124-1-shanshanzhang711@gmail.com> <20261211051729.542007-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:08:55 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
X-Gm-Features: Aa3M54pk0pusvaXYoJxDhUXf2vK0J6cRrghS3jKiUbKaKAJWUl4poKNuh_jHUrU
Message-ID: <CAD++jLmMrot1mf9EQPeyZf7pzf40-taDz3eihsTs+gUgKhLCjQ@mail.gmail.com>
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller provider
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodms.org>, Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
	Christian Marangi <ansuelsmth@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi ShanShah,

thanks for your patch!

On Fri, Dec 11, 2026 at 6:17=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
>
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
>
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
>
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Aha OK...

> diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kcon=
fig
> index 0f0986c81219..172678e65d9f 100644
> --- a/drivers/pinctrl/airoha/Kconfig
> +++ b/drivers/pinctrl/airoha/Kconfig
> @@ -33,7 +33,9 @@ config PINCTRL_AIROHA_AN7563
>  config PINCTRL_AIROHA_AN7581
>         tristate "AN7581 pinctrl"
>         depends on ARM64 || COMPILE_TEST
> +       depends on HAS_IOMEM
>         depends on PINCTRL_AIROHA
> +       select AIROHA_EN7581_SYSCTL

So if we have pin control we select sys control?

Why?

> +config AIROHA_EN7581_SYSCTL
> +       bool "Airoha EN7581 GPIO system controller"
> +       depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_=
TEST)
> +       select MFD_SYSCON
> +       select REGMAP_MMIO
> +       default ARM64 && ARCH_AIROHA

Look this is selected for ARCH_AIROHA anyway,
and I bet PINCTRL_AIROHA us default for ARCH_AIROHA
right? Otherwise make it.


> +static struct platform_driver airoha_en7581_gpio_sysctl_driver =3D {
> +       .probe =3D airoha_en7581_gpio_sysctl_probe,
> +       .driver =3D {
> +               .name =3D "airoha-en7581-gpio-sysctl",
> +               .probe_type =3D PROBE_FORCE_SYNCHRONOUS,
> +               .of_match_table =3D airoha_en7581_gpio_sysctl_of_match,
> +               .suppress_bind_attrs =3D true,
> +       },
> +};

This never is removed?

> +/*
> + * Register before the pinctrl and PWM platform drivers probe. The force=
d
> + * synchronous probe type keeps the provider ahead of any child that can
> + * create a generic regmap for the same node.
> + */
> +static int __init airoha_en7581_gpio_sysctl_init(void)
> +{
> +       return platform_driver_register(&airoha_en7581_gpio_sysctl_driver=
);
> +}
> +subsys_initcall(airoha_en7581_gpio_sysctl_init);

Use subsys_platform_driver().

But can't you use just platform_driver()? Have you tested?

Yours,
Linus Walleij
