Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595480;
	b=IYZBJZcmO0X2tsisICf7E6GYaUvCKX/QcBrRF1Af+msfWWyy2a637gjirEMySfRqujIg
	 YeN4HLKjeMhEYKCx4VIHypLYweolkSqtzVimfVQa0imOenjbRSufBdBGI/wZ2IsrblVdy
	 B4067ZJ6EqDVI8KcSRFI2vvNi74g2QaRPR8pUwGutDHLrSzBZmzsLyTZZQ8cExab5Q3UX
	 VxnJ0VXJxs7DpfuBexkVGp9K9DvXii7hPEutJ+f9jHyMIYpRqplcAhvEuVlpFiG5EN9dy
	 S3HaoaUrEAam66M93D2UCYNUUkfndVY87x35T+RZiuIw9KcTw4BjKeLJC0CydkOEU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595480;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=M0DdyRp6TjL2jcPCBImk44Rj3b6x3kwqSCQo53iE4FY=;
	b=BuG0WpHLvBqEevYCgr41jX2MWhUSazVKnWTLRyZK3QHe7GPA258NfgLwje4qwy1qUZ1O
	 Fu1PcB9o99xd+m6kIPwmzVwem1bTp5apugaWZdDNjmp1ekDb14ayluntqRPtFlzZhbEdo
	 gmv4QurriYvMGa731CLacO08yiYwYvwu94mg5eTV8gcMnwBzPdg/XPxeFWDqA1y3+17dG
	 2VOSh6ounSFRWQxIhtBNvbMcq5taLxGv4OeJSX2sO0I2Z9FEqBF5SS4s1NhR885BzOCZC
	 PbX9E2CX7lYq4/RYM97Dwx9WOpcvHTjrYEwzdHD4FhHusKl63ODpiRmLE+QaRpLgszg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JR42XWVK;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75378606A31F;
	Sun,  6 Dec 2026 22:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75378606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JR42XWVK
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23051110505;
	Sun, 06 Dec 2026 23:17:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595473;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=M0DdyRp6TjL2jcPCBImk44Rj3b6x3kwqSCQo53iE4FY=;
	b=JR42XWVKO9apZf3HYNTr8C6yVA4y0bZYlorr9a8fM+24Dp92hBe2CdeSh0wg3XGub9FYOZ
	HhzVjG+CEdO3tW6OuoDQ2pw+JQNvLXyD2lB0Olvnvs+JMXb67ccL6xfi4PL2iPfl2uKabP
	EOacXw6yDqJEOkVMGIiT5RXPvqSCEa+jqkHwKMNxKE4ts0Qboly+THoew+5LzTE9Q1YxlM
	zaXyOchp5dxxj6CINm2VPxbqG7FannKNZDXFFRNMk19u4OPNV2nYs0e0a+mHuqisr0lScT
	02vajMrr+5wuqQcP9sDXUo/yznFxBg5YbXuH4zDDlxXDrJks5CZlwe1uif/P3g==
Date: Sun, 6 Dec 2026 23:17:51 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Message-ID: <axXfD1S6WMqYGO07@duo.ucw.cz>
References: <20261204100702.047403948@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="0WKUlLUybuDrYBa4"
Content-Disposition: inline
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--0WKUlLUybuDrYBa4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.6.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--0WKUlLUybuDrYBa4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXfDwAKCRAw5/Bqldv6
8msgAJ49wRHAvrBqgWe4NMMz11lXPGDCeQCeO6ru2UOFCy8Y+0Si/qHWu2p/Pss=
=H4Cz
-----END PGP SIGNATURE-----

--0WKUlLUybuDrYBa4--
