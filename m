Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178103;
	b=p09SthWj07KsOQmqsADa8j4cNnXOKoDEBQgxWTfMsh3NMWfRxHIAjirBILjymudvj3G6
	 P23aEB2PMpjuaYZ9AgLO2MsTAkE7+BXBHmdEukxP4RHBj+9ddURYONFWL3YwHO9+SHZXF
	 Z0XkKHJwVIYe/Cp2AoXm0z1k7sz0/Lp/HqBGBSQkeRR41FZ75Omkti67Int1Ql/cWR+Bm
	 iHWDgjXWSyyEHtCz2q8pGP3ux2ozBktPEUivvWNXwMd3NWlvsq7FLHMss1Nd/ErWHB/KW
	 d5FrCAmc5Gsto89FMSc2qjasdeCd9jfdO9a/pz/xt4mHvA+ZDq9YWFqYYUQ7f7UqJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178103;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=;
	b=mK4gIQjZPWMbiuQQYKQS3iCt73PM2SOoXjTFlJ/njQPIvqFz43uKJkdUWOUsXoHb4k+N
	 QrEy0sgTI8ayMT2Le79WToJWGopoMvXtdpR8RZ5akbn2aSjKNDGNROCX2lcIveY3d/SHp
	 6i1HG04Ea47Zrxu1VJg++8jCcx+f3AmDHLNrGDVtc8bfTinTiF1xMQX0jNxY38gpL9eSk
	 89IaDlfZkqf86Wyoy8vQLC+QENhVCt8t3eix+YwKyx6Hnh3gLvhvE4IM8tHX06rpm1sIg
	 ciBl0Ma6EfR7OjOtd1F6QvmRzHjdTmU25K6VaklSBf7pcM19aPIlRGW0z9Vc9Gqp6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILb914hE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB36D606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILb914hE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B6A1F01563
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178102;
	bh=tDSaGOMaeqJKfzLIlC9GNXBjSzK86F4jjPeoy9jwUck=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ILb914hEbvddodEBgnjyFSEzWMTX5OsMIOuiqb5RwDZ52vu3XBUPk+w9ZdUrhYJdm
	 8m8yU/gUG878vs9wiuMDX0VOeVPZ65LIsqz7U4p8H70UWouPSRLbbFb74ZF4qQiDYG
	 imauKgB10R2Qbp28L/9LcH4Di8CmfvUXUFSURnmYltfzIUbAg524EOR+y7fO/3nvC/
	 Kk/HzRK7RT4xMmCS1LVeRlz8Hg5XNhvFXzSt07ve9b4MDfHdYO+79NPcV6LKJ5Ntxx
	 ckf5jRvmKMPxf1JYGZA6JHmZ6fT+KLJcXzqgTuR6NfIbShdCw1M7H6yadzM4RcENjZ
	 Tf0+GL7DXQwXg==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so21544191fa.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:08:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESi2U5Vlg68nihDfoc+m14X+rDJxokz0jaE1JWzdWjfdywE4xMOqwcenRTIbeRiu84gbKCt4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0joFMlZACCF2r0A+b5OTqCqSiKSyqq3hHq/PGCM3e3rSPfFjq
	igMmXKXqROM2PRTw0H8TtYLAln2XwHu9T1LicKGJkJtTW5GcZUQxrd9IKMMpcr/uyZ5G4Y4p4wj
	j7odsVAAlm8kEkcALf3XIBHyI+T0lZwA=
X-Received: by 2002:a2e:a917:0:b0:3a6:636b:63c5 with SMTP id
 38308e7fff4ca-3b4c265f563mr7938261fa.16.1797178101006; Sun, 13 Dec 2026
 08:08:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213160241.3094679-1-lee@kernel.org> <20261213160241.3094679-7-lee@kernel.org>
In-Reply-To: <20261213160241.3094679-7-lee@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 00:08:06 +0800
X-Gmail-Original-Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
X-Gm-Features: Aa3M54pg2eh07SBK2KrSDnNiNGIO1yILc4g74n717QeERXu3f-uooQ5cPxYTRro
Message-ID: <CAGb2v67L0RiNyUoq2C07skY3UPDzV=xfmf-XEQvc+pnW1anp2w@mail.gmail.com>
Subject: Re: [PATCH v3 6/9] mailbox: sun6i-msgbox: Use devm for clock and
 controller registration
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:04=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
>
> Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
> retrieve the IRQ with platform_get_irq() and register it with
> devm_request_irq() after initialising mbox->controller and mbox->lock,
> and drop sun6i_msgbox_remove().  Devres LIFO teardown then unregisters
> the controller, frees the IRQ, unmaps MMIO, and disables the clock in
> the proper order.
>
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0=
611
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>

> ---
>
> v2 =3D> v3:
>  - Switch to devm_clk_get_enabled() and devm_mbox_controller_register(),
>    and drop sun6i_msgbox_remove() as suggested by Chen-Yu Tsai

Paul suggested it, not me. :)

>  - Drop Chen-Yu Tsai's v1 Reviewed-by following the rework
