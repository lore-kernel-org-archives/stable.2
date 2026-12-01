Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132963;
	b=Z2NByF+04lxzixtgMY9ME55pHg6p3KY0wnCXGQOn3txSphxov1rgU67Lkw7zNNMXHfl3
	 OMZW3Ea630WEyPM6A2DXN30V6C9PTMvUdn322AKnnsue/5OWbu+xp4Zco6jWfJppUv+bi
	 3MH0cBNi4ZGoYMD17i0YneHjRFT/hung2CLOLpWcyVgpo5R7d92gLH+9my4L+3nUEt+Ty
	 iuqsY2CSnqRJYauBGbYS45zer+le4bR0xWcfiGuhSdzpRiGTL2EvGg2nCNWavUJGHTOde
	 fhJfyEkNLTGWp7/oir6Er06tg7aw7FC63Iw298BvJmHewFn7SY0236C7BwTGSp/9pHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132963;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=KCOgacBPTSMvLP+x0c5pveE4JxZl1et+a/vRExBdzYE=;
	b=glu2gaKg1SOfTrPiVB/Z80D5VF/peSV/iD1Kp3sGrXZQi3ibm65+IO84FT6yrW7aYou3
	 xSPvfm6AMxLA0Moie7Z2k3C+vzg0OqbpreVPiFf5gOQvFxgyrgq9t7V8qAEB4p69mue/C
	 HWtr6N//QluFAeBTtbBc15O4q3fdMQ6NIQFlZYoV0LM/9RD3T1NLAfeVTOFGgGVKkhX3b
	 i79k1Cpq++n4IstrmYvAMMAoAG2nsrbf5R3GORsEW4KL3QYx5/yqEfpThZ6xUg1Wof9aR
	 5fllZylrH2IXdEkgpkRvJIhAoKBc3F7otxQXp8jden3/jmDeecb/UeS4AbC0WvrN9Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SWrBrNXR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B09606A325;
	Tue,  1 Dec 2026 13:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B09606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SWrBrNXR
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BE9C0201B44;
	Tue, 01 Dec 2026 14:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796132955;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCOgacBPTSMvLP+x0c5pveE4JxZl1et+a/vRExBdzYE=;
	b=SWrBrNXR1wFAzhDeYz50kXu/zC/9GZhKRTS7j5uS1jy4t3ZmmJZkznF8eYFVzo8Z5rhTNr
	FPJwwP7Dqzj+kcO3TxzoGvPPEPRJIB7yqROGlEFfww72kdD88ZSutLsaVEcsbs78DODeaY
	kGh1Bn3he6+3+fCtrNbbzTybcTU1e3VAHw7CiBRKRhOwQkUAtHJohX7IbRIi0xjD59q8Si
	VuKkkfxSpsVGdY0TcRClxcs0pjU0nYtJNLnJYItGbxGw+j+7yeNa7GdHmsgMM8GutBO9/D
	BrERYTxXIVL0pyMQRwAVGy7/0BQ6dsdbLEp3TSQaR+NPSybfaobQ8lVqEMycxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796132955;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KCOgacBPTSMvLP+x0c5pveE4JxZl1et+a/vRExBdzYE=;
	b=IRZLQ0EiGSGkK+jrfxHKf9EOTOm6LB2heRP15SAU1iVTdl5tbK4cgfTrZDeqWR2Lge7Plb
	tn3KdtDaawNgNJlEMjG0oPasWp9yBRO6XOr5xJpSSoxVhLcsJSvi6VAOcnXkgmOQVMPiUx
	Qkfrw3tXkT9IjtDegohQBrgkSddPuP8BneZVjWlxtGtMAU1JGo5tuIR+PqyPihWW8wk9M4
	LohzBqiX8cqtDrw4skDPKwohCQzWEl7q3tRp0Xxs68FPPJ2XrEiF+6OYP/23BqjC4SfArD
	tHyW2dd5QfxuSNkGeo900R8PNUpSDzZQM7PiVnZjvR+eQ7HihP4gStmu5kBURg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796132955; a=rsa-sha256;
	cv=none;
	b=SnLnYjr/w2TJ0se0bC0xfF2ju1lSpnRC1vCHerQW1NqNWuyz/o4AkeW96lq2i5bJQ1REkV
	eeUZcjP1xuWkvO0r4yxf3PbtaizJAdOUwnyc+oAfXP4fDTPqhPmoZ+bzPS/HyK1V7b6lgT
	ciX+RRuHEl4mUOkXnBxnSXW07s5pkefJmoecuP8AxiYvN1CuvEBPkhl/EQe+WaUoFrTMyf
	t+n4WylEndmgOqqbmfFaQW6UB1rJJYiiOSr2NdCqHpqOhd0Wy354q+lmnjjskPUrnrXCrm
	bCmLuSBxhCG9J9XEXxzyJe+afQXaCDqMV1pwjxd0SOeUd6S3SZ8SXPP7X1LTqg==
