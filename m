Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474879;
	b=p/jeDR1cWkDgrj1HR6q/fYZDXDSXsyrap6oK9s6gPwIXWWaNAKfKp5T+Algyd+De9hFN
	 fUZxdyHM/z4rhjaBpprw911p+R/+O23M2QFKEmzTTKW3mtqQdKKIoz67Oa7/oISrQlos0
	 P0cSn9zEHe3oV7WD91E5ypSSisI1G8vASBSvMIhTchZ7C62Yp5r8IucWvhhLd4qGTZEQB
	 6xtRei38DoAAGWCIK+gdcWSAyTWEzDV8FaD/XAxy0NZ3moAsszM0vrM9TApTAR4dbiX7D
	 4BkdlvhdnjXJqoN/PHJMpBCNej0xgT4BgrjyERixfvnmkDTGlGu/fa+VrNDYYVVM02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474879;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=PDGjuDZOsW1WMOcE0ez/71bzRIv8WM80jHxt8uDfJ9o=;
	b=3X6vGmeNDJ/P0HfyPp4G8mTEJV60nzGcE5UQgNyZ0HJKHAnyz1chXm8HJB1UGsF/XRyT
	 SDwqgG6hshSzhHfAXro8F/LTemLPcYKTo3qFfddVQ0ZjT/U8T1rtcQxnYbIKHANQkY6sK
	 uC/ncIxeCYyhUJkY4SVJl8yzhJ49koYgJi8tINqhk96+7m2rL4e3lcjCBJtMCQQg8zJ8B
	 sLLYG2bcMvuSea9kEMZrjHHkhEobLrmDhUJPjzIYtwDYZDi0q7yx1z28c3vSWMYgFHhdA
	 unvVDaF0Gs4a+WBA28yXB+prU991Nv5KNSrNuBqmjjMtr2JuR9zFR+c8Azt7C/QPH2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGXCtxXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF14606A31F;
	Mon, 28 Dec 2026 16:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGXCtxXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592211F000D9;
	Mon, 28 Dec 2026 16:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474878;
	bh=PDGjuDZOsW1WMOcE0ez/71bzRIv8WM80jHxt8uDfJ9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KGXCtxXkTOjNIgIlIJtfrz3O+NxC7s2xNyjMkBfQ3i7lO0ds0dfuEsKK6GwwgmWfM
	 iLxTa1YYlXWjdmH6Zy15erL969HcukgN+qycfVxUETBomXq2VO0k+2RY3XV/VHEdef
	 vlcEIdkW06rwv99fZbktkWGNYM23UaqsG2Qmh5odH++RkyqUXo0LmbrRwegh+bV+W6
	 uRrX4dqQXh08n65GREIeCibGVdv3SUpT+7Fj2TpI1IPz4SUNrMw0RzHjln1Sx8Jqcp
	 fO7tprB5SacuM8cuB5wCLwfUL3CdvaNarx0T5V3C1wlPyMOuk62PwC6Xfn/H/nNP7z
	 ytzSemMoL6Kpw==
Date: Mon, 28 Dec 2026 10:21:17 -0600
From: Rob Herring <robh@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@debian.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
Message-ID: <20261228162117.GA608749-robh@kernel.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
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
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>

On Sun, Dec 27, 2026 at 03:25:37PM +0100, Uwe Kleine-König wrote:
> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
> 
> 	...
> 	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> 	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
> 	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
> 	 88.87
> 	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
> 	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.
> 
> and then fails to boot. While some people report that os_check=0 makes
> the machine boot, it doesn't for me. Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.
> 
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
> Cc: stable@vger.kernel.org
> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
> ---
> Hello,
> 
> I'm unsure if the binding change should be in a separate change, but as
> then both commits should go in together, it feels right to update both
> binding and dts in lockstep.

I'm fine either way as long as separate goes in together.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Rob
