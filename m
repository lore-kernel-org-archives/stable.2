Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939960;
	b=DfT5zHKQILeN1rUKulCGiusnCZoR7luQ0ZFe3yxWM67qahLGoOdi17Td8+0M51TiyYEh
	 fFhVxhSWXxUyU3NADuZEfmGPqsQb0j0iz01LlsynynaFWZJl3Bz9tdbLGtQEU6dype0u+
	 Up9/auMM2w1qxc2Rc5D8uyf1tgeqpCu75AsWvafXEMGYrQiCOE9ujKgwvIKMqzIBsBYOZ
	 hrh1+KOPQgIi2+WmndYBg+qQxP4btff9cp4djQA/qf6TRgRRdhihK304X9YwVW1XA3I4s
	 OHlXVM6hBvRCbCaWguG5GeiK11hDkIzABpmhEjZ+9lmDuB5vsNGGrogFcYo5dYg5cEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
	b=gqGvXOj2CCTikw3T0zaKJJGctdpo+Ka6p6/ccg2s+Xq1QxJuuhmaUcBELMEuOYzhAu4L
	 RupXfpn40XFh6tYjYJV+BHBRGdzsN1hsEhnpWs1sbmsVBuRXj/0ieTW3Fjr8BjqbyFRto
	 yy/8r+kvK+UDIA2yVAWjXXA5AYSGYhWI04JIQIFhtg/ZxZhGPaRFUGt0wOpxTe2fftlvg
	 wQFTtbUyX+66A2P/Hb0jqwfhEV4gkQIzAd1JcCJM2ar5IGbiigcohQEprKJVGUc46YUS3
	 E6+Y9az1eu3hv4GqAFe35vWd1Ietd121NcNEAgEnaIbgZp3hauRItpprJubTXOTIpQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5A7606A686
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5A7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so278083241.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939959; cv=none;
        d=google.com; s=arc-20260327;
        b=F4OhTeCv/aHGrJDDUA8AVUwVqYbW4WLoaGnOGeckZ+9w7tBJxuAJCq+hwZO34HqZnk
         3dzyC8YFgYfnf62RjqDyd9q3K6f4/ry39je+CYhWPx5sqHzAlh3He+sHFYGC2ZOx/ODZ
         6VINfnJQnu9CgLIJ2/713qcL1+tCEMwevyxxc8aVreMZAlUAIvApb10tJlTBQprv6xPK
         0JQDL0Pnau2/prplJwNbyT5Bjozci4cBNhNAadf8GuaDjBo+DC9TJqk1ybKYXAunstLZ
         jDaGyig64I3HFmutfi52UdKz16Z3Do9/HB8ZK6WIW8mnMiAYJzehLG4fyrEvzspUAPa1
         LLKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        fh=EjKiweP8z5I9q3ymdALda2mcq962FgvI8k4jLl4WsGQ=;
        b=E02NVZBKoy2frKlq7uIUpFbLghMbcBf9YVVU6IOdO+m96aih5U3MAjUeufDTCydw6f
         CYzxBq629OYnI1U1hxqqEaDF5w4mzzFxvTBYgCSVqDOJGfO0qTcYLawNusoxoPc+45Qo
         MUn+QL8uf8+DCKsrS+niamX8naJfyt0RkHQr2BvrW/GYoc4vN0RA5mE7nz0k67FGT1jM
         bIuCmz74sLnznDgjOKDi1sZYqFJpjHvBBKvErEHw2yYXgqC0jO1n86L/bzrcgB6X3Bmq
         bq1V9HUs8uEmkpsAhw42X9+Rmr5Pv35oGc1fasYaVSTGQZhawxABvP7gQayga0KfjJpB
         MgPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939959; x=1798544759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=JX64fP8VNCe/MonZfWJ9v6877v8n5uH4o7tyP1zdoqo3PxF9taQsBjNepvcaPDL3P1
         Z6YFHgZzERBINmw7hl9SS8+qJaf4Wzn9XU9RQ5X/VETpVy8QEuf0e7JwdSrKUJUEh60J
         IZWdOhCWz8Rj+Tw1BxsxBA35Qyq8ereRly1F7Cl/jLAMYygaNzbQvldbOwE52JAfknfc
         QDBmzO02sCKtPSlPifde+5GvWdWlZ+vz2LD46byAX4q/FyyySNkp+UUB5DIB8ODT7f3G
         gWxZKVP1soViHGnS1u8agyijAtf6lasPu4FnhAyMngwufW7QWeluCzlkCoBSQ8e7G/i/
         PJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939959; x=1798544759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=tNu2o7lrcb6n2nZmpsPcTVSBTMQaQmTcwIzcFS2nEMGoWB0iEYbgiCO0zlzlSV3vzy
         ZBwh/swkr1220TmraJzhgoRTSn0OebQOjsTJFmVRjuuIhvqJ4JQ0qsAOGLeyYqY6rkLf
         gEOc5yFKjAK7ubR7WTc766JIu05N+Vd8BzZSMMqlslTmUnhyVnFCPRYW5d7Ge4y14XFy
         24Ha6Z4PbwJY7UJ8nufnSu2JD4aW+KkpSmLWrA9XZ/WVAb3u21bR4oOvhSeE4zGLj6MP
         YaOPKtItYPf9nXAhcTkFRhieOT4+O0CTOLz9Jz/JfQ72dPrNR1Fvj6+ahY828foF9oth
         IWRg==
