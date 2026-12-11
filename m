Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002542;
	b=D7wfnb3HOc8RQJUCin1NP+gSW/vMC1Fm71K43Z765xXjmFWLDXnjOIAPOiNgwbM7Aj/h
	 ZvmPOdg+THWFfeqkyrC3jXU1knCPk63gw5s0DhZOzz41bKzXzFIVjSIVVALLtKJZLcSoG
	 qbvQO5JQQ3oeRdv9RkvZBECr5/QldCYa1JClLKLd2jFgw1DvWHnpL3/W7/UuFo07IeRar
	 s7V0/nC3LURvVWrAqUAHMDqUHvW9k4SMgi3GwioNfuTLWtXTqMKl+EyRwa0zenvkOTqBV
	 S2ETGbKxJlm7dkObmupdS04rAqHf50P7GHS03/qAYZA3I7n7DvhOUW5OenwAmGVwcxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
	b=lrQkryapmCVA3k8RtBQtJ/+AYXe9cDMR0INfj+L3ZOlFdj+9kYeJMAcrK1OJO68q4ttR
	 kyB2/l8REUSHijklswQZG0XA3JR/0Ulhqp4e9Y7sFmpkkehYt3PnO+kqNqaPt8uzGAjWT
	 MYOWbm0cDSFnnXzQf1YiwImSJUKtL6VSGpRHmT0OdSvOTy6+TXc4sD6orrmC6Dxv0Hwlo
	 55OBri2Qq2unVn2xEm+j37VPObHLqJPA7rZXH7B/E4AsFAg7o9rG4NbPf0CvTLQ/qZrRb
	 u31qJPPYEq/wGIE2nXVJEYBOgmSKDRTCaFSDkCFTMYsLLt8CMob5CoB/z1t/zU7c3EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6wYEweZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594CB606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 15:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6wYEweZ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso7184617b3.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:22:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002541; cv=none;
        d=google.com; s=arc-20260327;
        b=jnMFZx4SSoeD1eZsFCM0WJ9pxQqWInQXac+lt1TMrbJRrAvE0Cg4cfn3qEsLvdMPsF
         Gxum+TGyonHi3+ahMk62pxAJzH2CSNBlJnx+QF7zNAiG08tDr2drlQ7O5py/CeZ5QJpk
         oKYZkxxUdHhBwU0nt2wk1ZpQuCIo2J2GTLTTN9j3ri1YTIAnk96CDvDZRPIrO3u5S8TP
         2ynvcHXuIwXKXyTnft35YjBg2+Wh6ss8ulfb9vJ8YxE6bnuzM+05OmGpOzNdcG25ogwp
         cICEAjRrL7Zjbsb8J0Go9vJ+6p7PhdxO3RVBvIXpeBrN3hn8O/iKH3fXn/Jn+pN99Bus
         UX0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        fh=LqV2rMCjyXt00V8Bu5OBkdkt6kJUR6ug4kJSCnLpxoo=;
        b=eUAH3XPvjS2DiWKt2kwYiluhR/tQ8ToSfdG7cZJLXP191DC+nKadMyL3NZFN74nTSq
         eqoTUd1WgFa6XogvNkI8/9jm/xDnO9x8v09akhS1n75G44b9+KAJOlbyv7+gaMXU5dyB
         TUadffOKxVivcrf+oRWvh4hr+sO061we/7dbEYHJsUnm7b4CgjJknHriYCf4ETvSBZm9
         fFBSt/wmYOk2idy2Fg71ThBVtEcXDrWDbZM6Vte9WhCv5TS7cSPxbiITxfGCHPPrPipx
         Wyigh987W/izKoncTfRPSWgNfqvV61JpsKH3bDMLOMM+1OSV4cHgmKGi1syuNl7d5mI9
         iUSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002541; x=1797607341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        b=C6wYEweZ6DXZM07EnGp08nH4oohzkZGlXIidhwEwHrRxwINsBu5ePSLYipV3+RZdX1
         ioSbIsXXkzlu/sjDBw/RXKpfeQ8hHhrcF2fEQD2sfkghIqtCi79npzpI8LmvKUuP9x3+
         Pzxa/tEdubZ3YiL6KgaXZsdl+cfyMDDJKSbPntbGDiCHNxWSvavbzxapiq1te7MWiRWF
         dFC+vtoL+kHRW38TqfoHwvIlNn6iqSLRTklG7k4sgbsun8vRFDdSY5wUkbAZrmeTj2v5
         Pguk6BJLHuDCYrsu1mwjBPvSRS0JViFI6x6pZdAA+P2Z7ehfhf+t7O4vJFWVHApPKe7X
         h1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002541; x=1797607341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGx8iSV4qnGkCVAbrDNq5ZO92iYHkEOhTKW8NxpR5BI=;
        b=iioC4ouxrke5RBa4g/Saz7dQTDf+/4QYtrVz9M1iAQcGGsiS10zuStU11gossT76xI
         d2NibfOKpX+QvwHuEnEBRrIofS3J9M3LfKZ9BQODb5jRv9WeDtZSb5G9uP/QBwoRgUN8
         0W5NhxQIJRFUkZTTEG43Fz/f0ju3vKucAYaa4KQ0TMYrYZoQBHzXLXk39orJqqzcbR/n
         x8WuVBDc0DdNIB/Sg4UJeDdvnGSChAslXMM7yxkq920ofOzu5ewFqCkyKcAGA991kh3h
         i4w2IqEofZ3Ogs8m6O9oL7L6yNxjEf9fQ92FLYYoLs1vM1/K1+XlJ+dnSqxurTgfZHKy
         FUyg==
