Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796342750;
	b=VmkXvqXAmua90KvgvumWjuzZEi5tM2TlpR6wwp+dRjojot/9Py1d1oZ2pi0kK3odwKA7
	 LadsK7SMnv/oj8qhjAoPoGD4bL/YZatuqwiDPC2FtEv9WLapfuD5wl8CpmiC8XSf2RovZ
	 zFOkgLLxOLPXf78zXEyl7WviJRYeID9a9AhD/E62580nmdZL+ukabgypN5F8Fnh0dcoia
	 BU1xuDqag0kS3teifRb5CplyD36JTR9jbFV9RQ9joQxjTn4s57w6fB//iaOOfIco57Dfc
	 xIjThBEgRylcU/oyf0w3AR/ucUHXS3kUzuNS/DZ1U/QS3JqC3mFDzcijgaLbK5C5szg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
	b=MAyg+WdGmENNS0gkCWfAD8JBzPS7HdbTYTOW/5SRdhn5L1+GXIzMQUoiQVXKHc5+TUqe
	 z4CAABxYDSshSvzQJ2Sd7sec+Lz89bgT3j7v99+JRCPbeuepWLPvw7rnFgPYgI8YXfLaO
	 QQMcvnmQmPXF6h4Ap1UeIbi9CJEPtQWfKVf+/cVMkch/gpdniWXsMWB0Hh44RT3hwQLFt
	 SI/QPEINrgPx3QznH1Wpi0qvjLIxbxXk5nTKKAWqtETt8neHOZwfXQ9Islz7DadNmb3eA
	 QP1imeorz9SXVlkhYC6wKfkWivOlea16tBVNZKijovQ8c7y5ljioB/DZ0dshl0HCT6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B6B606A685
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B6B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijGYVMj2
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so506438a12.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 16:05:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796342748; cv=none;
        d=google.com; s=arc-20260327;
        b=oWhrDzgsi/WmYVKflCvcyntizRRP/2yw8hKNycCa5QKYcivUf08MYhnN80Qe9FLfmQ
         sb8ixaMpCr4OFXkdcKf6g9Bp9Z7w16nai0CXRxRFbWrL5JLo+ouZRgU0cS6x+89f5SXh
         BkMNs7fxQYtIadFuoIu3Pzxh4yQcbhL/QdrShcJaSnZu6/3kPCZZhXIZPtsvM7Qyv9rC
         7v8muBZ5uN13U35vaN3mocKvnp8hiSWaKm5Ly+dFeY4PQj30QJzBP//Tjh8E0XMypqbQ
         GXZEyrNUKL3MIl5fztIGbGL38zqE9wqgzhiHGqdF93c8z+7ehjsJsGPO0XLNjtVSeaM1
         bknQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        fh=bGC9h1F0yZQXr64HsJd8MF6tc+qPioAyZ9C5QEJJC3U=;
        b=TyX6gQ8Ke6e8ZwwSr8LWKV0Nsyztt9wgYfQ7nTCBQw1E5GXpoKZK6rIo5BnobZVMwD
         QtifjV1hpT35VYTboKspbx9UfZyXiSAFLhUcMC4GzyfmbFAOw9fMjyJq8x0nj4zFUshK
         AemqYcjiAs44/lZrJsny+28NhnzNF8flb5XbQcHrNKkQnVzs7QkJBQeegN4JjRvsVW0Z
         2SAONYAmHpTYqHyfjZuZXGGM7v+GgVryTwgBO63UU+nIkYzK5QPLdbuwA5VHWNKKopDQ
         cIVnim67lO6UbVZd44Ia57AOl+fGx4bsBdJUjeIcRst8CeJmfHoqqOXTAIIGZfYXr3vG
         wBuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342748; x=1796947548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=ijGYVMj20D4GVMpNdwlXZSzoZ/00R/qYvC6xce2xrHPz1+C3qP3B0/2XRsnvoQSfKl
         nUDaxRvXlInWbFfhRfIdmbRKn1nlMI6YA4zlfYSh5hoihhEL0ETkC5tAs8SYKsWtg3I/
         rr77cIaHTvozFRUzXDBKEauUHo3AMg5/04pXEUL13XajRJ9yHLE3ujTwcmnWSCJW10C4
         qO5w9y4fn7LNyTjyDPaUoAqXgsePgef/LqadG6lUKUggnz/tPH5eAeIRCGHl9sjAmV31
         qNv+lw38m362+M1xMGkLFeoL9coR4C0jCObEZaOoL1FNLEY0EmQys3EHvBQ9sMew1B1v
         oINg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342748; x=1796947548;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yswm+8W7QELR4IglEzADmmMmuJzL5g9IRSkILsE/Oik=;
        b=rIiEwwLxr68zxwI10+BsylwehO8p5/my6SwX+QcfHQQa9/eB1fFD7xgBL+Isw9U5rH
         o5rKYWrBgAoPR3vlCxNdD+XsV5sOBdrGjHTHRLQoUwkpkMJZFHcMvPBaZW9ykG+SQGID
         B3ghavxi3wnnqsvUL7C4W+kykYjZc1kpYs9fHyUTPWjRBCAQVOwygsZeC+/jrpA01mVk
         yeA3lcqWc//KmY0ZceGZ5R1eON50f6sEGa11ZinMZgXwfvSmLb0MKrnoTWMRnioCF0m+
         kU5lxVP8HEifA2DuixCaE2r5oHAMi9SX0SPBz3DGl7+wTKpvqpaKCZxfayTsnc7+2RkV
         IUJA==
