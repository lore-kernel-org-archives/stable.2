Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431832;
	b=YBMlP8uwy2m5ppZwUQESKoMMRbbTMTvnCcnVjXdt2qfZhT8jIeMpTsrU/fdYBUn7wdY0
	 ypzeZhRdDrHeo/BsAt7aKIVyFXrrTMsT0IHS4grc14jYvCJfQ8dBzR6MPZfAG5SfYkROJ
	 4uNBjmEbIA3O6RYappPOwZLJbs5Suf38CLly2LSInmc1zd6VPNOy6k/o6ybcv2iFxty7X
	 R8RAKXekGd4g0X2gSTtSh1OTVXxQUsr1Fi1OBcVf0j3r3w+YS2fKSCvemrrSoxWwkv7CJ
	 KP1dAyuQptqbngFfU7TrlAKdZyUVUNb9UM20B2VU5ZtmGZiMrCs7H0IXTW28PYZpH9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u6I4AIjjn4nocUVQ6CTGh6FKUI1dhT/wjtO/fVLmhFI=;
	b=15QXufWTNTeOrfr6K3U2V4NzuuOuxEfL9U+34gCTp4jn8UfmpcmGHT8gVsjO5C6TmLqf
	 hGs9DtEOWDysX50oGZFKiMrAa5+W3x99/E0WINTq4JdAl1V8md4UMaab3103E00yP8Mmd
	 h2tQQYwLNid3Y0szeJNL22YFGhyBp6jXkZYXtLCSw9WNyGKCRUqyABO0yV64ih7Y9nI0l
	 w/deVN0JLTxqoCBKivWzxRxLxlWnI3YwmB4/QUnsPCMYXynddfrVzcUAZ/LINIkR6tYV0
	 9+p/mmwBDF4xVnaQCNFLkCWR6GyyNQmU2j3DFEEVxOaQM1rKwEVyuEQBt4c19GU8+Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikdwkgws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 155A4606A321;
	Wed, 16 Dec 2026 14:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikdwkgws
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 868D91F0156A;
	Wed, 16 Dec 2026 14:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431831;
	bh=u6I4AIjjn4nocUVQ6CTGh6FKUI1dhT/wjtO/fVLmhFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ikdwkgwsdIsUuZTW8ydz3b98ildmTv99RVnNcgA2vaf+PuYgJX3iggZgE8oyshqMr
	 jncZgITVFH3F3xK17bgZSV3ZfYiQ7cKkz/c/3ABJDBaOGk6VRK2lUIG6t93MIdieaA
	 j0Ppt55Jln/tMeUsyC/CQAZzjQTnsz0KShQwiDdoRquIqRPJmGqVE7XeSzPs4v2Brz
	 6PVUlm4imilUPiQRPoiUye199U61fslyffxREhzILWwK2562rMhNf7LXFHIKs7tAVZ
	 msAInKifGUDbPyS2fiSF1N1BS2MxmS5gVP6pIdAY8g+jUGgmUdtAT7RZNtk2qdXEJl
	 a5UQf+VyA7PMg==
Date: Wed, 16 Dec 2026 15:37:07 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Linus Walleij <linusw@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if building
 the onboard USB hub
Message-ID: <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
References: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
 <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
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
In-Reply-To: <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>

On Fri, Dec 11, 2026 at 02:34:28PM +0100, Arnd Bergmann wrote:
> On Fri, Dec 11, 2026, at 14:17, Bartosz Golaszewski wrote:
> > ---
> > FWIW this could work as the alternative to reverting "arm64: enable
> > HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
> > sailed...
> 
> Right, I'm about to send the pull request for that, but I agree
> we should fix it properly for the merge window and go back to
> having it enabled unconditionally.
> 
> > --- a/drivers/gpio/Kconfig
> > +++ b/drivers/gpio/Kconfig
> > @@ -2224,6 +2224,7 @@ config GPIO_SIM
> > 
> >  config GPIO_SHARED_PROXY
> >  	tristate "Proxy driver for non-exclusive GPIOs"
> > +	default y if USB_ONBOARD_DEV
> >  	default m
> 
> I see that this only changes the default, but still leaves =m
> as a valid option regardless of GPIO_SHARED_PROXY.
> 
> What I have not been able to figure out yet is what exactly
> happens with USB_ONBOARD_DEV=m GPIO_SHARED_PROXY=m, does
> that end up working through deferred probe?
> 
> If it does, then I think this version would be more reliable:
> 
> diff --git a/drivers/usb/misc/Kconfig b/drivers/usb/misc/Kconfig
> index 91b62acb537b..ec817a1f7beb 100644
> --- a/drivers/usb/misc/Kconfig
> +++ b/drivers/usb/misc/Kconfig
> @@ -335,6 +335,7 @@ config BRCM_USB_PINMAP
>  config USB_ONBOARD_DEV
>  	tristate "Onboard USB device support"
>  	depends on OF
> +	select GPIO_SHARED_PROXY if GPIO_SHARED

I think you meant "if HAVE_SHARED_GPIOS"? In any case: I prefer the
version below.

>  	help
>  	  Say Y here if you want to support discrete onboard USB devices
>  	  that don't require an additional control bus for initialization,
> 
> Or for the same effect but avoiding the select: 
> 
> diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
> index 55e4280029d8..894349fd3286 100644
> --- a/drivers/gpio/Kconfig
> +++ b/drivers/gpio/Kconfig
> @@ -2172,7 +2172,8 @@ config GPIO_SIM
>  	  driver.
>  
>  config GPIO_SHARED_PROXY
> -	tristate "Proxy driver for non-exclusive GPIOs"
> +	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
> +	default y if USB_ONBOARD_DEV=y
>  	default m
>  	depends on GPIO_SHARED || COMPILE_TEST
>  	select AUXILIARY_BUS
> 
>      Arnd

Yes, this looks better. Do you want to send a patch since this is your
idea?

Bart
