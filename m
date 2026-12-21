Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858562;
	b=f+bl2T7OjLXfKrCHCTCo2EmsjjHhRTidnnDm7vCL2PMIGZqAlrPXfqA9xGh3y+zPONfP
	 fNupa4BhhX/TW1C/ErRYMPUlomEjpOqzN36r54qzMcL1gT2ob0lL1B1oC/hiweY81plr9
	 VEiCdzWU70B9Nba8ESO2e/bsBeoYS6f5U2Ub3ri05FWfNIXQ6g3qnb0OeK74Wv8cYGJrx
	 n2Web+eXWlbhuJ46reFg3Rc6ElcosIxPTWTQXY1io5x+Q1PsElEuk48wgFpukxA584VSz
	 abqEcnt6YM0YCu99tyVVqyxKIx7cHQpPNrAMu2irRtglr3cEDugi4fMunF5L+np7iPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858562;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i8mCTERSvgZBsvCH/DcCOaTx2PWfgj4B4mljDkJMYqs=;
	b=Xf9mzCgcWjnxKxavs4pcNw3FVxPJ6HChVhtQTm8c1tvDBwBfJFHWF0SAkf45Mj1xZ0MM
	 LsQH0c0RP9jLatQhaGL77Z2gAeYNO2E2PBrtYIsek8m+02WpBG1dtea0TPObuZy1afsaW
	 JCw8kn8LWAXzd5imUi8S3bqBSKLp1L3Da9T4JjPZ2ECAh5xPmvH4DX1ASIKABGlnt0vsq
	 gRs5PcKEzzaw+G8kI/3CetGDBheykWBluv0/7m/pIncPp6gWq9JRx96trsjuwOcQQsLiU
	 18jTQHA5A//gsYbq4LDzZPyKdl6lq2YlMZXhlp4wLqHWSqJkrSR7OeYABlTZwar/WsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=oH6BZg+x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OMFLUcwB;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F52A606A33B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F52A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=oH6BZg+x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OMFLUcwB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 8B3FE1D0011E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:09:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 08:09:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797858560; x=1797944960; bh=i8mCTERSvg
	ZBsvCH/DcCOaTx2PWfgj4B4mljDkJMYqs=; b=oH6BZg+xjiHQnlc2G3CFUpNFPE
	3tRV6aYEVcXTprt95VA8TisKB0zeqIZT7LKmc9/PYsKks16DF9osaISBXG0oXmdE
	h2/COBGhOuHy7MZ6fa3T/nkdJsG5swGXzlCsX8ZiccsLb3tIVzun0HuqvJ/3SFic
	mFJN/nnAnON/hCQ5SJn0iHTD1EYybw6dwDP2P451GUMRtXDqngDXAFNmDvfoHETt
	k9OyKh14LyqqpBcdj3Ud0NAoyhza5nZHdp+3QCZSj9zPk5gpchRYKN1bOZNg4oAu
	U1IeHfg2PnUhWWxp5kaa0dkT3XdNw4XMUWxs1KigGpKCvPLjGg+jeq342zxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797858560; x=1797944960; bh=i8mCTERSvgZBsvCH/DcCOaTx2PWfgj4B4ml
	jDkJMYqs=; b=OMFLUcwBdUADnynnw57uoNeABZlC3xPcohsqg0Sy11hfNYfQRrS
	jmuNw8QUgWK5Sw4zv+4vO2J1D4nISCXsHEZNlEl+hTRjSIB7UyIdo6Zx/+Vov4E7
	3TwZF8aocFSHe+zgM9230EnPb63Aj5gH4nk2RYVBWMDJy+O9jud03izUrShW512R
	pekWgatof5RHCNakNAN0pbQzae2p8OEedRIP5YhDvQpqCS560URcB9CiaP7bacnE
	knF9MC5BF7aHmfogmc4VxKzM4HO/kZY9isbnI4Vd9EbjpJARh/B4/0OXWdH8c/ir
	k41/KbE+2e9t1MP6ArpDlSEFCv8SawiEOQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797858560; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FxvXoVDoYa0owRy+CtsGgkq4df5mWPoGYsqJvgDTKCp2USa
	rH+sjt4NOvq0WGTQZ/kniFZTG6ZHjNlv8IBvFKw29F+azJaejjCiUEDHRA6T6A8r
	T0+5vKce5PLir3v5pc7d+Zy9f6ORCaXT071tFs+wGPKR2qfiCEW2pJuIo2ova9dh
	oA87vIVdMTwAaMsUWmNUH+vPljDyim7GckuwoZP6Js8xzxOVo5D89VYNjaVom6EL
	ukTxbGRNf1pTfULVgZC+vMHFrHvfcKIA43cpOzx/LIbALondhngHX+9rDO4foPB6
	jzqa2pR+mqjK0HwNAN+2nBfI659SfD6xZELoZ3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5Erv+xCPUU2hKdFKmZBWUTD/dYeiG5nXQmpd1uuVii4=:L6A1Y5Pc7oQf23D1d3Ij4UHU2i2RMkkB4qdorna9z+I=;
