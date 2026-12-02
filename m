Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228927;
	b=HXj5HID2OivknIiX5wrNuk0rQzuUx7fLZx3vSzFPUWXeG0nqO+uC1SE5G5loVvaufzTW
	 EoBzXMA52iUY6UTeWdGXyWshc7cM2d++fOdODB/xDvk6N5Ts3mHMDNjmoE78km4IW/9BA
	 D6TGNgvORb4TwYfmJDFhm9Y4l6desxziPCCZgOqH/PtLctwIzz5l3yxyagbWOdes5XXOD
	 ZPVV2a1FvgoabncJOGIJOk1F9MLERy9HiQo/6kGZu3KUlQ387qZvKxVMvWVYP08xuPDvi
	 jc67/jN1V6dYOo0a2E34NxER6xsZyKt/jmCGoYH9mpT06UoDgVoklqAP95s5iVCgJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CGewMJ7B46ZnzMwMC9JH/q8K08/vwYRV2gSq0HloQ1E=;
	b=tYBsgd2iFIirqShs3V3aoAi7OCY+izp3TwCI4uyyszoMtAH0laHQNZy4S7Xllb52flQx
	 28IGudX9S7h/hHGczPs8pUOoGfZDxDTPQGdDcc4iUeaGzVaJLlQtM7f2EnRQ8D706Kd04
	 0hgaUNb8tfwKvwsB75byslN+gDVOhi6AXZQEVxocj0AYwgdf+tMnLT9CcJzdD9yuKUurP
	 Muu9t3mam3e+ZBiBWv7ib174KEBr2iCIOOyohcqr6Xsbzyd0Wh4Ai98lR37Q0u6pCvzMJ
	 7IpTqTvc8FKN9wEvpBjPh/sUq4RhvuZ0YlQfZ/LVKdMndu3T4S+8f0hfRfoqUAKsXmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmCYXCZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3A76F606A684;
	Wed,  2 Dec 2026 16:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmCYXCZL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B91151F00896;
	Wed,  2 Dec 2026 16:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228926;
	bh=CGewMJ7B46ZnzMwMC9JH/q8K08/vwYRV2gSq0HloQ1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kmCYXCZLtdRZ+Pg8xahpN4jbIad416/nBze4xxbT7htWEdK+2DIkw7vPUrzrTPEa7
	 oAPmf71DDqxMsrIiGxKtTsmhZ6V69dzPYebys2/4g5DTT00ukkl1C/7BEA+JzWLAxg
	 NCKeEsT2r5yN5qlHIOHO1VizG7o+4DeBXYaPLrkv3kvV/L2sQDU1CXmSO32ns84HJM
	 J8K/JYlDtJa7D+5nDtp6CUQZBgaVCwlLF+2GKBMArukU4QeChGHlzxAv/7F37afsTb
	 +4E6Hdj+FCS70cJjFxfLFyoTssybDjbzxQB7onLyoA6qtLhv1OzbEQ11egquHhz4wK
	 gf8xhAgDSoZDA==
Date: Wed, 2 Dec 2026 17:28:42 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] reset: core: translate GPIO specifier via of_xlate for
 reset GPIO devices
Message-ID: <alerrvj5dpuv36yav4snqrupyuitiziaemuewp63cg64yoou3g@zf2j3pyhyh2l>
References: <20261128165814.740455-1-cyan2254650260@gmail.com>
 <63bac83829bb0662340d044a19e4d79cb457a9f6.camel@pengutronix.de>
 <jqqkkaphpuoxrn2t7xbymoqkgfw5vmp5qi6xfdhhejr2nj4cx7@vl4iym72nwge>
 <c810e3df80c4b56f3b17575d291953000590a2a4.camel@pengutronix.de>
 <d6adb69e-85b5-4568-ba7a-75e53945683d@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d6adb69e-85b5-4568-ba7a-75e53945683d@gmail.com>

On Wed, Dec 02, 2026 at 04:08:37PM +0800, Pufan Jin wrote:
> 
> Hi Philipp, Bartosz,
> 
> Thanks for the review and feedback.
> 
> Agreed -- calling the deprecated gpio_device_get_chip() and invoking
> chip->of_xlate() directly in drivers/reset/core.c is not the
> right approach.
> 

Sigh... why do I feel like this is an LLM-generated response...

> Before I prepare a v2 series, I would like to check what GPIOLIB
> interface design you would prefer for this use case.
> 
> Looking at what __reset_add_reset_gpio_device() needs from a parsed
> struct fwnode_reference_args *args:
> 1. The target struct gpio_device * (to set the reset-gpio auxiliary
>    device's parent via gpio_device_to_device() and obtain parent->fwnode
>    for PROPERTY_ENTRY_GPIO()).
> 2. The chip-relative hardware GPIO offset (unsigned int *offset).
> 3. The translated Linux lookup flags (unsigned long *lflags, using
>    enum gpio_lookup_flags for PROPERTY_ENTRY_GPIO()).
> 
> Would an interface along these lines in gpiolib make sense?
> 
>   struct gpio_device *
>   gpio_device_find_by_fwnode_args(const struct fwnode_reference_args *args,
>                                   unsigned int *offset,
>                                   unsigned long *lflags);
> 
> Inside gpiolib (with kernel-doc in drivers/gpio/gpiolib.c and prototype
> in include/linux/gpio/driver.h):
> - For OF nodes (is_of_node(args->fwnode)):
>   Convert args to struct of_phandle_args, look up the matching
>   gpio_device via of_find_gpio_device_by_xlate() (which handles
>   custom of_xlate() and arbitrary #gpio-cells cleanly), invoke
>   gc->of_xlate() safely under guard(srcu)(&gdev->srcu) and
>   srcu_dereference(gdev->chip, &gdev->srcu), and convert the resulting
>   of_gpio_flags to Linux lookup flags via of_convert_gpio_flags().
>   This eliminates both the #gpio-cells == 2 restriction (TODO) and the
>   manual flag matching (FIXME) in drivers/reset/core.c.
> - For software nodes (is_software_node(args->fwnode)):
>   Look up via gpio_device_find_by_fwnode(args->fwnode) and extract
>   args->args[0] / args->args[1] (with nargs == 2 validation).
> - Return ERR_PTR(-EPROBE_DEFER) if no matching gpio_device is
>   registered yet, or the corresponding negative errno on invalid args.
> 
> Two related details I noticed while checking the surrounding code:
> 1. In drivers/reset/reset-gpio.c, reset_gpio_probe() hardcodes
>    priv->rc.fwnode_reset_n_cells = 2, which would trigger
>    WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
>    __fwnode_reset_control_get() once #gpio-cells != 2 is supported.
>    Since drivers/reset/core.c already passes &rgpio_dev->ref_args via
>    adev->dev.platform_data, reset_gpio_probe() can read nargs from
>    platform_data.
> 2. In drivers/gpio/gpiolib-shared.c, gpio_shared_dev_is_reset_gpio()
>    compares ref_args.args[0] from the DT consumer (pre-xlate)
>    against aux_args.args[0] from the reset-gpio swnode (post-xlate if
>    translated here), and assumes 2 args. If a shared reset-gpios uses a
>    custom of_xlate() like tegra186-gpio, that comparison would mismatch
>    (though that can be tracked/handled separately if appropriate).
> 
> Bartosz, Philipp: does this API shape (name, signature, and header
> placement) look reasonable to you, or would you prefer a different
> naming or design?

If you're using an LLM, you may as well have it generate the code an
post it, it will make the discussion easier if we're working with an
actual implementation.

Bart
