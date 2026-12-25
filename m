Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196096;
	b=WbwUAbesTm0gfm5MFwpGIXpj845y+WFJl768z3A9MaWHTxNaqRYtUaEiUjVsoU366sbV
	 QqN0r80qcYdXP5vmq1yoXWW4k4AylEwPc5r21+BTX2jrBaOvgOc0sRebL+ia35W+kpby8
	 zY7Y7NT/dlC7sIuIcVFQkF2Uw6mydeuAJsfWjX+qCt4XDHQP4QhDCQX7+SkXpkoCKL6Go
	 wxlttqS9sEpc5fmudpMqYupIt+MDnUJWiztDWlrAPrUgN99POsG1GKZYJ5qz7UW1GiU7g
	 b6lfNL3e1nu11Tuoyw/QiwWyUOpq7A9OnUcxVx5AmpNPSatMC7rBR8jHL1xOaDSe85Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
	b=I0VypR/FFSSnjVj4TLYVUwcU+0s/14tmmx9Cm22tvEGp8T7JcYSjKZSj2UAsIqGLjEv4
	 wMW5X7QVNOTMJQIFDb8hs9/xDpNgeTRiHv7JYMRdAJNLr8qgmnp2wT3uX+XqyH2q+K+0i
	 VQCzlaV1HbRfwR3WiXQ4LiW4YpUhIanqBYxOGmAOApck2OjWTc1AKM6J+PyXaDh4+wUOs
	 AvYptZKqf12PHbGFvICUDn4/R5DOnwCMQbc/OYLSG/FTNLIeFUEgOzoMCropnR2SeKPfa
	 KssfqI1GyJ4oYRZAFKp4VSsBX8sLLJdhm22eaP5cbxAquEyORwVsqGlsjIpinKcAamA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C811606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C811606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv6Gt8EC
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso7136745eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:54:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196095; cv=none;
        d=google.com; s=arc-20260327;
        b=WYobJDzsvaKweZHVU5RJYO2c2m/cZFmu0Db0V11x6BIPeJLi3tBkX5OPZJdrKRxdK3
         pqYNBUhicpZhD3sjjynhFw7WjJauaqRqjFVylGa/nhLFHnk4bqVPYu73GdvKnq0CpQ5l
         iTV+0TT6MBevPzJqWpQnOtYLrVN8hslP9Y0CPJ2DeS0kU9R0Gz6qbXDjqUNzk/o1mBRh
         GA7jrKxHaLoIcJFZIys9zoK//rwqkPNAlsPZHNN2i4ZipAjejvHKXRaWhnMqdBtmwHxX
         vFgoGpJRNE2B5BdWQYrFh7YnCruivfupl2x2U2q70gXuXJDe8wQhXW8TX/YaS/cXlbCM
         3HZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        fh=bvVntqgF998oBmdYvo/cZ/xsajbnEgIw6Bhucjy7xyQ=;
        b=YVibOl+XwcVNZma7fwMmn8akzb2BckqS5AYg7nm1DCPqOpGL03q9Yb3fUiSYMBZ27r
         42M929V1rmmUrxMb8QAkW9g/0yrEZ1aVT6er/LBlB8sXgS6Tl4BQzU9FRo4YZkk8Zu97
         Vm4QYh7uB9w+DrGTYvNi0GE2QB0xXDl8rcMYlJdrvHYtj7B6bNpkhiKdM/MmQiUEyvO3
         7Q9jYX9TSOBf2Bd6i9b3iAcicjpC1dhXJVBmCwdwj/kBx3BDg3b6GcMdjfGvxnDSYaKZ
         0u98OQMEVV6olq5zmV08psEf8WLSRPtktHCyqLBJ+7l4HnHc6XxkGKfxtwxV0g8pVih0
         Iw7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196095; x=1798800895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=Uv6Gt8EC+Hhaf4TmsgLgCUWeSCRY79VnzhS6IqcV6xpkpNbitzSWKEPHM8U2Jdkh+D
         zOqaYJhVWXHAJYRwl4vD9znU6liWra5aCmYrKpETJyDjrPDHzdzJDAzsjk+Kz0LfhEsR
         8DG5FsdRr65ClWOL33BhVK4NXu9+53yAToj9Po/gvtmr5GLLy3slHrjT/8Vetaty1/xC
         z1uThQwhfGobfzwUiufC3FNAr+L0AFR+ce1hYLKXaMchcBbdyyR5vL8Gv9KtiukT1Gc+
         Wi9VDbU5Zq81lfhNC21dWd/d1wss98ds2dKJaohWV3oVvd3BSLKbBxEI0UuQD1uz53uf
         VyfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196095; x=1798800895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nb6Tn6w6gBiWOCtXB019HRC3hYmyCQfGlfSWaeR6gcI=;
        b=Td9e7YDFj+JroC6Qf8TmLJdQYsEBGopNXgFj3R7UcZV0O6hhVV8NumTiefFQZ03LyL
         tq420fURWgAOjBhiYGO6DrIcHSkzHiopgEbxRK4Q6R3zuPn0PuPh1K/AZE9bQ3VPJ0u/
         oDfZkFYwWeGbZpHcHpFrPGNJ86Rj+nsjh0R4H2wakvD6fHtHdysOKqjNDMv+N+WiEiQE
         5JdO+WktbZoy1jPTIHESnjasB0bEujpWUT4f4qiJAHgNLlsPjnx23Nj5GhETOpIFI53i
         bFAX6B0GDKvLCdgU3yxdUZW6dOxilxEtgOfTzUggjRX4hI3X0OG34pLbQuEU8hnYm57w
         RoiA==
