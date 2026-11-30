Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033701;
	b=5hk0eT3zVCYsbtsaHG1gFX8mTJ/KIaXCLROIrKThpCFv8H9DboNbT+GNpYm/jOaO/Wiw
	 jrFvwcPmIyMSmUTjr0ej3KZgLXCyebUQBwFV3tFMy9/h73gK02IIPrxIo/2aHJnqGf6S5
	 LmLGSTNXyHs1WFTBlhxcf0mAxhKfwq00Eon683+AgflUKG0Z2GHagPzu0NtMXcXdaIVjm
	 wacwQykCon2Ul/yxZqRqSQStHCWGeQVtgdmvF/gpX68m6C8tBU3aWPx9o308zbpSDgkZc
	 5juYSaD8zfKcx4z7N78YZYNW8JXfFQqOmquG6KN3a0uubJWODsg6UYN5PrpWKrjb20w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
	b=NiN2K+Ca8o4msUDGC8r8MpwJoJOwuZLu+ViwxHxc3QKu8I0AWcY9BsWNHCzn3mWOi/DK
	 vl03jPVqlZwyEOTwkmdGlMZDiArfKVAvl8COwFmHcS8hxBPJiJwbHB2kKqDvM6Pth7NcS
	 GoJ0epjWp8f0j7i6cdd3ejbrwJ545tTF5Z4sOzWfvwUU3YSgRat8IaGcwlMbe7QXg8GiM
	 4waUotOFoadw6nlyHLaQTS0shUDn5Craeub+6vHofsI9Xa7EiyIkVOSkw/KSvQ4dtS4es
	 H7SB/i9zqltYLOCg1/HSgqariL0QesObCjRvI8ETMh1Rro51Q6FUF0VT4b/+Fk2YgGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF2F606A32A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF2F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoMMbugF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so6231168f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:15:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033699; cv=none;
        d=google.com; s=arc-20260327;
        b=IwxYBMHXoJBizLy1u59hVjTpGE7X/JK2SGsUPAATXKGlIkmMdqtgRPPxPDFTFN29ey
         yqbU9/u2iVEd/gQdTtOJOXVUrbj0NT+ngEPGmPCdvEciY2a12GSjsUim2JDMEJKJhYEo
         yJbTIhDsA9an9httIbGhDqCvxLaisGOiQUBHZOYo84kuRyJhobTxB6MzFOpJaXz+N1fJ
         pErEicE8TkX2JUlZJEMmzVtsI1ZfoZpmUZXyuAPWMtZWiUDf1UnnliqpKQUNBD79LuSB
         fS7aCG9F2/MBpHA0xGPNmVxAb5TcaAL9vf97eNgTY6Wz2FCJVvR0IoIMELPpRnb0Fxek
         s8bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        fh=PpAClZdpCxzSk5IpuPmp9SK/PLdfMxFE0n3x0yuUcvc=;
        b=Jm6Iy2MAb8F0mBZdPPozE4QJfGiZ99yueGEWeMJDsONteaPrCqYXQUFEuF5tednomw
         HMkJzxn9rKwGsafTafWeAziZYV+aivzVfWC25+LJustU4J+l0bCNqQo/fBpawiNZMSEe
         nZ/ZDdSIvE9LzCEcipsXE9QUfM1RcMSs9tg/6WDfzsznK0wlE+ObRle2Bfkl8HvdcZBp
         2IpUuwHySsYOi6GMCZokCfKXjpVBPH2dlgBFTE6QUbogsp4f0z+iG7wAT5v/gku1ME7k
         eyhInov5rArIHBI1Z/roMbKPcl2XoEWXLNDDomL3pNllJmXjo9unLFAfgNXgJBVuoFZE
         nGng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796033699; x=1796638499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=qoMMbugFwcM/Y+K5J52BXYXKkRdYtkILJ/tSJlafeB7VdVf+e7sG6nAn52rHe2RDY2
         2Mp5zdRuRtc/xElZ+Y9nesQ8grx1ikIJV/aE5/9WxUyKhxLAWJ9CfyLRqFigy7Z9Z0np
         FLW1pBZ5a6PfUIi1mNe2JNU7reiRc6bcGEyWhFXY81/9WchYxfR9EnUw0aVhHc9MGpV5
         aFHXj6oOGYjjnx6GO5k+vUXzPUE7VmHKkLUKtzOzV+0LbGCICIEI2GuSGDqEmmHCdHMr
         2DkgZIvGj2WENR9jJN/qDtS0Vb00bMGTQ5TtryF145yONz0vMWS3saWP2dbMxl7B0SS+
         qZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033699; x=1796638499;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LQbhm1anoFL3JCwzHJNSxgS3GYArnXKWY4nJShK6vbE=;
        b=tIvOuSTAuQKiJYjEVLn2dFu7HZZ79UeoJAm//e8Gqx++rfrmw3ndIGKIyPwlyi8RcC
         dC7/9BM6Kzwj/TRGHF0P5tekFWGcPHMgc5lW61FR46bQ2vmcaL72nUpwjSXWWK95yUUX
         REdnDrdD2Sp+jA7N21Tz2iRxl8VCsW/CI3pnJnlupd+Ym8ZAjIQudyd/Om8JX9mdI1QE
         3w++bbYBMBfu1fV85B92E9WclO0sLCFKiEQux7vB0w30AhXA4WK4eeS3uK6JUKjSgNtd
         z3K9lGH6zkzS9FDFODXNt9br0JOqyKNsGwRu1wMDSw1u1dbYeH5q/DxFgjNxNuS7bQhG
         nYPA==