Message-ID: <c810e3df80c4b56f3b17575d291953000590a2a4.camel@pengutronix.de>
Subject: Re: [PATCH] reset: core: translate GPIO specifier via of_xlate for
 reset GPIO devices
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Pufan Jin <cyan2254650260@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Linus Walleij <linusw@kernel.org>
Date: Tue, 01 Dec 2026 14:49:15 +0100
In-Reply-To: <jqqkkaphpuoxrn2t7xbymoqkgfw5vmp5qi6xfdhhejr2nj4cx7@vl4iym72nwge>
References: <20261128165814.740455-1-cyan2254650260@gmail.com>
	 <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>
	 <jqqkkaphpuoxrn2t7xbymoqkgfw5vmp5qi6xfdhhejr2nj4cx7@vl4iym72nwge>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Di, 2026-12-01 at 14:27 +0100, Bartosz Golaszewski wrote:
> On Tue, Dec 01, 2026 at 10:57:40AM +0100, Philipp Zabel wrote:
> > Cc: Linus, Bartosz
> >=20
> > On So, 2026-11-29 at 00:58 +0800, Pufan Jin wrote:
> > > In __reset_add_reset_gpio_device(), when parsing GPIO arguments from
> > > firmware nodes, the code assigns:
> > >   offset =3D args->args[0];
> > >   flags =3D args->args[1];
> > >=20
> > > However, this assumes a direct mapping between the devicetree GPIO
> > > specifier argument and the driver's internal GPIO chip pin offset. Wh=
ile
> > > this holds for controllers using the standard simple 2-cell binding,
> > > it fails on GPIO controllers that implement a custom of_xlate() callb=
ack
> > > (such as Tegra's tegra186-gpio, where GPIOs are addressed as
> > > TEGRA186_MAIN_GPIO(port, pin)).
> > >=20
> > > This leads to two issues on such platforms:
> > > 1. Wrong pin assignment or lookup failure: Since args->args[0] is not
> > >    translated through chip->of_xlate, the GPIO hardware offset passed=
 to
> > >    PROPERTY_ENTRY_GPIO() does not match the chip-relative pin offset,
> > >    causing the driver to request the wrong GPIO pin or fail with -EIN=
VAL.
> > > 2. Unparsed or corrupted flags: Devicetree GPIO flags are not parsed
> > >    through chip->of_xlate(), preventing drivers from translating or
> > >    validating custom cell flags.
> > >=20
> > > Fix this by looking up the gpio_device from args->fwnode earlier,
> > > retrieving its gpio_chip, and invoking chip->of_xlate() when the node=
 is
> > > an OF node. The resulting translated hardware offset and flags are th=
en
> > > used for subsequent reset-gpio device registration.
> > >=20
> > > Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for sh=
ared reset-gpios")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
> > > ---
> > >  drivers/reset/core.c | 35 ++++++++++++++++++++++++++++++-----
> > >  1 file changed, 30 insertions(+), 5 deletions(-)
> > >=20
> > > diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> > > index 1ae7ca1e8..ce524820b 100644
> > > --- a/drivers/reset/core.c
> > > +++ b/drivers/reset/core.c
> > > @@ -1072,6 +1072,36 @@ static int __reset_add_reset_gpio_device(struc=
t fwnode_handle *fwnode,
> > >  	offset =3D args->args[0];
> > >  	flags =3D args->args[1];
> > > =20
> > > +	struct gpio_device *gdev __free(gpio_device_put) =3D
> > > +			gpio_device_find_by_fwnode(args->fwnode);
> > > +	if (!gdev)
> > > +		return -EPROBE_DEFER;
> > > +
> > > +#if IS_ENABLED(CONFIG_OF_GPIO)
> > > +	if (is_of_node(args->fwnode)) {
> > > +		struct gpio_chip *chip =3D gpio_device_get_chip(gdev);
> > > +
> > > +		if (chip && chip->of_xlate) {
> >=20
> > Please, not more poking into gpiolib-of internals.
> >=20
> > This should be a function in gpiolib and also address the TODO above
> > (#gpio-cells > 2) and the FIXME below (GPIO flag matching).
> >=20
>=20
> TBH I don't see much "poking" into GPIOLIB internals in existing code in
> reset/core.c.

Sorry, the "more" part was hyberbole.

What we are currently doing in reset/core.c is not so much "poking" as
partially reimplementing GPIO phandle parsing.

regards
Philipp