X-Forwarded-Encrypted: i=1; AL+hErGr+81jQuy0Cq4XnIPfNPE3d6Zo16apPfJToO1OOVbf6zmdihiFRM+1jBxDJfbIa1CByPx+t0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKoM4ks4gTyfgeQ/ZQzt24he3D/OLg/i7VPQplmdeMvv6hkF/o
	yZzM8guax329caOUm/uCmz5H2ryB76boE80Dj2HqOnonr1Lwh6tqpOeWhvncVBkp1PQcZPiRMub
	4y/5FSaysGp+55Rg/Ru+FVEq5hY34gmiADoUaiLU=
X-Gm-Gg: AZFdTZfvW33S9iyNrWJ5HUmBa+HtZ9X6OOv9C/x6Smsu01wmad1h6bygfyhQ3fvPXyH
	30izF/vOD3MvFHmN8Qjnd1vVoDYOuit8JOBBFJoBkALJ/lJDtQUgzs1tD2N6gQRDU6G8yZu55h8
	M4BxCwWboUqjk99asZnOLqpYOiNGSHWcdn9LAuyk+7Uv++y3uGoOtVqI03r7lime4sxR7VO5qmf
	zip0y2pJ/o1oU2uIlAfaDySon6nXX5ZOjcm/ECQyRbRVxMm25Iy/CVZ7qkDKHDuOemggaOJS1c1
	hCd9KInoATJrHN2++PFELqehHMOzuKQM5p/ZzbBBx6YGwujc1DCj0vbexYNr8thwTCCn1L/FQ2D
	zB5nYvU9YQ3lgIS5oELs6qcvlFWJns8o0cwI9Wvg=
X-Received: by 2002:a05:690c:85:b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b75eb0d742mr20501007b3.56.1797002541258; Fri, 11 Dec 2026
 07:22:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pinctrl-intel-mask-before-irq-v1-1-362347f5f59b@gmail.com>
 <axvppZgAWk_MKeil@ashevche-desk.local> <CANRTNrM2gzqBQnA4wA8Cmm-X9v+zfGyMJVtSWs4A_DonLUQCkg@mail.gmail.com>
 <axwNr4B9ciab97UQ@ashevche-desk.local>
