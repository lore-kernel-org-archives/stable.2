Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937542;
	b=2YAgMjcfTzhsyBmGakX5MnmyDET0RK/L5AcW2Q/WWKc/MZixX5+W5M6jvFrkiMG566d6
	 E8uJs2RjZYz2U6bl3WMrZX5ZE5UzGS83LU9pmTgHm+LYZOfajttQaSoFzVadUnz/esgIN
	 16qKGS6kkJEdcs+2cdl0jNsnqPmcoxcvBIuMV2reEjI7Md7M2KrmTymfg0GaZCTHUVL8N
	 QJTpPeM5CFlt6m2kaPbWg91xTzngaq9998wEHYMLeg+eTMZjNQlJcAYie1Q5kz4APb11s
	 y8WCVwYXSK0+6UbpXwlD2tLUGhNAgq7WDWjDv5oevYQ/5V81KjPAIXM4ZE+LnnUmsvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937542;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	b=kReO+XC4W+Di7H7XWq83JfJR4NNCtvbec1o9DLN5IAgzU17ohILUAJhWK5fHk1Vfv5MR
	 /+yS9KI8n/rFKmRqicPZLIR+cXHlLaAziAL9hpOJciQcUusHvLnUZqSeffFH5UrRnp5T5
	 r1BpEeNPVx1OKUMcIpPUvhWI2kfRVCxhMwKPURiXGh/TIzcDMigJaELxfTPNlt9F1kd2c
	 v0OH/5UKwa5AdCaQ+HIhmIekNqi8m8mRVDXAndKC2GrIoGw8/esfLKM1jyy61tNP2Bbg7
	 HIbtnp+rpmC+UI0WPw9gQGdwTj7UcSoKBQDtnBo9yQZQLCtIRXF7iFNxBsDh0xVFZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8FE606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNFsn4Xz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B94D1F0092B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937542;
	bh=zSgmDdpZp4cg2frSDJ2f2T+eHeAeYZVdUd1tG2tRg8E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nNFsn4XzrqYj7OLZwTiVn5QBNrrQqSHorZiFGr1Qg6gr/pgTNFm1FakAlJ5+hBGrA
	 4dmfeEqPaAcNj9gnMdZoGyMflCOC/FmAb/0A/UXbZhv8zizUiYaRkjB5upAyv9xW4V
	 v4JBEWfAm8kbWnK7Zz3io1w0ZJcvIfZ7eVbx1S7KgS2m4xWRoPcqaiSF/HT4vuOjmt
	 TMhgfouhECg/cNJCSavUvfCASihtWo8+ers1MOomAtxghUhoQCE72dGYFWfkXCpXSI
	 rSBM+XO8Jo0/3jX2YU/ynF7dXRrbBxpuVrtpLn4H0twK310nFq9cSWPDv+UFs77Dr4
	 2U9uDFBVtgETw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03815c0f9so2503311fa.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFjf/7lC2RIAMujoKeRzlLDuG63G6RUFDUSWTQzAZEhvDwAa2A+JTU60WnOrp5CRSqt9VBVJaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFas/LuCqPtRQAFvNcGvsPb+SlJrBrmlfoiPQExucXCTijttw2y
	r8mkjEkLyZw3LUNP9qb4yU1+JVRot0UaFtFb5cKCAjIQremRmgFxbAXBZ1aKup+TgC9XxfA2WiI
	1PTX8PNA6I4+2+aewZuKzjwhYDHU38+M=
X-Received: by 2002:a05:6512:3f14:b0:5c1:c192:8f0 with SMTP id
 2adb3069b0e04-5c5054ad111mr125282e87.4.1796937541058; Thu, 10 Dec 2026
 13:19:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-5-lee@kernel.org>
In-Reply-To: <20261208143729.732005-5-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:18:48 +0100
X-Gmail-Original-Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
X-Gm-Features: Aa3M54onWH-PJmYA3BF_fIBN02skdbYshcwDTxtaOv7H2eBZDpvmEjnSUG1YoMM
Message-ID: <CAD++jL=0ntRSyjrzYO54NBs_L2ktMJnD7E_OFU0JhF+ee_mr6w@mail.gmail.com>
Subject: Re: [PATCH v2 4/9] gpio: rockchip: Unregister gpiochip on pin-range
 lookup errors
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Jianqun Xu <jay.xu@rock-chips.com>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
> fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
> directly when the parent pinctrl node or device cannot be found,
> skipping the fail label that calls gpiochip_remove().
>
> Jump to the fail label on both error paths so the GPIO chip is properly
> unregistered on probe failure.
>
> Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
> Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c2=
7a1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
