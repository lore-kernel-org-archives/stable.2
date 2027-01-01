Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805525;
	b=sLoRCGOlh5yDeGtts9YOoqSw3UcdF2rCQMrTdJ3lDmubOwyZ6/R6ioXpJVzmSZuec4/L
	 Mf+vi7NONAh1Ki6vSkygHVHfOCIyclZSS8CpClHtcug6s9cEFisY0fEK5kJ/JeE3WjpiN
	 l07N1gl3LLv8LnIcvjN6NT+a62Dv4ATefGXED+JUW3TV+zSry6gFJZpgihJ4MdODVufLD
	 5SmabS0Kys9eq6sgeuTmb5CJpi1pu1TQ15GAijf7G70D4AreGKm82XOkn6TMm67qIigoM
	 HV1fRI9uLIEfqxqenz1wVQOp/Nwg7swVIaKa1kqjm6dXE9wl9qlQ1OFgFtOfjNAG67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805525;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=exCCbsq6jTUEyIgubnyAPNdusghX8gskBGbTIs0V6BE=;
	b=YE5OFzNGrIgZv8cEhYvfQ4CmE/aYQUJc++3Pm6Mrw1+VZG68Q+rTbVSVxamzkQLjiSHj
	 HMeU7Yq6ETP8gSKTe9bidhbNnRph6DLeTC6/20Xu/aU0rnX113Ruz048yUY21Xc2U7vtL
	 nveBus3A7wVoyg9nwAt0+Nn9Kp6Kj4nuBOyQxuMpAsrwBKFrmfM8p/K0v9zOxjL9zdjzr
	 z1pr4mGFUPYDJ5LIb5x/SKsS6vmxg1h1a68sIujK+J50w/KjtJpWYhIXYLrS/tHCpkeA2
	 kMWy87uaBRroxkWZZHaGHGkfEEzKSgidK3bJI+ib2OQJb2d88IWvAEv7mLOALKZR+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=EDeeYOIb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aF4HfnDo;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E40606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E40606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm1 header.b=EDeeYOIb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aF4HfnDo
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 9F6FEEC0287
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 07:12:03 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 01 Jan 2027 07:12:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798805519;
	 x=1798891919; bh=exCCbsq6jTUEyIgubnyAPNdusghX8gskBGbTIs0V6BE=; b=
	EDeeYOIbOTqHn0iCeWvpMrppszEGuXHjTG/8REL5KXRT0rLQwYuVFufLfLJZEYkB
	VsQZ6Qm7AWtEKiVZmRrA5LUgt8rMR+SYBFPVpoPOvKf7Psc+uXngTgSKPa/qR27L
	um/zuc/kxvofgnRcMwZ+ahm+gjH8Ho9XTcbruMhb3Biu/Z1SFVJC5WJdDRnT57mY
	6x8S8WAtz+8+tNCH+IG4U42kKeMM2APSMMWKFXMnaPWeJBB7D4qGCcDYxR1QmzqX
	HiaAc5PPA8UBIdJe4gZWRrWu6Rvj1IjjTaysN5ltDuVAC6/f5Jh9t76fqug/hcm3
	aFnqQvU5g1rKKjus0NKr2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798805519; x=
	1798891919; bh=exCCbsq6jTUEyIgubnyAPNdusghX8gskBGbTIs0V6BE=; b=a
	F4HfnDoJipFm08ypiQiX9yAQqRULQzLQHmPF3WiOucE6+9en83ltJYPtS2hmhjlK
	yKqMCK10h0KG0h65slTeKiC1/c35PpqoWSAVVokj8NsMqIdJ0oXeqa8kv67+wEoV
	LkYiF0dfXX5zohQC+sfQinFp5ElhoRB4Avcj0BZIiolw8B327Pd5GNU92gpCUjb1
	Wg3dCuWGA95gwjJT04qsXJ44rxL6vOFjpK6Xi95FDD1GzX+DHWvYzxK9+FCZ9eTd
	1uShi2AV+MXNAEvI8Xiee4BDg6sE80wgwged6+IOs5qZmqF0QkomCByni18dHAdH
	dScCLac7HguGVX9TOx2mg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798805519; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:niEwcbts6kB+xp9xJ/lUZ75c6Rdf8anwi6lwcSFreCYlYXE
	loTh16VaN4ZEDINGlowjlE8J4m8zBep2yIsid9+ys4ggDuBlYO5iqke79LDrImCf
	g7dZ1pGQQXtR95wpadJQA2EzUVlJm3FUiKlaWyiv2Jn+lYyJ+BX/9tBuXGvaIN++
	VFXV2sQt6fEjFPSjWY/I/zITltulK0NnIIDuNxcbu7OMv37BhOQZSobcNgiUYJXe
	QLhFfwPfIk27UGCs+xGUeI72XbLTmJ+E5shmLgWq7txaDrS20My6gdH8nSc0EvBF
	J1wyFkm71xF9NSFxJKTM0AN75YCKd8pTRN+7Z3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Y8fbR3YfDuRpBNgEOrj2GzO0zCWUE/IZrRhNfN4/qyE=:63aR0tQaanZvVZ4WjgXafuoG7g4dDvesWZotPR8gGqA=;
X-ME-Sender: <xms:C5g3a6p7_3Ycb5eoy94UDUJX8Og9Ft9I2vXCGuYaC0fGpaDq5uSOiw>
    <xme:C5g3azc3KXw3Uvuj5i2Xrni7bfDc78iaxoLY3pQdcG9BX79C-xxdvMODP5XCGrQb6
    zFeLtTKsj6olAwOUoJzQatl9BLCM-1IA4KW94fX2_nkVLWkaa8lNQ>