X-Forwarded-Encrypted: i=1; AL+hErEX8GBMX8iEuI8nxTy2jEF0jRIGBYLPiv39LI/MngtlEwq1bpIIjcEdpnINkcsiDI+PxY1XUBY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/prjTzNCUJMqumuO7g57TJsASsa8w+W3BYpa7oH1fFcs9goM++
	g29E9aVrUKEGNbY47GfgFe0T/VxorgKmkrCTqD09xwcPBPX1anTAtmgeQRcXcgBeDOG45pGKhZ4
	HNQ7ee4v4l+oDYmLp/YB6qMz8vyh8eVucig==
X-Gm-Gg: AZFdTZd2LKG9o8ifnBHRq6kSle3n3ke5SVhN7y47GksN/RXcHXuyA1wFMkfaa8mCES9
	WcjGxEW9X8u/S0LcH39bpFVYsenlOKPZLPdNUlyn/bf7o34fpTO9GEmrYHu6MTJ0SsjFGPKnzUZ
	2zIjFwgjSUG13fF7XjCaxOg9yjA0tM1iKxQRACNXAJaQ1r9v6caRofZMh0BpqlR0dhxjC1Sekvg
	H/Jb3rf1ejw6A+N8uFd4Ve4v56fa8ajQ6qjHTqo4V8BlTOqL9E/it88t0V5lS7fy8i351V4QZ+l
	SWLgurancLmkNNqGnEnax21fCGygo8Ig+41Xug66barWoeOXxz6rGEXPDh66rbdsiFEhZisFkAc
	u+zs82MoI7k4aP7rYS2Z2AFJiVLsGsKl9ajb7U+qgHVWV3+ALZ8deD4mrFXCu
X-Received: by 2002:a05:6000:26c1:b0:48e:5e20:1371 with SMTP id
 ffacd0b85a97d-4abacfea2c9mr68086921f8f.4.1796033698970; Mon, 30 Nov 2026
 02:14:58 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-0-029071f417d5@gmail.com>
 <20261128-upboard-pinctrl-add-intc1057-intc105e-support-v4-4-029071f417d5@gmail.com>
 <179603185159.2236070.38743708349831159.b4-review@b4>
In-Reply-To: <179603185159.2236070.38743708349831159.b4-review@b4>
From: GaryWang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 18:14:47 +0800
X-Gm-Features: Aa3M54o7cX1aYJB-7EqTW-6hw4ALjnT-hm4tXgsNqwvD1b8PZ_Hs7iBlZ9w5V_U
Message-ID: <CANYHO6r1VNVbiu-oRgr78CB5UgBkyiWOFzKeK6PzfkwsGCbC-A@mail.gmail.com>
Subject: Re: [PATCH v4 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
To: Thomas Richard <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:44=E2=80=AFPM Thomas Richard
<thomas.richard@bootlin.com> wrote:
>
> > The CPLD I2C pin mode setting through pinmux-select is not correct.
> > Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> >
> > Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> > i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> > with `modes` to prevent the value of `mode` from being 0.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP b=
oards")
> > Signed-off-by: Gary Wang <is0124@gmail.com>
> >
> > diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctr=
l-upboard.c
> > index b9af6dd93c34..bcd2dae9969f 100644
> > --- a/drivers/pinctrl/pinctrl-upboard.c
> > +++ b/drivers/pinctrl/pinctrl-upboard.c
> > @@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] =
=3D {
> >
> >  static const struct upboard_pingroup upboard_up_pin_groups[] =3D {
> >       UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_=
uart1_modes[0]),
> > -     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > -     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > +     UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> > +     UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MO=
DE_FUNCTION),
> >       UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_sp=
i2_modes[0]),
> >       UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2=
s0_modes[0]),
> >       UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MO=
DE_GPIO_OUT),
> > @@ -710,7 +710,8 @@ static int upboard_pinctrl_set_mux(struct pinctrl_d=
ev *pctldev, unsigned int fun
> >               return -EINVAL;
> >
> >       for (i =3D 0; i < grp->grp.npins; i++) {
> > -             mode =3D upgroups[group_selector].mode ?: upgroups[group_=
selector].modes[i];
> > +             mode =3D upgroups[group_selector].modes ? upgroups[group_=
selector].modes[i] :
> > +             upgroups[group_selector].mode;
>
> Not readable, can you use a if statement instead please.
Ok, use if statement for readable.
>
> --
> Best Regards,
> Thomas Richard
>
