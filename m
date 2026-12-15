Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294811;
	b=mxg6N85E9d1Wb1179tIG8/Loqx+VJ31IIBBRktOAmCa4Xt3LCD6PmSoH9ZxqEu4MREOJ
	 TErXx1EbSUcrpB2AmLSpUPXaS2MateYfEpIkgrLub6QGlPOxhWFndTa5XQUFXE1xzdLsO
	 y5L65A9s5dV1x/m/hik1WozK+JpJTOiQDrifZZvn8idy1ab+u1BPfuS+rzmgTXWpikm99
	 2SEhvK1FdAnue5HEs1qOmM+hVuNR8wRFQrfTmDlYHUPvEAyoGhJ84F1zpC/pDvTi1sj+5
	 knwMR5KFCNLvDorHfNYY6pKj8JMsHyqpmrPY3AOCFW9mpEIr8tlC4fvOtFr3H1TQVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294811;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i/3ZZn/4jzz0FvxaGzOI3PSfQEdyIRrVK4k/fqUBJos=;
	b=RjYNfPoT9vxHu6FthU+u8G9SWp1CJCdY8KySZH6rFIQVZ7D5KFSTLAoD2ImE05C7TLDg
	 hslnzAtvmJFKI/mzdinUowrwRgCDLJ30Wz19RBBtx4C7O2OPsEt40EC9n0p3xcrB9Gu7C
	 1CafuxqnSZZRu5gqEFOWnQ/9NZzJfkyS/kF9ao+xRwt4JnOA8N5USMdelOnHBBf7kIwjD
	 H2UakzcQWZ3jePsDPXP6e3s09+mx/flIyE8MUMZZZWv5oYtmdsfa25CuO36IJxpPoq6SY
	 sNgNjc3syE1Vdazyt4CwvuWO3pWrHcsOG7hYFYptai6zBAmSLgNCrOeIrjqgde2J1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2+S4A3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513A4606A31D;
	Tue, 15 Dec 2026 00:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2+S4A3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23981F01564;
	Tue, 15 Dec 2026 00:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294810;
	bh=i/3ZZn/4jzz0FvxaGzOI3PSfQEdyIRrVK4k/fqUBJos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2+S4A3p3oR8JzR/kTLBdUABB+5m6MYCYaPKhBxKScBuw7Cpzv+mJVIZbTXdr6HCi
	 MadJcqbi2hfod7arHwBirciQkhqOowT5xjTZvFoPI65k7SwTFURY23iAxI7IkfKp/b
	 lR11AfVPqUITjI1tO/PGdgTQBBzQlr+DsW4y9vk4dExeqBFqhHFAlTkJ1+sTTQ047W
	 JR46R0mn2pPM3dB9dtfGmUOGXfoAZB0kIMG/3EVqrv6mjpD0aYuVCmuqvt+RIuKgx0
	 VCh2k9wVmX/FkVQsEeU0Y9kuDF2OcYmaUPcEs2tacrT98i9OSf2Bp+dMGx69BcoKrx
	 LxPtLEYDUM3dA==
Date: Tue, 15 Dec 2026 01:33:27 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Stefan Eichenberger <eichest@gmail.com>, Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>, 
	linux-i2c@vger.kernel.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not
 acknowledged
Message-ID: <ayCKnCdU0C2ftGDB@zenone.zhora.eu>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>

Hi Mehmet,

> Mehmet Fide (4):
>   i2c: imx: do not carry the interrupt status over to the next transfer
>   i2c: imx: wait for a DMA transfer in one helper
>   i2c: imx: unmap the DMA buffer when a transfer is terminated

I pushed the three above to i2c/i2c-fixes.

>   i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

Sashiko's review here looks legit. Can you please check it?

Thanks,
Andi
