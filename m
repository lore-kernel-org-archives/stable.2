Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131674;
	b=LB0hcuD3y4praGMlvryrNdeEZkdectK+2bOzozgZF64rNTYb09/gLzHpIn3LbupOgU3p
	 MbMvsfgqtAecb6xKjs2HPX9/hUqdhFzMyL+nh2RtYUsEuSbDmlHOKgLK+Em7P61iXuFJ6
	 yUU1gN32oBMhNWxU+p47hufgzqn16CRVwP2jIMaF/92Yr4mAgKct6jUMditmziL8sEYtB
	 Q9vJLcJa46kEmq8Vq5nGTpc0uZu387G8HX9dvWe6kNIGmxrCswcnuVxWXVmeGTANJ9tam
	 L6PO3VjtFUjkRoABGBsTEORjuLCXGBUR6Vj4m6eRuauL3oMx4vqVUhG1RBHffOHusMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131674;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fTEVl9qGrV90ZrNUqSX3FzdnNMgD1Nb1FxDBI9O6rmU=;
	b=IUPjDHDJKxGL9guTh5vTnpo7iMK1LCMhOA9DRaIQceA/XtJULq9l8ZgpVhcu18uoiaYv
	 vlHVpm9V2KL1M+N/FW3KnGB1wpVB1QAyJA/QE454+p+QgXAg7vtj825fj+yLxj/sJtojs
	 OKnn/gWes1MBnPiXaczlAvFe+sNVN85d2zQLjzUWtIsgOoGYHm/beBEUMXuW55H+Csbn1
	 SqqVKVAH/R0a3C1AhM3Apw1Ta6YKnGoxXeHfiNilJileYgsprV6CrSpNDs5uUb1O10cvo
	 WDXLCiT+EUG0pni0joGB2sEhL56a8jAeQnh3RIFn3A0u4FJc2kNmKSr0/vdoyQ9H8Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwtu62qK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82755606A31A;
	Tue,  1 Dec 2026 13:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwtu62qK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DB3311F00897;
	Tue,  1 Dec 2026 13:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131674;
	bh=fTEVl9qGrV90ZrNUqSX3FzdnNMgD1Nb1FxDBI9O6rmU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rwtu62qKkuYS5QxI974YJzqqzZWuj3tsFkesAlx5Cv9DoyzFUfYS5KPSER2UOd+zH
	 PHoPkC4PEar1ZWLLXX8MgpSudhOYAE4EIdh25mva8uLNOVKHNLq9EI+JlEC5YQHrYL
	 nSIR9Y2NA+XlkrCrY1LEl2BZezVwDTcosQ9lGE8L9oyYC6nKiN3xYa4zBRXgBv67iu
	 /ZlFI8SOEc4v/4AI31mLDJd5LWj5wSuIuVxRlA1pjh+SsVkZ9Bq8Vb1/OZ1yFYFzw9
	 BzC93cYHEHpPRnSAksaN/SHc1KGZ+ms6o+K6rYWLr/ADhMF7a4NDi8l3cJqMXb1vDB
	 0i30Dv4OMLQJw==
Date: Tue, 1 Dec 2026 14:27:51 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Pufan Jin <cyan2254650260@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] reset: core: translate GPIO specifier via of_xlate for
 reset GPIO devices
Message-ID: <jqqkkaphpuoxrn2t7xbymoqkgfw5vmp5qi6xfdhhejr2nj4cx7@vl4iym72nwge>
References: <20261128165814.740455-1-cyan2254650260@gmail.com>
 <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>

On Tue, Dec 01, 2026 at 10:57:40AM +0100, Philipp Zabel wrote:
> Cc: Linus, Bartosz
> 
> On So, 2026-11-29 at 00:58 +0800, Pufan Jin wrote:
> > In __reset_add_reset_gpio_device(), when parsing GPIO arguments from
> > firmware nodes, the code assigns:
> >   offset = args->args[0];
> >   flags = args->args[1];
> > 
> > However, this assumes a direct mapping between the devicetree GPIO
> > specifier argument and the driver's internal GPIO chip pin offset. While
> > this holds for controllers using the standard simple 2-cell binding,
> > it fails on GPIO controllers that implement a custom of_xlate() callback
> > (such as Tegra's tegra186-gpio, where GPIOs are addressed as
> > TEGRA186_MAIN_GPIO(port, pin)).
> > 
> > This leads to two issues on such platforms:
> > 1. Wrong pin assignment or lookup failure: Since args->args[0] is not
> >    translated through chip->of_xlate, the GPIO hardware offset passed to
> >    PROPERTY_ENTRY_GPIO() does not match the chip-relative pin offset,
> >    causing the driver to request the wrong GPIO pin or fail with -EINVAL.
> > 2. Unparsed or corrupted flags: Devicetree GPIO flags are not parsed
> >    through chip->of_xlate(), preventing drivers from translating or
> >    validating custom cell flags.
> > 
> > Fix this by looking up the gpio_device from args->fwnode earlier,
> > retrieving its gpio_chip, and invoking chip->of_xlate() when the node is
> > an OF node. The resulting translated hardware offset and flags are then
> > used for subsequent reset-gpio device registration.
> > 
> > Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared reset-gpios")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
> > ---
> >  drivers/reset/core.c | 35 ++++++++++++++++++++++++++++++-----
> >  1 file changed, 30 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/reset/core.c b/drivers/reset/core.c
> > index 1ae7ca1e8..ce524820b 100644
> > --- a/drivers/reset/core.c
> > +++ b/drivers/reset/core.c
> > @@ -1072,6 +1072,36 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
> >  	offset = args->args[0];
> >  	flags = args->args[1];
> >  
> > +	struct gpio_device *gdev __free(gpio_device_put) =
> > +			gpio_device_find_by_fwnode(args->fwnode);
> > +	if (!gdev)
> > +		return -EPROBE_DEFER;
> > +
> > +#if IS_ENABLED(CONFIG_OF_GPIO)
> > +	if (is_of_node(args->fwnode)) {
> > +		struct gpio_chip *chip = gpio_device_get_chip(gdev);
> > +
> > +		if (chip && chip->of_xlate) {
> 
> Please, not more poking into gpiolib-of internals.
> 
> This should be a function in gpiolib and also address the TODO above
> (#gpio-cells > 2) and the FIXME below (GPIO flag matching).
>

TBH I don't see much "poking" into GPIOLIB internals in existing code in
reset/core.c. This however is awful, I agree. gpio_device_get_chip() is
also deprecated and must not be used in new code.

I'm open to having a dedicated interface in GPIOLIB for such cases.

Bartosz
