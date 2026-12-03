Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335867;
	b=1x5/xLu5Oc066CMXADRwsJRIS0SP7tOHldRHDDvz6KIYa+2BxKRXbxYiWLynQaXbAoRo
	 7fsAyWu7fCsSv9saRLhor7UFTGAZlPeIvte048/0QzihnFlN9cnkv1pc9hNpVqgy8+Otx
	 Jog8L1OTV9Sfo9p+g9rLp/fykibrjgMfcFEcehWc73HwsXXrX1ugOKptkXcew2m6jTwR/
	 Ex2S9hNNwIK+J5BdDzljU/locQ0V39vUGQL0zrpPGX2o+JmV76AbBtNz6c50gADTe+6Bx
	 aYpM0dXkXSHQ1MWPq7S/tv0fNCHb/w/d2iYP+2bs7OhzYvJ1zcq3oqzisbD1sXNtuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335867;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wWRcAnxBaGNeSr2UBPL6v/iri6GzwIXqXB/tdGWMsGE=;
	b=n1CVkTfeEfCmHlvBY0WVm3kx6oAGk1V6soNSHBk54oxijeFngkP1tpXDbBjk45gW1dxt
	 hYZd82we9cNv8g7AmjWhTTn8BqfTXiRpaOyX4Hwe2cTiq3rHPJEKGPwLvzx5V82k/8Axp
	 e4tXLTPuDX/UptUGTVgpeo3DWU20n5yULoQxMdxs6Kff79VH26rxOqA4iQ1JX4oqfEfUv
	 RxnVNXKEeqC4uzVIsoW25+ARhe7BnukCz/T3Kg404HbcVC8SjNWg++VIPO07pvbbSo9OZ
	 JUtwnWexne0Sy1O3dKecG8LYyg/qdcUVbJC3HSwZXVnJMnIq3J2ne2UmRCKNdXPGVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=guV3BHRD;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61270606A330;
	Thu,  3 Dec 2026 22:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61270606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=guV3BHRD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wWRcAnxBaGNeSr2UBPL6v/iri6GzwIXqXB/tdGWMsGE=; b=guV3BHRDtGTNwEAz7CFQEvYlEl
	4zURAzoexpQbwGKJ7uJR52B/mbZHnRHsIVmkvLrZ3WRRBXT1DVSp5cKQ/apJNa8ps9o3yssVsLR07
	Ve/9FTm9eOHsxPsIeWUH5cJShdeozfdbP5d7D94dckTQk/x5qK4ZC16xBqpDdhPZgmBQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZF0z-0037Kh-0q; Thu, 03 Dec 2026 23:10:57 +0100
Date: Thu, 3 Dec 2026 23:10:57 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
Message-ID: <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-4-lee@kernel.org>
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
In-Reply-To: <20261203205606.3905705-4-lee@kernel.org>

On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> devm-allocated mvchip structure, but neither sets suppress_bind_attrs
> nor removes the chained handlers on unbind.  Unbinding the device tears
> down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> remains registered.
> 
> Register a devm cleanup action after installing the chained handlers to
> clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> mvchip are torn down.
> 
> Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")

Does this bother anybody?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

This patch is from 2012. If it did bother somebody i would of expected
it to be fixed by now.

Linus has been pushing back on patches like this, and i don't think
stable is justified here.

	Andrew