X-Forwarded-Encrypted: i=1; AL+hErG6apzW9m4VoLtjpuST6mtF3LlMqTYG4sNPhCpY/QMjCMIQZ2C1Gpti3KKtZI0wRf4Cd/D4BK8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zOT/1e681LAC6UrtDsVpVrVxNr8rgF/pyWl5lZax1mO5bSAy/
	l1lDV2/eRfw9S1VxU7/Rm2I1UG3yC6kzWao8e7pCDC6uVHpX5XX0p0/cKHzAwOl65afShtbHU0q
	Lc1833bu0tmWxmuZXIpn/3TQ07jAVImA=
X-Gm-Gg: AZFdTZe1wuD1/iIzzlxHLI5Kpt+SZoTzAacgciQ8AY7IUJmyzr9uUsFnLDeTbT7621V
	T/zguEXitF4K4g4+rSiZ+JNK9HlZ3Ra1eY67VPfZAfxTAqZn1AhYZXBgrX69i3SM7ZLQcPUo2an
	bKN5qPINkc9TMYdqsDG+j1WcoU12LLNRVJ6AeUiuTK6vKVbuazdO7uEf1gGXVPKfPdPxZLbU62o
	GFY43zLW9OnLZ87vwyD/PtYCmFjQIJzxH0IcXcKiSQainm9uqMVicX2xMsFS61xqphSYYhYDn48
	KuXK31rc0IusaaqKTv/A6QQ8LQGEN+oG7czEFvBegMNwoucA530t16W356bcdzFJPlgm9Odp4UC
	hWIRq+7s32r3twcwMGUtlQAEwTl5tzGP5eUQW99h3QIhyFLpnIGjfdcVX1TokaXnBcM3OKMGidC
	j4VBhg8XYEV7K0LuPmuJu8hkMCIO2UfHSoODDAQ2ezfKPzjG4rqUbmnnS3EVfcGJ/SiOldD/9L8
	C9LiY6QjElIA+WqMH33EVCYb0oHwPtjesa/o+aTvw8GYkcMig==
X-Received: by 2002:a05:6402:c9c4:b0:6ac:c1fc:8a98 with SMTP id
 4fb4d7f45d1cf-6bcc225a1demr232302a12.42.1796342747686; Thu, 03 Dec 2026
 16:05:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
In-Reply-To: <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Thu, 3 Dec 2026 16:05:36 -0800
X-Gm-Features: Aa3M54qqN0EKqUBZxlTbDLNiyMKkHFN3UDjNS6qar1JZdxrVLNmNK3vFAquXYvg
Message-ID: <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> > nor removes the chained handlers on unbind.  Unbinding the device tears
> > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > remains registered.
> >
> > Register a devm cleanup action after installing the chained handlers to
> > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > mvchip are torn down.
> >
> > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoC=
s")
>
> Does this bother anybody?
The issue is, Sashiko is enabled in most places. If not merged, it
warns on other unrelated patches, preventing merging for small
obviously correct patches.

It's very annoying yes, but there's also a lot of technical debt.
>
> https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
>
> This patch is from 2012. If it did bother somebody i would of expected
> it to be fixed by now.
>
> Linus has been pushing back on patches like this, and i don't think
> stable is justified here.
>
>         Andrew
