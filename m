Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519753;
	b=Pl3nXH5uflpbcJWKxluzjuQz+u+EZ/+Hom8tvtS6zTtWv/irQV84RiYt7Rt698Tk1g1z
	 l6A42kmUTkSaQ0W43FQlADqJu54p6lZ2Q2WZ4uwDR6QD9JmPaNQJ7RdJQQ7bxyL1F0Yot
	 jeQSs0lsD23+RvJaYWCRDMkpOxqGPmYT99uf17lgrPIC4FLj0uZXM704LlIiWmdST9h6O
	 vX1sgirxz1X3QcqXr8AqIBk7yrFMALpAas0q8cTmeGPsNEnDe7ec0/BZ07tN+OoU4aR17
	 kZEy9K3I8mSV0Xo9NJ6t41mSIUUBl+CqZmguI4rZ2Za3MEQ+fpZ7oq1qrdjKmbBgHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519753;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=im3CF1Odq4jcMKOiBcGcuoXZSuMMCdxDsBQ3wuGQzKQ=;
	b=MDeMQj5F5+JleiGCbOzJqmNAYypmxg9EIV9LFBhVuGSjjvChMHT/+ubU32fyOIc/Fgbc
	 NEBVfRSLriBz6lHJH9/f+YrpkjETJu2EpolaokNGFNaU0HFXSMNqNqByB/ek5Eum2pBpd
	 kTM9z7e7AcTfU2UTziTYEzzYrWwD4b3G7UHEKGpIhLL/vrj1xWQcOqpxQEV0EhSQw4gDe
	 Z5cJ5SZOkUnB8zVdpLcDYQFzCq8w48fYyRQ0ETmOsSmufEzu7T5sDjc/49dyOyprc8ren
	 N+KdubZUU/1qHyWC+Vne5zSIOR3aOaIbvP0pp9XxG4Wpg3rT/havMXmQfehvNC5ArTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IlTiERL+;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354AC606A323;
	Thu, 17 Dec 2026 15:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 354AC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IlTiERL+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CD97A10209D;
	Thu, 17 Dec 2026 16:02:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519747;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=im3CF1Odq4jcMKOiBcGcuoXZSuMMCdxDsBQ3wuGQzKQ=;
	b=IlTiERL+F7n6A9WIHf3E/V1S9vC5tD25V/cqmIomebCiitc1SmE3LiM91ZHK7qcXtbubJz
	fPUbn9+nYpTGhyIu/8kOH2C+VYS31q/B1+/YxEKP3HOUUh5imTKmHNfXJDpT7Uq6tWMyOY
	BSnC5rVf0cckq0+I+sGo4Z298cTcVxXXWAXoJtDdaat1uCLbY2fESchRk60GcSmgSzuQDN
	B0sJD6ucGHEadIek5DamR4cvNrN66iMfRTUckMPa30ToZajZ8+ZIIinGt+Rn5VbstfTtqA
	FBteZNK9rEsA4vHZ2SIv+1I6O/OVUV5wJ4qc0PogQnnZRxoRwRSJhxfn9DGyJw==
Date: Thu, 17 Dec 2026 16:02:25 +0100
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <ayP5geWS2qwAvw7L@duo.ucw.cz>
References: <20261216145245.998752809@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="7bl7pEUeG1vLQFTl"
Content-Disposition: inline
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--7bl7pEUeG1vLQFTl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.1.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--7bl7pEUeG1vLQFTl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5gQAKCRAw5/Bqldv6
8slkAJ9EXu8PG+Bxo//Tgf8HbYSdZZNThQCbBiISUvkk+tjV9Qyh8PfmFEwjnqY=
=jBPP
-----END PGP SIGNATURE-----

--7bl7pEUeG1vLQFTl--
