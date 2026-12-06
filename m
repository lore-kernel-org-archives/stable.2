Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595428;
	b=KprILXL23aRMLgxZiuJ59zK+REjc6sERb3FtYCSl5PgT+pY1RvW3NSRseddZq13GVQiq
	 hdc8ELrePTmlknvIxxZg/JvibdyAA/fXlgjgKbyySyB7FOlReedJeMr9BmfAEjQ7yq16j
	 rZZIAWsgK0M8xs9NCRhtdsq2hZzSWq0d90gEqk78RYbSbJSxf8O/PD1lUhLh34IWkl8C7
	 PDI3yxdxS1N/7K2XeaSAHwcoxd85mpyWJh1dF/TBhfjxhMT1+wioc9WDFGsCSgS4+PJaJ
	 WS6KSHcv/PXaidKSHqIprnyLo8rRwMD/CUsQNZzdBOybaCg2dtXnFdDFIQWXN3Vftfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595428;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=v/8f1QXS7AT/f5Wdk2drrUew4ANu8CE2mCFMzKxJCXY=;
	b=rVhu3/gLuGMbHNKmhp13WSI07z2Y4/d9VCQ+R2DNXOz740EfcOhg3F044WDjZwaguO53
	 vmVXJ76DX76Wi9pL8x+OiPUcIbAAYQaDLGZGx5yjDxYLmPvRloPh8mfMX+UJsvctp58GL
	 hAFH1ElEakZLFOHGusfgOK/RpA9bXHsAuSP+JQC9VMIM6NRd6wgZFkUIZ3pp2c8M1kjpF
	 2+eNUmGtByKuCxrAXlbVtonG/ojJVFaJm1nSvS8++GkkIH/jjdl8PGJKLpn2NTi6d0jQS
	 zhMVCz6o3OWefi6bqH66DLOZdVSRt/n4szE1lpRYMawoWHOWKD6Qaj0JKsZCTqLMvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NOoyo6a5;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED7A606A31F;
	Sun,  6 Dec 2026 22:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NOoyo6a5
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 56AAB110F81;
	Sun, 06 Dec 2026 23:16:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595421;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=v/8f1QXS7AT/f5Wdk2drrUew4ANu8CE2mCFMzKxJCXY=;
	b=NOoyo6a50jlc8D58ijM1JI8FO2EYTPLlxemhCbXDEZGryAeKzgneDZHVKS6QGfaGGN1NWy
	LQkFZjKQI92Ym7UXs7+f/84lzbzA7Ge4FnsqPYg9y0G1nHXmzir79Fr5onp5SK7I9ktsoT
	FoIn5sKH03VQQ1Wf4iQj7a6GidrKwWRcAgA7uHi5DA7Ztl4queyEpRTI72VKt0BZZMOUZJ
	i1naccntZZ51RCxD8EFgJZFa081DdhzoeSV7fVpmd34eBnAq0ru3OnNGREv625cE5NwjJH
	Vqiqq8p4XWNOkucD+pEjImfxpnZmyV/pnDRa0+FZgZ/i7aFls13eZNqNP9QSGw==
Date: Sun, 6 Dec 2026 23:16:58 +0100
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Message-ID: <axXe2l6T73V3sxxB@duo.ucw.cz>
References: <20261204100603.988357525@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="D1oTN4t2ARQZqFBu"
Content-Disposition: inline
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--D1oTN4t2ARQZqFBu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.12.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--D1oTN4t2ARQZqFBu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXe2gAKCRAw5/Bqldv6
8hPUAKCP9jMEy27fGcryVlE7XZEGQSgf0gCfdTeu5c7aMn/7DERWlZn0TJMWWLU=
=H/G9
-----END PGP SIGNATURE-----

--D1oTN4t2ARQZqFBu--
