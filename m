Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798399869;
	b=G3/ZI5TLCTyG+5+jWvQqALfR6F3NgMhV6sVG4GTd5VIRF0+eJDm7t6VByM9OEl01X/2A
	 T07fjfCFcujtvs8TXxlbKwDDRp1DHAaxR3Npe6t5Mp2M3zdhpE7lH79Pvt1C7txH1A9H5
	 KVGkegXN57SHCTWhNXJrR19uj33eo1VWaCRNn8KYBjKJsO49ObQSI3ec6bE+uFGr7AVRX
	 2OmDyh4KP/uGQrY0HHimnk7tB4/X+br/sc7fBUAyPR/0fS2zY3BaC91mLovcyNvPHpFpZ
	 xRoyswQ1ViTBqjL4VHAIxliHTUXWhGuG/UIZqGrW9WJ73gDKtT8VcTlgdASxSBsV5NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
	b=RBQoqSG9qfQYwdnuX4cQpVwgwWvtAID3p9IJy2Ig31+SjNOXspB2+JSWFjv8MwhgtO07
	 G4iSteRiCr3iAISVai9fgdTdVVKq8JYqsx4MVFYJdqBTvLQXdG6OcIqU3sy9FBLpj2z3Y
	 rlRca4pnqYfZhkMkNfP3Zq8OYiZK+12NbGFCztjpiM7uc6REpryb+nU67RC1hShWgYTXe
	 eInu9LCFq/mAI1KiOa+5GOcQ3sm0J3oAvhhIEN0SwZG7uONcET7/VPTyIhSAXLHf2RxX8
	 NkPYLRjX31Y3wI96wKMeQ4N5nxBa0o1aJsu9RO4DmMXfJWmaiqSEpllGHoS3cjWOv+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jIL3sJ/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BFD606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 19:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIL3sJ/2
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd7b3ba458so2698530137.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798399868; cv=none;
        d=google.com; s=arc-20260327;
        b=Nsy9QEOqDU0Cbu4BQo70MZwtp1aXiBxO6vsQT33ib0s2+s+EOEfsnMKQ9TObNvk+g0
         DHRb+4mHs3gF9PWF9nQX9xQpOO9824CAjq/R1iOhHQFMrhW8ZJElJBT96L0HFWTV+r0h
         s8mKjiyPJh6XmQFf/TD0R784STrtq02rUB/IRBrYctZnfeQVPEsNvM1bnBut5h1NRD3P
         HGJIJF2dGZoyJOiUAEJMY4lBVozUMRF91cWxQjO90lVsWXM/xVh2q/CEcWLTgzXP18am
         z8lAq0HpjVWLAZeN0e5nExvcpLum5iWVeO2sjfcDPMJIllpp7t3MIbgt+uZ36D9ADJor
         bAiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        fh=3k/EmRXKdVyNEHgNf5o2CMoqfWWKS8eytZFkpsGXuzM=;
        b=To7IAjophq7cSFXdsKLIORNAN5rSzD0MhzLbkAZSfWUuxco0bjWP+UWqzUr/3bnAdy
         Ljhc+WBqrMJ8z+mUrgLNditr8tp1qL0mtd8p7bnn3mf1zYbGDisLUSy8pgFPqgJuMdNG
         cnoPp+fTOZqQJ4MIEFCPIFkQF2USPgTeanYU67zi1FtrRM/5ecE6zCSTBBsSR3+WHyK5
         3l04fl7wFLH5w+d/6t2g3+iEgLiGwN+gDs7P2BpoCT3v1a+KPW4cq3DCn03GZ1L69wbC
         LOAqOP+ddnaRZ5vRlvlmIxlVjxvKwlslAYltT6Spkc4w5s6yBMyTfpVyyjBCxuiZj5/0
         /uaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798399868; x=1799004668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=jIL3sJ/2ZUX4Iz9KxHb522R5T71WxXrAlZGXjMxX2i+EKCFuOZ96zanc/K4gMkY0FR
         6mi7H6hndVX7b9cs3jMiSHKAYacJaX26p4K9rieV3dUGvITH+EOeqF7TKwaYvmbuQ6hS
         n626SQfV7DhOO7seNF1dmRlP/6cd0irBH6cmmEhXYkVknVpPYG/12wv1cMwEHh8XEh3P
         M6XiCXNAsGXPBhvpY1jAP1Raj7K0Iz+wQkyymmozRmNKBC9zxQ6tGJ1Uh8WA7UMKl95M
         cD5q992+lVBXE2FBn1KwK11DoCTF5KicZl4dqg+Wkn1cosV3/czW9WFvcAd7X9lfAQxT
         tajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399868; x=1799004668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=zuXjH2F04/N9Lq6ayranunZNqEY9LB52ozvyU1CxUxJX0b+ACq8CWR4Ua2ZX6C7tfY
         tH6TdnztgF6MMJhURjOpMqeIYluHdinmMVga6Md0wJiF56/uOSk5r15xYImHLsF28pEU
         G+UC82KqnHcnIVWN9BQ7/Gp1MORkip02uWEGH8Hc+sB+aa195ZgVKq05UzQK/Kmcu+G8
         q4DYvopNGu8srjgvDfZEUjF4my7hhGy4igJfazmcFw6MffI+0/pqYX1mMaNgKC4Sfoba
         7lBs8k7+NrpQ9GpJA5VqO1CX84fmEug9+sCCBQj1vZTER2jaCJG5FEcNEsASUI1bqfrn
         3Glg==