X-ME-Sender: <xms:_yQpa5QDcY-RpGF5zsQTggjXqZRLMYzT2YQIM5BzZQHT6NN14cclKA>
    <xme:_yQpa8ybrrU5TsU5jKF6DzMKcvRvDXgdB9z237IVbVSYDvKnGh57ZWO-wy3mDurfY
    -4QdWz3IE-pf0e03-vMH_m-aYpRdzvkk6O2ZMcSMrl0rHm6TQ>
X-ME-Received: <xmr:_yQpa1csoOt10OxHP-B09l5AooBvEKBlC-nDhjq9Hw_znO8VAsJh1epIb-iCYf0naKw3y59mB9YNsPgv9K_OcSURU8ZQzFw>
X-ME-Proxy-Cause: dmFkZTFygt6dBpAuEoGNckOOhMarQxJeL9fRsEagXgHFBXIenElEJp4eGXJipYwyK1fdVK
    2iTegwDK0RQel/De2Y2BDo1ttsEskKMb+bC1ATr9/FMnBGJXFYe9qlLaMHwW6ry4SwwMiO
    WG8rdDu5sytIP2Xr7pY0jLLRg6w8FNit2YsSUXUjkAG+OSgCKhg9TomE5+659RHOOt73jC
    L1GWJ+VrH5Q6UrI8tEQok9i5BWJuV9i/qdJvaIZpGF3Pw0RDiqyHPcdWEcv8xYZHm0s9qz
    pIRl/+qBw/cRQuW2cKVD3+hjJMhxqDPD1oIqw03C3Hwg1qaVoGRvHTZ8xGI0AsPAFRecmh
    3LgS8xkuGCNFJlVG5Xj3s+JzyXLo5Q5As9AFgsC62QEnI6LFgJqnXr0u4Y8a+Q+56liRfB
    8U9M4jF8K9kKkAoY5AFtnqRk0A//ZtqxN9pr1Ywp/6aOzUPK2Fz1KTTNI3gop5tCaGIh/f
    O3ZVk4nz4SRbL1AKNix0BxM8/FFsVmkdViO4CtaVsKVeWKy2Q1Tsbhzk6qM23ITqh5R+hf
    a+xuURc2Ti9KjoPqOWTUyCIDGqal/fUjzWl7WaKHk+sys8g3iLfTXinFtnrsI/s6mn4M05
    b8PBnaCWTOFR6xRmVml2RVFoS0ulosjwJafYKGN+TY3wh0VWQweyJrR7pFEg
X-ME-Proxy: <xmx:_yQpa_MI9W2LO5Z796JW-IS7EtK3f9NRJjTrVUnagAGUizmHDYYbzg>
    <xmx:_yQpawtyJnRyRPkZFjgniMnE0jmfOGh_19BUKP6uyWiz-RktnyY5aA>
    <xmx:_yQpawBRrN1luzueceJ2qiIGHPvpM6ffAyRft1khn4yw35nrcpAjDQ>
    <xmx:_yQpa_ZRQmZ5Z6lxZ-kc59pAMb1fTzPZd6IDZfLX9G2BBphel-2XMA>
    <xmx:ACUpa89d6w0Hq90E90w8z8ArdE9SkxUVjiLlN-ePfT_JVM7LdNzTb5vy>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 08:09:19 -0500 (EST)
Date: Mon, 21 Dec 2026 14:09:56 +0100
From: Greg KH <greg@kroah.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH 6.18.y] watchdog: orion: arm the pretimeout timer only
 when a pretimeout is set
Message-ID: <2026122151-sharpness-epidermal-028f@gregkh>
References: <2026122028-entertain-gumdrop-78a8@gregkh>
 <20261220204922.997072-1-sashal@kernel.org>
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
In-Reply-To: <20261220204922.997072-1-sashal@kernel.org>

