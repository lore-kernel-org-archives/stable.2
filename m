Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595454;
	b=N8wNSqn2ewiaFf5YmYc2RWZi+8oPEUvpRNeVW+SYaNpP08VJRyywt89QMmM44/K+TQZa
	 bFTHubQxJaUc+jmQkeIkvKuzA3ANbEV8v6wz14yS48cwSAI9Wi9G+KH4fVF4x8gudRfFs
	 UFfRQlaYPCoXHCdui2OzBpdVHKSCATDZFaxG6DeJL/GfTdnn/WUtN+puaTHgU83SeHw2Z
	 XYogcv83VA0/SoY0a8I5gvaaw5CtUibKQ+5RCMvYJwL/87jZQYrA9+/rtm/mIxKEf+AYB
	 SAhe+vausEJVm9aYmCWvdIAtH1hubVu8ALTrKiHXt+bIwvbk6oK7rXK3eCVK1Qxjjfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595454;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=Et2NJPH3CKjPCO6bMWdScG+mal21Fh2jl77Wj9DabPY=;
	b=Omw6yWQm/jP2WB5B9CEsSuwrjW/1YtsjHe1kVwKe11p980hdSA/eOvYDx1IuXugf0upq
	 tBNYlAlSBMf05dJKbzzHdfuMFyIfq3kHsL/QEbLzlCfLkkuu6ZqBHhhCFYdTTFpQ260Nh
	 slqhaxG+izecbj9MJH4d0eyyr1/A+q+T5TYosJ3c244xRgkKOEQTKLJf5QdBuEpaWDvAb
	 EDLuYftFmwYGNiz0bExyQp5FJMdFtk0Wjepv7YkYiMWCjnNJU4WpyW0U74vaou3BKem7D
	 QdX188GfKZf/rUwizzwOQLUvC8xTlFVzw/duP2H7ywtt4MU/sbnV9355knQ02OD9Jiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=F3lv1ZbD;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20879606A31F;
	Sun,  6 Dec 2026 22:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20879606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=F3lv1ZbD
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B37A1110F1F;
	Sun, 06 Dec 2026 23:17:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595447;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Et2NJPH3CKjPCO6bMWdScG+mal21Fh2jl77Wj9DabPY=;
	b=F3lv1ZbDoRNGaTHL3oTujEpoQUJ+D3r5+GlW8G4VUxIRGztmfIFzaYpmt8qT8c4UukgvXo
	Zo/+IlAEk+6SSLx1Aya0WDJEvlB394ELDna1yjzPm4vvtR3EZlxwwx7c21e0/hbZLGLH5D
	CAXr/C/BAJJJ509vDLppGLd2jiJkUUAW0pue4Me8m++0tbCv28Wid0vuvjWXs4Ukrj1veg
	2ymBG6eq8YMHaQhKR427nGSXyHFTv05OMM2iaf+O5Ge+nXwWh37rDW0WY4/idse3PmlJm9
	Rg8vZ6WFISeCanE8wCT1mPqNipVFMcPZldKcKTRs+GV6+Dv7WTXyNMQTnaOzdA==
Date: Sun, 6 Dec 2026 23:17:25 +0100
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Message-ID: <axXe9Rkm6qSPCC4E@duo.ucw.cz>
References: <20261204100643.980430235@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="w/PbqnHwQSdE/ADs"
Content-Disposition: inline
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--w/PbqnHwQSdE/ADs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.1.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--w/PbqnHwQSdE/ADs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXe9QAKCRAw5/Bqldv6
8uo4AJ0XkAkeHkbF1k0LrWufKN2j4r8BgACgnJKXj7PRciy7Qp2bURUHW3pc6RI=
=q7Ex
-----END PGP SIGNATURE-----

--w/PbqnHwQSdE/ADs--
