Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910518;
	b=arb4fW8Mn1UnnIVJ/OPFkeQbw0qbaFnjusi203b0aCx4EaN9W5qr7i7hUlntdN/klLcY
	 AJLgLRCbK018d6RbMceoYc+mhojEC4TqpPFs/V17EZpDbJ+2vzyEY6tRmRol11xFILpxv
	 mqgt6GsALESZ4firA6d7b+TG1xCt0rHb7CsSpW4fTecShT0UvJ5lKeO67kZTr0zyDB/Eg
	 TL9gMrc9OndV+nPmRBK9Da2wUYDwlZAZaqXVcBYstnPFEyP7REYtegltNfYp5GmO4w5p8
	 kW1eckNlMyC62vjTGuvHMx0vqvNoNXgVuRZyYtbE3EJGShUEs2kqy08WBSF8zlqEYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=;
	b=v7T2j2gthRCaeFlchYf8hhA2JZuozWuHCbxJPi09l3+YekrToPyqZ+OjD6ED5czJov2X
	 NP6kL4yJJgUgLHJ64zfjT+7ajJNP3n6jlsgxXVRfHzrJwF7XM+/srNOJKgA5CH02/YPVy
	 ibxLI7iORZvV6tbYeMtATAmFzJEiXL3WizoaXReO08S0nfOVzEhl6HnDj4Jlq2oaDLCMM
	 6ariG4hKvQCiYusZ8YWbiZuJeiHyR1CpzEnAH1r0N0rNBNsQULwFGw4gvg5QVcHt+PzVm
	 VaguQOxx0TuPm4j7r/MBIC9webkhW5mbWK7wlKhYJjBvga6ZXbALPHz0OqXm+sEC2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6NZ4ye6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA17606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6NZ4ye6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2101F00A07
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910518;
	bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D6NZ4ye6k9Sy/VlvjVsq6P0uXVs1b/P5OT8TSYBU+QrtLRGfUQWc1WeaPqaELyr3j
	 tC+8H+s/YTw4nTcsniH5eyQ/CnWInZC9sCqIGPPBIlakBFCkMsQ4x6bz/H6sBzpyni
	 brJn5lLCzIQa6+eJPI3XBaEnlWaZz3KeXnILl4ivXzAS0A5K6a9PL2fattmbmyimaP
	 BvL1/jJ9LOtgaCuGqfaGbCd7tklndYlxnH32///7pzOwGM1GWtbXH6l0+cxn4oKpV3
	 ABayR8szSctj53XoZnUdeY7zW+Ir66DVDgiGhnovpDWHGNqQVJum0rNmnSRFAayoCg
	 saUI5ckfN2/8w==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so661040e87.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:48:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfUZLCmqTw8bWZLbNsIsvkh/igwr4Ket7fpEqbr5rHakX59RjKjA2Fw4h/7gIU1hvVyIknrgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPCyqQs4kxyaxrV/pSSz5abpIKd7/e8x1UWpOqD2Pc9z+x+puF
	QPZkIRoCIZxGLKjqaWUg+IAjbsqUUQ9XU5RXbxzROKspJh+Q5fYiy1d/6z+w+TUIxTpu/+rjRQe
	JsiLlMzTFu0PK3JUBT/slcBKuq6UexsQ=
X-Received: by 2002:a05:6512:3054:b0:5c1:488e:a069 with SMTP id
 2adb3069b0e04-5c3b4b31822mr1803274e87.13.1796910517148; Thu, 10 Dec 2026
 05:48:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796203691.git.lee@kernel.org> <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
 <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
In-Reply-To: <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:48:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZyGSGOnddimarLUkv481mtT67jtAsTc2_WBRXqXWXcR6ZyJqrDF-EjlE
Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
Subject: Re: [PATCH 01/12] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
To: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Lee Jones <lee@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ju Nan <junan76@163.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, linux-gpio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:14=E2=80=AFPM Antonio Borneo
<antonio.borneo@foss.st.com> wrote:

> I agree, this change fixes the case of incorrect values for the DT proper=
ty
> "gpio-ranges", values not checked by 'make dtbs_check'.
>
> I thought we should trust the DT as correct, avoiding too many checks in =
the drivers.
> Is there any news I have missed?
> Or is this a special case, as it involves a potential out-of-bounds array=
 access?

Exactly, we mostly trust the schema checks, but we check
out-of-bounds in code as well because otherwise malformed
device trees can be used as an attack vector.

Yours,
Linus Walleij