On Sun, Dec 20, 2026 at 04:04:12PM -0500, Sasha Levin wrote:
> From: Rosen Penev <rosenp@gmail.com>
> 
> [ Upstream commit bfa3d0ae02448aa2b3713c3c7eddf5135fd05f3c ]
> 
> On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
> ping paths load and enable it whenever the pretimeout interrupt exists,
> including when no pretimeout is set. TIMER1 then gets the full timeout
> and expires together with the watchdog, so every watchdog reset comes
> with a pretimeout notification nobody asked for (with the panic
> governor, a panic racing the reset).
> 
> On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
> and reset output disabled, letting the watchdog expire logged
> "watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
> In one run the expiry interrupt was lost entirely: the pretimeout
> handler acknowledges TIMER1 with a read-modify-write of the
> write-0-to-clear status register, which also clears an expiry event
> raised in between.
> 
> Load and enable TIMER1 only while a pretimeout is set, and disable it
> otherwise, using one helper for the ping and both start paths. The start
> paths keep enabling TIMER1 in the same TIMER_CTRL write as the watchdog,
> so that TIMER1 never counts down while the watchdog is stopped. The
> shutdown callback stops the watchdog without the watchdog core's lock,
> so serialize the TIMER1 update in ping against stop with a driver lock,
> and only enable TIMER1 there while the watchdog is still enabled. A ping
> racing with shutdown then cannot restart TIMER1 after the stop.
> 
> Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> Link: https://patch.msgid.link/20261211221604.263555-3-rosenp@gmail.com
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> [ sashal: Adjusted context because armada370_start() lacked the upstream pretimeout counter load. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  drivers/watchdog/orion_wdt.c | 63 ++++++++++++++++++++++++++++--------
>  1 file changed, 49 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
> index 25a983b2482b0..844994e9f1ddd 100644
> --- a/drivers/watchdog/orion_wdt.c
> +++ b/drivers/watchdog/orion_wdt.c
> @@ -22,6 +22,7 @@
>  #include <linux/err.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/spinlock.h>
>  
>  /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
>  #define ORION_RSTOUT_MASK_OFFSET	0x20108
> @@ -74,6 +75,8 @@ struct orion_watchdog {
>  	unsigned long clk_rate;
>  	struct clk *clk;
>  	const struct orion_watchdog_data *data;
> +	/* Serializes TIMER1 enable updates in ping against stop */
> +	spinlock_t lock;
>  };
>  
>  static int orion_wdt_clock_init(struct platform_device *pdev,
> @@ -180,15 +183,44 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
>  	return 0;
>  }
>  
> +/*
> + * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
> + * otherwise it expires together with the watchdog and reports a
> + * pretimeout that was never asked for. Load its counter if needed and
> + * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
> + */
> +static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
> +{
> +	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
> +
> +	if (!wdt_dev->pretimeout)
> +		return 0;
> +
> +	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> +	       dev->reg + TIMER1_VAL_OFF);
> +	return TIMER1_ENABLE_BIT;
> +}
> +
>  static int orion_wdt_ping(struct watchdog_device *wdt_dev)
>  {
>  	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
>  	/* Reload watchdog duration */
>  	writel(dev->clk_rate * wdt_dev->timeout,
>  	       dev->reg + dev->data->wdt_counter_offset);
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> -		       dev->reg + TIMER1_VAL_OFF);
> +	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
> +		/*
> +		 * The shutdown callback stops the watchdog without the
> +		 * watchdog core's lock, so a ping can race with it. Only
> +		 * update TIMER1 while the watchdog is still enabled, so that
> +		 * a late ping cannot restart TIMER1 after the stop.
> +		 */
> +		spin_lock(&dev->lock);
> +		if (readl(dev->reg + TIMER_CTRL) & dev->data->wdt_enable_bit)
> +			atomic_io_modify(dev->reg + TIMER_CTRL,
> +					 TIMER1_ENABLE_BIT,
> +					 orion_wdt_load_pretimeout(wdt_dev));
> +		spin_unlock(&dev->lock);
> +	}
>  
>  	return 0;
>  }
> @@ -216,17 +248,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
>  	/* Set watchdog duration */
>  	writel(dev->clk_rate * wdt_dev->timeout,
>  	       dev->reg + dev->data->wdt_counter_offset);
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
> -		       dev->reg + TIMER1_VAL_OFF);
> +	reg = dev->data->wdt_enable_bit;
> +	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
> +		reg |= orion_wdt_load_pretimeout(wdt_dev);
>  
>  	/* Clear the watchdog expiration bit */
>  	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
>  
> -	/* Enable watchdog timer */
> -	reg = dev->data->wdt_enable_bit;
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		reg |= TIMER1_ENABLE_BIT;
> +	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
>  	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
>  
>  	/* Enable reset on watchdog */
> @@ -246,14 +275,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
>  	/* Set watchdog duration */
>  	writel(dev->clk_rate * wdt_dev->timeout,
>  	       dev->reg + dev->data->wdt_counter_offset);
> +	reg = dev->data->wdt_enable_bit;
> +	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
> +		reg |= orion_wdt_load_pretimeout(wdt_dev);
>  
>  	/* Clear the watchdog expiration bit */
>  	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
>  
> -	/* Enable watchdog timer */
> -	reg = dev->data->wdt_enable_bit;
> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
> -		reg |= TIMER1_ENABLE_BIT;
> +	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
>  	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
>  
>  	/* Enable reset on watchdog */
> @@ -319,7 +348,9 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
>  	mask = dev->data->wdt_enable_bit;
>  	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
>  		mask |= TIMER1_ENABLE_BIT;
> +	spin_lock(&dev->lock);
>  	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
> +	spin_unlock(&dev->lock);
>  
>  	return 0;
>  }
> @@ -338,7 +369,9 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
>  	mask = dev->data->wdt_enable_bit;
>  	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
>  		mask |= TIMER1_ENABLE_BIT;
> +	spin_lock(&dev->lock);
>  	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
> +	spin_unlock(&dev->lock);
>  
>  	return 0;
>  }
> @@ -579,6 +612,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
>  	if (!dev)
>  		return -ENOMEM;
>  
> +	spin_lock_init(&dev->lock);
> +
>  	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
>  	if (!match)
>  		/* Default legacy match */
> -- 
> 2.53.0
> 
> 

Does not apply :(
