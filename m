Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519597;
	b=yPa6vEk7GKFu16arc5AcgbZL9VmVB2c/7YiI6oobDXCA/MgJ+pC+4PWYzgAh5xUtyH/G
	 CkuEbH4oa1K5h7O3UTUeg2WqULmDcQjhr5stq1rAuCnzk4pukr4f7GJhEBy5tDjqIeQvu
	 XcengmiiJK6KQv2xI09AdWpzq2bcVxaNmqKRpmHkXmKo+Nc1KTVT8HyC32itsUU+6uiAb
	 jDXEXItvrnAL8ZPBSr9gZC3wGHUoyMHpZoSHmLVuqUOoegBmVv82n66g1Viq+LuGKHEBJ
	 LR2tmIygU2n0dP+r8TNxlvbdZxfJFKDPEJYoysG+BgQ9U2bIArc6K51pj534ff94EsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519597;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=/xZ8aLgdVOpICqJkubI41748oa9togXB97YY+BEwZ20=;
	b=MVnbafwpTgeC+IzBNCpfldsHlu4aLyCc74xYsUtGr4dfvdylKDEFrpx9F/eSZe3/fml2
	 mAp4y3AJ/gVaQF307p3J4Fvim3Ecrs9xrQZY78HNDNtEPTZW2Q3znAd1Gysy+aZLC2+57
	 R0bunEY2qQfw5/LrWPzBpthXF/CG7+1eME+553pCAnkdoKXE/MIV4uLLdiaJnzkmdqkox
	 8xKvsVdEDUFz0Ri0jA6YgLURPMB+dat+J8zkE4oP/uEd2vZ8FRdwD1Rd5Bnv1qsUxrUob
	 Ty3hCd6HzmxTPzGyfsp66mdfXn3ot7eA0u+5Tw5SDwO9qc5Xkjjp6n0ivUVx4lY7O9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ZcWE8AOQ;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9477606A31D;
	Thu, 17 Dec 2026 14:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ZcWE8AOQ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 96BD6102040;
	Thu, 17 Dec 2026 15:59:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519584;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/xZ8aLgdVOpICqJkubI41748oa9togXB97YY+BEwZ20=;
	b=ZcWE8AOQDYBoMszqZ4Q/XAZk/Iiuui029NGHfh33IqM3k2nw7sp+4Pv4sdZrV1aWOme7Zc
	xllSyutxEEVjKEdQtNdinSKWTrvl8OgR3RJww42QdVH5Y8qm2XowOmqxrYVQvK0AayZsss
	tTYJHFJphtDRp3W5qkpPAYJ5d8bxvzlJ46STgphj53mXwBUPF5DdyYbVHGgvs9ukYs7zay
	AqMMtz3ZbxdTpH0RiBVJ/epQIEizXggUYz6PmM+B8/nDfsdosrD7RMQ4VBfk2gcCUIFm5M
	aUDm/Q5T/YZjiSvzJ5JdXMMWsN6BHJ2ayxIXHpwoLvxtydOwHnWuNkEzfg9dIQ==
Date: Thu, 17 Dec 2026 15:59:40 +0100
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <ayP43OsZzjLjgL33@duo.ucw.cz>
References: <20261216145342.712504757@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="pJ+RuAs+dj1SWHFH"
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--pJ+RuAs+dj1SWHFH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-7.3.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--pJ+RuAs+dj1SWHFH
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP43AAKCRAw5/Bqldv6
8va5AKC6YhuarJkCadAS17sA9HGzYELiZACffzsQihv2UAV95jFfuUAAwOGRJkg=
=zMC3
-----END PGP SIGNATURE-----

--pJ+RuAs+dj1SWHFH--