X-Forwarded-Encrypted: i=1; AL+hErG0FOZfW/lh9+2b0/SyLNKaG0rJa1PWdD+J5y3ycvO37ZpnGAFNm6nn+tn0MVwZZ8djWNqg1sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCnGqfN/y2iksWeFVjwHSgzbaLjGAgpbUeP/67bh3nFWeZTiUe
	dUndKEQTJF50HqMskeXmUcTQjeEL8OsTZ8RCcpdk6UaINvF4MLrZXYkeq6QPqiZ868XhggFoyhs
	GKlqvZXJlUcL7ern4B1hAjhSbzDBH+2g=
X-Gm-Gg: AZFdTZdc6eeoYGkZ4ZBWfLtj8OsL+R6dVlLjSpVPoUuSskxesCWIppM4YEOYWdorEjV
	qp5yv37DAtPEkJ/KSwL6quIP0mK3d9FVByM2GNzjTug/f0nKNAEzWwgflIXvPXjm1n68EdPxQzg
	hJqeJOAqdAbFZgNKjd9rfHfqWIWMf3HgMsQsgij+lGwoeVmlsjT7VHkHxq0Nj7WitT/OsfsCbsk
	X/mGpmjVDtp0PfU7v8H/yWp87aSmCDZ3zR1jpte+XIyAcIHjcwtwE6FHJ01gt5ZLrX9ptvAwJVf
	KUpfeKfTKYzUk8J+93ra1upKXnvCACVH91sss+GICKlnbxz5bsCc3uGtEXWlK2u+1CU5A0GCnxE
	BYHFK7022fkh8Oo11vlzAldxAf3Ag/LDC4Wh+EHld/PQEFLsaHFhCxhGj1/MsXpfSUXCYqWaRyS
	k4dCxDmbg=
X-Received: by 2002:a05:6102:3fa1:b0:7db:320c:8f3a with SMTP id
 ada2fe7eead31-7ddc003d907mr468544137.27.1797939959104; Tue, 22 Dec 2026
 03:45:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
 <20261221-overo-fixes-v1-1-7de627965441@gmail.com> <20261222094753.57ece96e@kemnade.info>
In-Reply-To: <20261222094753.57ece96e@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Tue, 22 Dec 2026 04:45:47 -0700
X-Gm-Features: Aa3M54quMg0BWcBmNqPYyr_gGiWrAzWVEpvi8D5sJBX5yFyRGP8sYHoqrfzluy8
Message-ID: <CAKs2nDffpopJnFXzw8-CGsbc7xvNR35rjOV6iTx2gfaaN0Oe3w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:49=E2=80=AFAM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
>
> On Mon, 21 Dec 2026 15:41:33 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> >
> > The W3CBW003C WiFi module's nReset line (gpio_16) is dscribed as a
> > fixed regulator, used as the vqmmc-supply of mmc2, but without the
> > enable-active-high property. A fixed regulator without it is active
> > low, so when the MMC core enables vqmmc to power up the card, it drives
> > nReset low and holds the module in reset during initialisation:
> >
> >   mmc1: Failed to initialize a non-removable card
> >
> > Enabling the regulator has to release the module from reset, so the
> > line must be driven high. Add enable-active-high, which also matches
> > the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
> > SDIO card is detected, libertas_sdio loads its firmware and wlan0
> > comes up.
> >
> > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > Linux 6.18.67.
> >
> > Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> > ---
> >  arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm=
/boot/dts/ti/omap/omap3-overo-base.dtsi
> > index 2793821b2..dde53b9eb 100644
> > --- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > +++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > @@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nrese=
t {
>
> so why it is a regulator in the first place? If you want to fix anything =
about the reset line,
> you should use mmc-pwrseq-simple.
>
Good point. It has been a regulator since the WiFi/BT support was added
in 2014. v2 replaces it with an mmc-pwrseq-simple node (reset-gpios =3D
<&gpio1 16 GPIO_ACTIVE_LOW>, post-power-on-delay-ms =3D <10>) and drops
the vqmmc-supply of mmc2.
>
> And while you are on it, you might check whether whether you want a
> wakeup irq (some extended-interrupts with &omap3_pmx_core)
>
I tried that: interrupts-extended =3D <&intc 86 &omap3_pmx_core 0x12e>
(sdmmc2_dat1). The wake IRQ is registered, but with the 4-bit bus it
never fires: the SD8686 predates SDIO 3.0 and signals its interrupt on
DAT1 only while the clock runs, so after runtime suspend the controller
misses it and libertas times out ("command 0x0006 timed out"). With
bus-width =3D <1> it does wake and works, but iperf3 drops from about 8.5
to 5.5-6.5 Mbit/s, so I left it out of this series. Locally I keep mmc2
out of runtime suspend instead. Happy to send the 1-bit variant as a
separate patch if you think it is the better default.

Thanks for the review,
Andrey
