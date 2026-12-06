Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595358;
	b=wuycit58ZYHB5EXJo+CqnJy8NbxjeggTHKswyfk7VuWKDdjuBsAScLsUHPLFlamboptf
	 DwdSY5+aRtdHU2H5+dhhMEc1+i4y6ml5mbQOZ7q6WjGgRX9P6BQcAV62lmpNodWzuDtY9
	 oRfSnWtJDoS03kTnXpm6oe16rX2brrCj/xHw6k8XyHvJTcsWGx9oEbdnvh5zSaeNSO3VL
	 WeXUhI4L9lwQS2Tt5VCKL09uWC3ZbYPinHM6Xjv3T5xFL+NWeV5eIXsWrYFtXAKymEnbH
	 7GR9r+r9s6a8MOZHZERhukAZPRdMfi5sJhxnPKAvYVg5vDMvNTLwAun0SBxJ6FJIRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595358;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=9bdhdNdH8RU9jHABvHw233wCqWmMpVoylB4pJD7yuLg=;
	b=qSCEKI+mUKK3UowjMoTclnLwvpLkbQgQobt5Jod8ph6NkFxE9pLW/MBfB2nE7zGuMG8C
	 C8vneKV/UzANheVmuIk9JWT6kloTSH18UhcIUY0YVFvDCmI5FxHn97nEotmSeGyZMwEQW
	 kTQEhlMYQFC2HNc/l4F9tAUjDhRJhj/2WS772lIK8lt15873Eh8z0Y73+WzfHxMvpZjhQ
	 n1C+9hkltJNurVBAXBIyV47dgIX4cF5xP2NnxbnpWx6x4tUGyINpo7nPOpN2TO7Ynfwog
	 0A69P4N0uo7/Hxoir5AwHcTze8x7su4d9VQQbdxX/l9g/GSsdNdQ1XOOizqoStJ27nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hhgez0no;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24E6606A31F;
	Sun,  6 Dec 2026 22:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=hhgez0no
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A02EB110F1F;
	Sun, 06 Dec 2026 23:15:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595345;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=9bdhdNdH8RU9jHABvHw233wCqWmMpVoylB4pJD7yuLg=;
	b=hhgez0no2EC3faVrQD3gbDm0EXRpdrc5lkRS19h0/QUbanHwUWF052JatQThaeRHruuOE5
	nuDXY3RgMLLpLyligUR1NeVvc3yIuaXs7YDlhPCpt0DzEArFTX0TYO2xvn0GKbtMmOg/rX
	RgPXnuStw5xwXkmKhiwlzUBfLTnP4BxUVGqnAEB2yVDhj5hLvw4HyWX2F4IHlnV4tHIO6g
	bg4Vt9PsSJv91l6AU6vh7DmeuCfhAoOGLT5CNbH9o50U8SLeYrhzJ5OsjdruiJ2mDdL/vb
	Fs2zPVsoZ76KDktUOTDSLi9D4PA2A8vjiTyWVEcH51aYtZPfJDwS4LU0l1dP9g==
Date: Sun, 6 Dec 2026 23:15:41 +0100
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <axXejSDJeFUIlhiX@duo.ucw.cz>
References: <20261204100635.034361255@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="Mv7PlIwxIxD0K8mW"
Content-Disposition: inline
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--Mv7PlIwxIxD0K8mW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-7.3.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--Mv7PlIwxIxD0K8mW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXejQAKCRAw5/Bqldv6
8uPJAJwKlJ6po5M69c10p1SKtz9mmr9+lgCgn1tNIOhFDxSJZcZHZ2LkZhKYRDY=
=rYAB
-----END PGP SIGNATURE-----

--Mv7PlIwxIxD0K8mW--