X-ME-Proxy-Cause: dmFkZTFrpvUxAo6IFPxkT/aHkrJxWmZiAd6tfIQO7+t+D+cDwTLa0I/dXRSoosOcYH73tL
    wyeu5xdFn/Yh+YNKQGocuYNRwzQ+sFxyuH4LtiqsSKd3vU9cCBL/+6BTknqfbe7S6G9Fe6
    rqmZFX9Pk4t1wL13yNc0NT/xIEXWBWQajwiplr6brw3Pr6if8+0rB+bZdMms8KuPp2kzL2
    xTY+WeIdS9OgP0+FsoiigJ9Vi0nyyePahhaLTCiLFMqZn7iFKB2BxfJ0VEh4+qx9lGnxuE
    j/1m65NNdldCodAuUgZzq0LeT1TV1WggZ5rObY2J7saBJJHrEH6qshKXiPai7PrV44SgYF
    uenl7yF37khgKjhLaOWjqzMt72sdNaP4Hno7u4GhzlvSsRYCnkb8HWMESEFPbaxVb23A7E
    vkzL3dg0KHpOUTwAYf1Ja6VUvtDprY62roucc6zJQZf6uWUDFEwYT4zhewX/t9sZmcsyCZ
    9koZClcP1UxVAHtx5NBwPsCkE/ty4ct9WCv8+vOr1iXUrWesoKrNRc/nj7W4CAxdX8JMMe
    BsaYUcMLipAL3GQuK6IPDhAsgh2CfdGTOhQ2tzP6x7+pBnVwuJdB58s5CO6OTXekF3EsOR
    N2E9oqggZpu2WnhQSc6wy8i+5iEbl+gTOWN3dK5YO1fZPPh0bWFHjXHdmyNQ
X-ME-Proxy: <xmx:DZg3axYr_P5pXvSgxhf45WR22zesDOwxX6lBJfQAEU8Tmjbg8f4spg>
    <xmx:DZg3a6_8Dx-Z-R8_1n2Bmw5HDd2RFp6sBeqlQXLiTXU2MeGWGB-39Q>
    <xmx:DZg3a3mlRdFIgI0CAJATcIpRSl72HhVkhhxJTRWJ9Bm4IrGyPeXrvQ>
    <xmx:DZg3a_zfajTiuNw5BBVHwbRraON5eebyD27ZAH4r3Wu57EQ3A9viUg>
    <xmx:D5g3a11HlkU65LvCGulLBefGTMjnpKnZUia6wdDsxYLBvdd9xp9C-k1S>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C1ADC32A009C; Fri,  1 Jan 2027 07:11:54 -0500 (EST)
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
Date: Fri, 01 Jan 2027 13:11:05 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Imre Kaloz" <kaloz@kernel.org>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
 "Dominik Brodowski" <linux@dominikbrodowski.net>,
 "Manuel Lauss" <manuel.lauss@gmail.com>, "Linus Walleij" <linusw@kernel.org>,
 stable@vger.kernel.org, "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Message-Id: <c0bfcab4-3b1b-44e2-b14a-a460f365349a@app.fastmail.com>
In-Reply-To: <20261231174531.31814-1-kaloz@kernel.org>
References: <20261231174531.31814-1-kaloz@kernel.org>
Subject: Re: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 31, 2026, at 18:45, Imre Kaloz wrote:
> Commit e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
> made the boards pass their card detect GPIO instead of its interrupt,
> but the driver takes it as a GPIO only on BOARD_TYPE_DEFAULT. Pb1100
> and Pb1500 are BOARD_TYPE_PB1100, so the GPIO number is requested as
> an interrupt and GPIO 0 is read, and Pb1500's GPIO 201 became 1.
> Pb1550 still passes interrupt numbers, so gpio_to_irq() fails and it
> does not probe.
>
> Pass Pb1500 GPIO 201 and Pb1550 GPIO 0 and 1, and take the GPIO branch
> on BOARD_TYPE_PB1100 too.
>
> Fixes: e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

This looks correct as a hotfix, but the way the legacy GPIO number
gets passed in an IORESOURCE_IRQ resource structure does seem truly
awful in 2027 (not your fault).

It would be great if you could follow this up with a patch
to convert it to a device property as Dmitry did in dc26a10ef98f
("MIPS: alchemy: db1000: use nodes attached to GPIO chips in
properties") and 02c76df921ae ("MIPS: Alchemy: switch to use
software nodes for GPIOs"). 

Out of the remaining GPIOLIB_LEGACY users (alchemy, bcm47xx,
bcm63xx, lantiq, rb532, orion5x, pxa, s3c, coldfire, geode,
sh77xx), this one seems fairly easy to convert, but it does
help a lot if you are able to test it along the way.

There are a few direct legacy calls in the board files
that I think you can just do with direct calls into the
low-level alchemy_gpio_*() calls in order to remove the
gpio/legacy.h inclusions:

arch/mips/alchemy/devboards/db1000.c:           gpio_request(19, "sd0_cd");
arch/mips/alchemy/devboards/db1000.c:           gpio_request(20, "sd1_cd");
arch/mips/alchemy/devboards/db1000.c:           gpio_direction_input(19);       /* sd0 cd# */
arch/mips/alchemy/devboards/db1000.c:           gpio_direction_input(20);       /* sd1 cd# */
arch/mips/alchemy/devboards/db1200.c:   gpio_request(215, "otg-vbus");
arch/mips/alchemy/devboards/db1200.c:   gpio_direction_output(215, 1);

      Arnd
