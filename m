Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185943;
	b=gTmzO5TKOtViCHPh6ajzhu6PcJY3tukTCgDBw+difaLMgRhdRuXRxraS9+M0NE0z9kt3
	 BUPCRIHmOmoBjlO06gIZH83yRDqQ9DpC6PpfZKkRLnCUmL9pd4quUgQsQq4a5e2fgy7Bl
	 8DQOt/Y3jfmQ6yIi3C6jgUSXeEnZPz6rhrE/w0TYu+qbbuskCIzjtaqsDNdg6yIm0tY79
	 UqocysgeWUbOcCrBhuXrp6Glls1TarLf+zWvDosartRaF42East0u8X8wP8vMCNO0h/Rv
	 0ARGVqg6wKlsikzno4t6Ash6fYGUwcXXOoBgOQuSJK8vQ/4J6lkwXqtPq31wMcqnofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185943;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4HkbraVOyeTbTeHZXzDSzwJaBdS0l86SAYQsY1OXLYI=;
	b=b3jli/rfbXz0nQrm4fE+l3EzO3l2T2kXXtQ0zhJrRYmpYi8nGE/k1HWsptKjWGwmbmQ5
	 FnzWX805JkrJiIp+aJAAC5K1ikbkj5X+rJ4souyZ3Cv9puHZhZio62cewe6x6ysa58LNs
	 W2HXMJCzrOZGyZ64vkjYGJ2baqYWuZkghcp5rZwmC3V4p21F4Cg1FiI05VyDpg+oqDTYD
	 0fNH3rjSDeAChtnZJeNvbMVCX5/YBu4jmn46e+WGun2kzvrfT3qqSUJdl1792JPBek5Kb
	 d15mh762Kl9iNFvsDTi9ST0lE7ASD33rJ+7i4r3ZtCRuaczHGr5ooef27BJplNgJMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQETUI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202F7606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMQETUI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1B91F0156A
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185942;
	bh=4HkbraVOyeTbTeHZXzDSzwJaBdS0l86SAYQsY1OXLYI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMQETUI2fzI5eGSUtLLRk/XgbMQFU6IpAezge4fUDB+9QQIaJ4Oyh4k3PLN4MC0tb
	 Y+Ef9nlJ/XrKOgpNIEIugt/wvx+JE8lAE3tKauAyiv1FZMt1x40CeCv3+hvFLoqkiS
	 386M5/GhVlkXKys4xThjGdWeokb04D8H7tiSRtTZqWw0EfxAidwb20AUMgGPAoEpCd
	 V5Jx4yJQcuQ2dwrNcIayW/gfkJsEJSTER33O3jA1NXZ7KzhH4JM8rKY4XPEzghQyRb
	 2VWhiPyGidhIjYlixqrjxJjoAV8X7VEZ/QjryhqosGsgg4ZnULqcDNUQzppjAK+jRS
	 XQOg0BbKPvHpQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so1673347e87.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:19:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKvHiTpkHwyOqbxt57ExabffEsG19J9Tu98jOqdM6nb4fbBC31RJA4L7/Z4sstFxG/q/mEnRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGszF9Sw/0mvBBASBDO9MOkSjjIyGm62VzJ7q6xfyAY7dDbUatu
	hCZWNhF/yJjBzAQuUvT+3Ko+BQ2U/WtqkMBmN+nXQe2TDMVXJH+u8NQje2CUk3EBqNTeqJ2sXoT
	PkZcZC1ImRExCkshHF9CsH6ZYptzf+p8=
X-Received: by 2002:a05:6512:3192:b0:5c1:b29a:1ba3 with SMTP id
 2adb3069b0e04-5c51891fba9mr863531e87.29.1797185941482; Sun, 13 Dec 2026
 10:19:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:18:49 +0100
X-Gmail-Original-Message-ID: <CAD++jLnpD2FS-mfO8zety+FzAzPk6npXHhOvcLLwFvr3SOKN4w@mail.gmail.com>
X-Gm-Features: Aa3M54q67lPWulKl9BvTHrESPTOvT2X7eGS-uDHGa9dVyGPvB1z2j6gITo1tdyM
Message-ID: <CAD++jLnpD2FS-mfO8zety+FzAzPk6npXHhOvcLLwFvr3SOKN4w@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:55=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:

> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
>
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
>
> There are no compile-time dependencies for each file, all pin groups
> functions data will forward to set default when pinctrl upboard probe.
> It shows an error when run-time dependencies are not mapping to right
> groups and functions.
>
> The pinctrl-upboard is provide additional driving power and pin mux
> function through native SOC pins->FPGA/CPLD->hat pins for flexible board
> level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.
>
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/intel.git/log=
/?h=3Dfor-next
>
> Note: this patch must be applied to [1] for testing functionality.
>

Patches applied to the pinctrl tree.

Yours,
Linus Walleij