X-Forwarded-Encrypted: i=1; AL+hErGJQNWcJDFROSYfnh8YY4jbprQJGvawOTEchcGAIeOYuUC6CGN8QFBxiqORHqGGDfoEBwfUWVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExV4gt5ycMr/HjqDVMQkUPS8nXmoyqjON6gHYvfSOYXLxyFWZH
	T+xUslkvuAOovynDV8PnSc1xCYzickhNTXJExKNPlYNhEQ+1rumTFIcKtJDFIJ03vJKilaf2fsj
	WQWtVuWTxe6OVg/ADWS4O41mSLCb2qVTm5CcV
X-Gm-Gg: AZFdTZe0RF3cmTDDmpRQdwS0pohyp/YgIXldAWiv790V1crJCJDT4G97C3qi2/KQDnL
	ZBq9cEbb8HEjRRSKAXPTzf+km5kSZ0XmkpPPirsLRdiaZ/OIHuUdVV/xhYoWAMzFEuOwjfELfnN
	N7ast5xgx4R3OkbEBFgS37pImOOgFyMA8JA1DutMruZ9cBLUvYmttEo5VKuIPsk+FxNZN2l+L7x
	3wuyV7MO86GlRKtU2NhfullV8Q3Hh7mmP9D2V3MtwVT1x942cdcqwuvFXMJOmhG4goAcHvvQeuE
	0Dtu2kLTTm/Yo3VoJaEHEFIl5jS55Fk6QVbF8FLu79DnEIb3sGly2mjNSSglGKZtPPT+rkEFF7p
	kneIcc86UfRk8Y+Y8gaw1DcrnScETRZbA5r43RLz1bsAsblk3CXo6oxXAaoRUPjE5H5rDb3Fy1L
	ZeRW9o9ijYDigJBI+wV7k301W7hYCMyhO+wQBFnJ+Bz/WeNZVp8Vw=
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id
 5a478bee46e88-38b142e5dacmr17023553eec.0.1798196095449; Fri, 25 Dec 2026
 02:54:55 -0800 (PST)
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
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:54:44 +0200
X-Gm-Features: Aa3M54pumCjjgbu-58Mfho4v73ws0za3H-EHpnWRAdLIOa3znnPhxX-XvrV2Geg
Message-ID: <CAPVz0n3u-csFs8weieONaJn6ZQEOY1dRvBuDBCePS41U_DmASw@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, linusw@kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=87=D1=82, 24 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 12:2=
3 Luciano Nery <luciano@lucianonery.dev> =D0=BF=D0=B8=D1=88=D0=B5:
>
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
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
> ---
> pls dont judge me for the AI, I already got another model, but I didn't
> want to throw away the limits we got for Christmas and already had
>

Hilarious, this made my day.

>  drivers/input/misc/isa1200.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
> index 8885c13c57d5..5d1477acdc60 100644
> --- a/drivers/input/misc/isa1200.c
> +++ b/drivers/input/misc/isa1200.c
> @@ -314,7 +314,7 @@ static int isa1200_of_probe(struct i2c_client *client=
)
>         isa->pwm =3D devm_pwm_get(dev, NULL);
>         if (IS_ERR(isa->pwm)) {
>                 err =3D PTR_ERR(isa->pwm);
> -               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL)
> +               if (err =3D=3D -ENODEV || err =3D=3D -EINVAL || err =3D=
=3D -ENOENT)

This seems to be valid, your model did good. Pls apply Linus's
comment, with that

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>

>                         isa->pwm =3D NULL;
>                 else
>                         return dev_err_probe(dev, err, "getting PWM\n");
>
> base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
> --
> 2.47.3
>
