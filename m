Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193861;
	b=Fa2SKKGML2CfCk8Jj1UgLS1rV2aaVaK7wRIetDCB/cePuoFULA3Qnl5VbRJ6eO9vTD9m
	 +GHiM+VNQTZE5Yy/gy6QTu3Sz0TQA7ajGmcfoq2R7WHu6IlK85F3jiuSSSA1ZFp1tLo1W
	 P30ZAo4sG5458sW15dHda7w1RsP20p0H4XHnANM6LJNkkmqgSEXN9xqJuakfZUTkGuSgn
	 gOVcV/FcuOjV2aHN0YGr09K2qtLdVejMcyVUS1yU9PNtv6H7sVYhdEdqzxHC3O+iWsDma
	 b0yd9uaYvPT7f7uP6i8w36oPMQnY24v1HavapmcdhRirtvYreEWj9IGZd69mqGwwV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193861;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vhtcH+R0HcYc5PspXtx+ArK4Mb7Vj/b2N5UzEW1NMcA=;
	b=gmqLvFdgwcCAp2l/rAQy1vQwbcQ3cR2jnQncEeyp5SWPQFXDZ03MK7aBrscbLjibYfGL
	 oKn1Qi+7CAKBQV8nwDfz+AXKIRvNP/3aPKyBOEXJr0mDbA68mhC1Y7qm6Duc0NW+UR3KL
	 zrRdqN7fFH0K8rXi4ASkIJn1+ezUpYS1Jo3/ZJgkMYQ6seljk9T+v2ITiyUv74tJWFLtd
	 +o/IRrdLZ4U6jJl1heglS7TVFIRUzLOKgMS/7COtK12BQEQYn38aoe+vtGw4jNU3CES/R
	 KBJhLOdDi2kvTvd7QVhwIpAG/fWoTfZc5dnIz5nKmUsttJ1tHKx2bNrrPM2oii0KYzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsKCcpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948ED606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEsKCcpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9491F000D9
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798193861;
	bh=vhtcH+R0HcYc5PspXtx+ArK4Mb7Vj/b2N5UzEW1NMcA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEsKCcpzff8KAHBNCVkSxI0nHkDTAFotYFmSQdKUh2FkAzfoMmc+5ndCepSSG1Qqk
	 R3QxwTMhAjRZbglaG8NuDLINEPo9TQoey+1QPISzawd0oGhsadM7P5R0uHTBwWXSxr
	 jwOQJtgxuNyQt5NCU8tuCen3ys8+pJFrvDnuMuhfElMVVAb/lzmhauHgmRwFEZ5Of+
	 WJS+SaJjhpCMzq/+L17R8HbhJr/1p2MY0X4SO5bHxlhvgw8ZB7R4cLWwkC1B9DUi5W
	 3mNFiUVNR+mrQcqyHxWVJJB5rr+tqo2iWMLbHA9j4B34KVc83drJ5A6p5kJ4e8nypG
	 iojvgY1vrdBLw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c48b25e077so16294781fa.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEv0VCV7qwB2QmLcB6rCLxSivurtNc9znYFwebg48toSe5sBtuSbGnzZWevA4sbP2yQIoE55h8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpa4Ds0NEwZXi+j/LrjIY/zEvhjtK+DVeImNIyUjsW+WxGJcUQ
	Big9rcVG+YMrKRNG91Kk70IEKGrgSdsH6lFpb+L57sw+iGqPwFY1XTrNiKyyxpGhsmmeMQrMY+Q
	URW7MjctvotZoGkJewY74i8Bg57x4HXI=
X-Received: by 2002:a2e:be0e:0:b0:3bc:9194:2fdb with SMTP id
 38308e7fff4ca-3c2552e050dmr28583621fa.29.1798193859858; Fri, 25 Dec 2026
 02:17:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102310.1983759-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102310.1983759-1-luciano@lucianonery.dev>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 25 Dec 2026 11:17:27 +0100
X-Gmail-Original-Message-ID: <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
X-Gm-Features: Aa3M54qEPqEGrOAbjCtezYDZd4vYU-YWxA_wQQQAfxJUB_whUlq-fJWVyfmcI6Y
Message-ID: <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, clamor95@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luciano,

thanks for your patch!

On Thu, Dec 24, 2026 at 11:23=E2=80=AFAM Luciano Nery <luciano@lucianonery.=
dev> wrote:

> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
>
> Tested in QEMU with i2c-stub and a device tree node that has a clock and
> no "pwms": the driver fails to probe without this change, and binds and
> registers its input device with it. Not tested on real hardware.
>
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Cc: stable@vger.kernel.org

Aw skip that stable tag, it's not *that* important...

> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

> -               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=
=3D -ENOENT)

Readers of the code will not understand this. Add a single line of comment
above the if-clause like this:

/* All these conditions mean: PWM is not available */

With that fixed:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
