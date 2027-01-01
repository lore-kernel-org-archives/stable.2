Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842328;
	b=Z+hPZ67TN1DpS6yRQfZxrQQPNBCUN0ExhKnpdCuHh7BdnZIp253QTUieZZHLR5vo1GzC
	 S7eMpv1RlqKUddMoW4kyXWVTwk4WQ/LyUNmkMeA64hXqJ/hhVQq4nNJPfPYYTyZjxCH2J
	 wtGEnwshsWFbjWmOHm1mkbf/ZKW9NwHExrerKtn1cFDgeybLvOTcIk5m8s+q+AyXJ17WH
	 0/1T6MxCwBvCDxBHQNKEokWopBIq9ARZJOEIyktKA+m6lALZAL/psYOQLVSI5pYoPEAc9
	 AjqZyedq4P+h6YmKp+FFsqF4/pCPj9Mt8Ka1ggAaYlxNIrQ+MSjeW0XkAFad8lp1gEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842328;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Lqmrnqye8wySfpo2D4U8msf7VEdeZZfnmh2k9xJW34M=;
	b=YHtusM4peb3MfiMa4y8LS/z81bn3aR2voNPH1dOm6gG1y7KATFO++NeMU0A3pBuNnPBM
	 GlFHPwk7aykAezTn/Eu7KjFT7IZpW5LvmjauxjCdvu4JglaRJ+Hix+CYSjbKF4Q9KrK/P
	 cIglq5TjSZmx0ZUuuMpLiAYNG/3u2/mL/e+Wlya53cgni0FrkB0D5fnAi7+AtjP1J56Xi
	 0hytWqaS1FKK0i/83Lq/RQXw7TEXqCNLMsstsknRT94ESRfGKdy7YbrGw03yJ2jzQmQ8l
	 HGlSvmKimePPKR/oSQ3eeIT5O5eAaEZuaKL3rcsl+0Vpw3JqRO+M/uBbgQImPDsKgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=n1Z+TKUJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="c5xZ//ge";
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6584A606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6584A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=n1Z+TKUJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c5xZ//ge
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B08667A00F2
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:25:21 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 01 Jan 2027 17:25:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798842316;
	 x=1798928716; bh=Lqmrnqye8wySfpo2D4U8msf7VEdeZZfnmh2k9xJW34M=; b=
	n1Z+TKUJcD7VnBqbOBBYmgnT3/d7HZE6nqsQc5EOQ1LchshpxfUo3lvIs280gfNP
	Z8bxoLheijmvGbN22GQ6XEv4PIQ6ODmOfiM/w/pXPq1eUORUxWjgfufL7hIZfi5F
	EzIOQvPotwaQsUwBYE1pUn8+ddFDmn5ghSt03r9TlzUE+hHS/INPSRo9LOq2DsQU
	o4m5OjeIZUJsMuqd9dT02YW7J8Vvv6Qh3zlTXM67qDGG2diHMLYSWN1tbeSuRAi4
	287O17rxRknhW7bpXe8V3g9DZbOLwyTu71xutN9I0xSdald95XlolWg9FTgRQxZt
	ob6VQIXPmTgEMPozPfZScw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798842316; x=
	1798928716; bh=Lqmrnqye8wySfpo2D4U8msf7VEdeZZfnmh2k9xJW34M=; b=c
	5xZ//geVz7edutJAo+fnqmoFt798s0ymMPtFhMo0c41y92nQHfdM10BbL5IXPRCS
	J9bxFh1L2ge807uLdKpIBF/DiZ304+KO9h4JKpKZXT6WtP1I4eUNzlXLCETtkhKE
	o4lRpO+EMtiXSJlNgK43xwWKA1j300oR5qUccYXuW5JrnMW4hnNtMVnC8d/3KWO8
	vca7SX1t70tvkkskiDbNvosNhN+/+UXYpnrR/F6nsjf+d6y3Tlx48VblWN87Olhh
	FpT5J7XM5/CJjEZsaBVlRZqBnpvfW9tibA+Z3IA7WAngo7r85nEF8v6mKxLNLTK7
	ndZYAiJsJkB+E3koDUNiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798842316; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:szdt8suaHFyNEss+01hBg87u1OT+F5v1TVoU/d/cNg3RgjR
	R8IW+CoaTcyXAhe0G9yNSKp+M4074hY/Jcq0eO6ztKh9XSNoy7a97z0i5FFurjd/
	1CBokKLA+vXxb6VRf7jrNvTkuSlyDl3Wiolh8YyWiKt3EiLeJCv5Gqk0WyKqodgz
	qQyoBAi9E/WmYz96jjeUCB3Vk8hsDZi7Fd+w/KQsY/x6/4MgJ1SBp88W4mkkz2H1
	EfM3MoVVD41YZyOz9+VeBDrVjVzLRy627Lci1o1Wj0H+aXi7zYZeE3utNyA/wZpG
	15I2rvutebxj709ykxcJUiZxxF90DVSeZ8rzKHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UApTIWaGCbv92f4Cs3uokSMdgHaWpIf98W8qZFyRFGs=:AbFzoxUsayqfOxcoIolr8MiIY1hdNIb65rS0WV5U6LM=;
X-ME-Sender: <xms:yCc4a-vok3DDOq4Mk75ce1f7AtYghR_KWYxh75FlGOePC-XV2AHasg>
    <xme:yCc4a-QhcDA0ZJmmhysHNmFnjwNgy0Q2vDkIOxphFMdXCv88xNzvd6FfsVxnH7aQ-
    9sGNQaNuDdj3xVoJWywuLo8DAMbTFgDiFcf-dH-JLJbEmHYQlV0Het4>