X-Forwarded-Encrypted: i=1; AL+hErEPFswyols6nWPvm6KxVzwMS0uySn+CAI7nBMq8nlLWPI0v+65FT0MVCzfc0xRm1Dw7gwqwxWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvZBP2gRopkRV6/dAlTWuXrgo2mrE+CxqLN1jmf43Wecl/4j41
	aONtm5rV96Umlb8kNXI739OVgqf1uZT0eCzqbhcvnLpB1PJgmFIZ6sfCxn7Po4cvWscCpFTcvMB
	Am2Ej+UROHkiZ3U55BoRIHX0fSZNuMR0=
X-Gm-Gg: AZFdTZdYb7l2PutMncfyvAI0Ct+fDlr06ypde/k9tBTFO1zD/iqZtdr25dY8yefV0nW
	Bkj0Q/xwiNTNUDu2rLaM/tHjxZpoCesXZiZwcX7ivhLVJuo5+bVWja2ffN1ZSHTTILG8gQSfeAr
	Ifuq/b5f8kPJF8khEGZv3LWX4b0sLXf7kSHJv2upcZQlJLSGk72zGe9+TVqcPwCVu9OTukDIpRu
	NXjI1YEhs03jpEJBTg5I4XlUqjkMp8JmcVc9UKIKPP2qti9QTM25njKma7iA6w48yRA63TswJyP
	6yhexA1qCW7j86FNUFyqugmjMPadl2Mn+q1UDJIhUMGh3c7GfCWVeYWpMcep8acCuc2tHlz+7sc
	FjS/O/cYH8WFluKMtPK6vnZznm4rTMWfPXa2fw9KUyXyWRvdXIgq7SwyzLSb/YsZ/khGp2rEfGc
	evQB+X
X-Received: by 2002:a05:6102:cca:b0:7db:110f:d257 with SMTP id
 ada2fe7eead31-7ddbc09b268mr3843065137.12.1798399867830; Sun, 27 Dec 2026
 11:31:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com> <20261223195539.34aa0052@kemnade.info>
In-Reply-To: <20261223195539.34aa0052@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Sun, 27 Dec 2026 12:30:57 -0700
X-Gm-Features: Aa3M54rNwadyUXilf6FoBB9kkCoeDouGdJj-bF6N36jQMR2p__UuZ9fZWxnEKdM
Message-ID: <CAKs2nDeUx9b7+s1iKaQVRySftdZQ8W49tVo3_G-CJyAvx5e9UA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ARM: dts: ti: omap: overo: WiFi nReset and CPU supply
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 11:56=E2=80=AFAM Andreas Kemnade <andreas@kemnade.i=
nfo> wrote:
>
> On Tue, 22 Dec 2026 04:50:02 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > Two device tree fixes for the Gumstix Overo, found while bringing up an
> > Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.
> >
> > Patch 1 makes the on-board W3CBW003C WiFi work: its nReset line is
> > described as a fixed regulator without enable-active-high, used as the
> > vqmmc-supply of mmc2, so powering up the card holds the module in reset
> > and it never initialises. It now uses mmc-pwrseq-simple instead.
> >
> > Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
> > instead of running them at the 1.2 V the TWL4030 starts with.
> >
> > Both were tested on Linux 6.18.67; they apply unchanged to mainline.
> >
> > Changes in v2:
> > - Patch 1: describe nReset with mmc-pwrseq-simple instead of adding
> >   enable-active-high to the regulator (Andreas Kemnade).
> > - Patch 2: unchanged.
> >
> Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
>
> BTW: regarding bluetooth see
> https://lore.kernel.org/linux-bluetooth/20181110232034.17277-1-andreas@ke=
mnade.info/
>
> That is missing reset handling, but can be an interesting base anyways.
>
Thanks, that's very helpful, it's a close relative of the chip on the
Overo. The W3CBW003C has a separate Bluetooth nReset (gpio_164), and
it comes out of reset at 115200, so it also needs the CSR vendor
command to switch speed. For now I do both from userspace with gpioset
and hciattach.

I'd be interested in picking this up as a separate series once the
current one is settled. Would you be fine with me building on your
RFC, keeping your authorship? And do you remember whether a
device-specific compatible was acceptable in the end, or was that
still open?

Regards,
Andrey