In-Reply-To: <axwNr4B9ciab97UQ@ashevche-desk.local>
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 19:22:10 +0400
X-Gm-Features: Aa3M54r9pVXseWVxScqrg5EH295P1zuRzEvQ9w6vOGb3icOAA_So6KEk_1-OLAw
Message-ID: <CANRTNrOFiz+DRtuN5cijz53SMhUV7yBZEqfegLY4rFyGFNwV9Q@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: intel: Mask and clear interrupts before
 requesting the IRQ
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, stable@vger.kernel.org, 
	mika.westerberg@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 04:50:23PM +0200, Andy Shevchenko wrote:
> Can you review and possibly test this one
> https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.inte=
l.com/
> ? It sounds like the mitigation to the issue you described.

I had a look at it.

As far as I can tell it addresses a different problem: it lets
wake-capable _AEI events run their handler during s2idle and only
wakes up if the handler reports a wakeup. It does not change when the
_AEI interrupts are requested or freed relative to the parent handler,
so it does not close the probe window I described. It also does not
change the probe order in pinctrl-intel, so a stale pad left enabled
by firmware is still dispatched to a NULL domain before the GPIO chip
is registered.

The new path is not exercised on this machine (no _AEI events are
requested), so a test here would only show that nothing regresses. I
can still run it if that is useful.

One note on the patch itself (I may be missing something):
pinctrl-intel enables wake on the parent IRQ in ->irq_set_wake() and
requests it without IRQF_NO_SUSPEND. When a pad fires during s2idle,
the armed parent IRQ is then recorded by pm_system_irq_wakeup() and
intel_gpio_irq() does not run, so pm_wakeup_irq() returns the parent
IRQ rather than event->irq and acpi_gpio_irq_wake() would not match on
Intel without a change like the pinctrl-amd hunk. Mika, is that
intended?

Separately, Sashiko found two windows in my v2 [1]: _AEI pads can be
unmasked before intel_gpio_irq() is installed at probe, and on unbind
our handler is freed before gpiochip_remove() masks the pads. Both
could in theory get a shared parent IRQ disabled as spurious. The v1
approach (mask and clear before requesting the IRQ, original order)
has neither window. Would you prefer v1 (optionally without
->init_hw(), which then becomes redundant)?

[1] https://lore.kernel.org/linux-gpio/sashiko-outbox-263724@kernel.org/

Thanks,
Timur


=D0=BF=D1=82, 11 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 18:50, And=
y Shevchenko <andriy.shevchenko@intel.com>:
>
> On Fri, Dec 11, 2026 at 06:31:07PM +0400, Timur Mirzoev wrote:
> > On Fri, Dec 11, 2026 at 02:16:37 PM +0200, Andy Shevchenko wrote:
> > > Can't we simply register an interrupt after the GPIO controller regis=
tration?
> >
> > Yes, that works and it is simpler. Once devm_gpiochip_add_data() return=
s,
> > the IRQ domain exists and ->init_hw() has already masked and cleared
> > all pads, so the stale interrupt from firmware is gone before the
> > handler can run. I tested it on this machine (warm reboots with and
> > without prior dGPU load, plus s2idle suspend/resume): no NULL-domain
> > dispatches and no hangs.
> >
> > One difference I see: pad interrupts enabled during the registration
> > itself are enabled before our handler is installed. When the driver is
> > a module, gpiochip_add_data() requests the ACPI _AEI events right away
> > (they are only deferred before late_initcall). If the parent line is
> > not shared, that is harmless, it stays masked until we request it. If
> > it is shared with another controller that is already up, an asserted
> > level-triggered pad would be unhandled until we request ours. The
> > window is short, so I don't think it matters in practice, but please
> > tell me if you see it differently.
>
> Can you review and possibly test this one
> https://lore.kernel.org/linux-gpio/20261126104936.GO191152@black.igk.inte=
l.com/
> ? It sounds like the mitigation to the issue you described.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