X-ME-Proxy-Cause: dmFkZTFDAnvpongJCBBMiH40+d+K3MOo4VAx2S0MG0fsYTweBL0JESI1JA6zH2I71WXMo6
    0TcU5fSXAzOE4xkVOKartJqQkMs8cTSe73VGTcJHM++1vJoomNniYb2YUA1IoNhHz6Bq7s
    pX4z1g1eFtKLHQblAWe4b6lc2jLGftxv6JJ616ZQwwHSchCbWZ6y/AGGcPXqVQFzcs4MXm
    x+qWSdmzWEINQAJ/FYo3Pb/vTgC4ODzV9JFXozdpvy0F+FVRGDaZFK6IkUEavGTjD4Gndk
    qhyOieEr2YeVtPCNUf1TKufUpSXyEYwX84OKPOG5joBzPQLk93eCKHUSZKo32uqZzgrZD1
    9vkTGlNgMh4lrwegHy99XE5Bw90Q1fr3jvOYJ9JyWourqM3IOWaW8Wywaznzl9BXntKObL
    JaXgZd6xHwPq0WPl4/JTZkJOtRASdN0LcCJD80yQS4k6Aa31V5ZzsMJO+EkvaEvC28UoOT
    2ThXOjuGBmgoLu99TN5K+NcEnEN5ix8uZRm532hjVDr7MOLbx+E+gbM4/h/MS7dMVZnhtb
    1/v34ebh/Yc2ihS7LCnxLvdEuT4fHtn86+ihWeKLSnjUsQ9Do6zr5vWECSVBbOAURcYo83
    mCwo6Xdj8sf0mNdG49vLwQbSB3ABxPXHUzPjKpFqVtLek/IUQ72yEecvu7NQ
X-ME-Proxy: <xmx:ySc4azdeMTeeaToSVRF2Ml-0U1ixrAqrs8ifJBv2VIR-DqFJHgzEjQ>
    <xmx:ySc4a7xnEppxkt5y-FyKen-aSXxAry8kBedxoXe78EI_QpOAsNzvWg>
    <xmx:ySc4awLodlNUfm40VcudUGgM0LX0wTmJ3ubgiKQ-oTJboP-W3343Wg>
    <xmx:ySc4a1FKdwl-nD_ltXEpFgiDNCVqpHGeY5_-L11Zn__t2mLYBWeR0A>
    <xmx:zCc4ayrPfFzabLFtWxIghXOiih_715KeHjXWEq29dr2nmtF_LHO458w4>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 40ADA32A009C; Fri,  1 Jan 2027 17:25:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ak8MUaC79fHw
Date: Fri, 01 Jan 2027 23:24:36 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Imre Kaloz" <kaloz@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
 "Dominik Brodowski" <linux@dominikbrodowski.net>,
 "Manuel Lauss" <manuel.lauss@gmail.com>, "Linus Walleij" <linusw@kernel.org>,
 stable@vger.kernel.org, "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Message-Id: <da26185f-8921-4003-ad4d-d2d9514f504e@app.fastmail.com>
In-Reply-To: <5a349970-735f-43f9-a960-6d3ea3824265@app.fastmail.com>
References: <20261231174531.31814-1-kaloz@kernel.org>
 <c0bfcab4-3b1b-44e2-b14a-a460f365349a@app.fastmail.com>
 <5a349970-735f-43f9-a960-6d3ea3824265@app.fastmail.com>
Subject: Re: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Jan 1, 2027, at 13:43, Imre Kaloz wrote:
> On Fri, Jan 1, 2027, at 17:11, Arnd Bergmann wrote:
>> It would be great if you could follow this up with a patch
>> to convert it to a device property as Dmitry did in dc26a10ef98f
>> ("MIPS: alchemy: db1000: use nodes attached to GPIO chips in
>> properties") and 02c76df921ae ("MIPS: Alchemy: switch to use
>> software nodes for GPIOs"). 
>
> That was the plan all along, and the series is already written. I found
> this bug while working on the conversion, and wanted it fixed on its own
> first, so that stable gets it too.
>
> The conversion moves db1xxx_ss and xxs1500_ss to GPIO properties that
> point to Dmitry's alchemy-gpio1 and alchemy-gpio2 nodes, so the GPIO
> number in the IRQ resource is gone.

Ok, thanks for the clarification, sounds great!

> I'm holding it back for two reasons: I'm waiting for v7.5-rc1, and I'd
> like to run it on as many of the platforms as possible first, as it is
> only build-tested so far. A DBAu1500 is already on its way to me.
> Manuel, if you still have one of the other boards, a test would be very
> welcome.
>
> The series also covers bcm63xx and rb532. After it, bcm47xx is the only
> MIPS platform that still selects GPIOLIB_LEGACY, and that one is next on
> my list: Dmitry already converted the buttons, so only the LEDs and the
> USB power workaround are left there.

I'm suprised there are still any bcm63xx users around, my impression
was that the ones that are in use were already supported by the bmips
target, and bcm63xx still also uses the legacy clk interfaces.

FWIW, I have made some progress on eliminating most of the Arm
users of the legacy gpio calls (among other issues with the board
files), so it's down to four files there, and none of these are
particularly scary any more.

Out of the drivers using gpio/legacy.h, we can also now remove
drivers/pcmcia/sa1100_h3600.c, drivers/pcmcia/soc_common.c
and drivers/mfd/aat2870-core.c outright, and it appears we
no longer need the legacy code for drivers/mfd/arizona-irq.c
and maybe drivers/leds/leds-gpio.c.

     Arnd
