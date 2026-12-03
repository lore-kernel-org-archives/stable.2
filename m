Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342160;
	b=K3jkwqOyec1ZRSFFQe+VJG43ij+syrcqOEUoWJpuWh9DowVGbJm6Bba1hdnR3pCIoVBx
	 TD13RpOSnEgxip/5jMQuyPTyGJy0I8CO7EeliTy0Ecbx16y5qCwkPY0cXD9ZbJX9Os5La
	 XXGRHNlNQtULVjL4/78R5KlOY67xVuojAdQnfAhL660/hsnq4bkeNxqb4NI2LwduNPXiZ
	 sDod+1WubkKiaaouFyhfjeAKSn9lzlNFczht4p0dR+vZrIQaTXDuGk8lCplY+XfgdjX4S
	 FTYSfyXzxVlo6TpUJiG0uwpDwc5gtxtSB9B09XzYw7OP+8KaAI6z91zJk97HrpfGEVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	b=gp6YmPkMj2xFZ2uULqE0pqwMxWk9sC9nI6J92PjaJCxD/ryhN2G3lAEXfF8NGQirOf2V
	 A57UJTshcLOYR+BV2x1rtdsSvIST4oKuMCsQCjuI1DuO2FMWRCSA8QWju2pGoqIy31YKw
	 b3jjjhAQq8PeggZ2qSG5EFfd97NzxIo9BAQAMfx/3N1HNwkze5skH5qnhRH/S5OSz8Xw2
	 GaI+ncVJ8wGw1xBLb70eqp6CYzvWVzaFW/jcJOsPSywXFgtkre2CXiPy6ldnCHq3aOXh5
	 hUsSKpFn4WBd5r+fkC0lApVrdI90meOAhtInqGyj5aW1MEUNqg//nEPOk/V4BQT75gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA+s2PUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75AF0606A6B9
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA+s2PUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2A11F00A21
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342160;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HA+s2PUsKTUPUycx7ybArG77OHx3HmodgVnAu0DdL2OOqXaxUI5jhkbabUM7yzNLJ
	 331Br1Wjr/c1AyuaB8uBO9/WeS0HKYc/GQC6thd+n4npjqFab5fxJkqJHfbyOeI1am
	 a/BSEMhOabdZItVk1tggK5biX1WJyvWQshRXz9Jm2PwDAdKWCMUbcH+pNRkMbjYqnv
	 AU0xnRFy5bhEATbUkIw/F0EoMXg8TMfFy0dnCs9WGD6EGZBiQYnBKILRWwZHVXG93y
	 lhaMtdfVFQs5yLnstK8sXPnJBc7qgR8IIODfDzzbaxWwUs3p7MNdUsBj1/q5YxVAZ7
	 zaWghz81rqykw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so2960791fa.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG8Gh95YbK3KAZjKK2itcEBn/T8x+vgsDMYjtybtBGCqvaw0dBI3AGghti1LX15zb/YsCeZkZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lRJWFT53CKLpTiwm098KSF4wf8cl2d94w8bCBUtjQMXHtT2ZT
	J65GtZveVOvyRwvwdrnLU8KtDcTvmqJfNT1pOs6Uq51rx2YSGpwSzKTjAv7j6Q9Sh22qW9H4Nn4
	pfWdQJODWmzKnLoL5WkxsXCwKyMgNbtE=
X-Received: by 2002:a05:6512:693:b0:5c3:3e23:35ef with SMTP id
 2adb3069b0e04-5c386165455mr30012e87.19.1796342158702; Thu, 03 Dec 2026
 15:55:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-6-lee@kernel.org>
In-Reply-To: <20261203161316.319090-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 00:55:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
X-Gm-Features: Aa3M54roOeECKP2R2wdJu8RA6lTZ9Bkl3eB4-UVh2GXNuupSO7r_nJj3qYF7dMU
Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
Subject: Re: [PATCH 05/10] power: supply: ab8500_btemp: Remove unused global
 device list
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Johan Palsson <johan.palsson@stericsson.com>, 
	Karl Komierowski <karl.komierowski@stericsson.com>, 
	Arun R Murthy <arun.murthy@stericsson.com>, Anton Vorontsov <anton.vorontsov@linaro.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:13=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> ab8500_btemp_probe() links the devm-allocated device structure into the
> static ab8500_btemp_list without ever removing it on probe failure or
> unbind.  A subsequent rebind traverses the freed list node and corrupts
> memory.
>
> Since ab8500_btemp_list has had no readers since BATCTRL thermal mode
> was removed, delete the unused list and its node field altogether.
>
> Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
> Closes: https://sashiko.dev/#/bug/linux-1b556e1a-3976-4c4b-a368-b92b6f64c=
c8b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
