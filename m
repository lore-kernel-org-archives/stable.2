Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595382;
	b=waI/n7NYMn7c2YfMOzREuoOlG/RuvyRoTBq6fhRsVI+H9Tx/0R8bng9xnfpjWa1mFTuq
	 o2y14epQtmcQm7+XakJojVydkySNTmq+5Dq7j1i8Q9uFdrT9qPyRc4Oeq9cJ4zf9SwxK0
	 Xc6X3ptu0GBKt+e7KwE3js6gTbo5zd14lYkTYjwYEw5VRmGhH7ri4nqCqI6z+EJdhiNDi
	 OieMxbWd3v9zSMlVuXr+32ByCFskWdnHtMwktk6HxVt1f94r0oc+P3Y+NAQ7UVJ//Gkui
	 GIlQLSiBOPdeZTQVZwPw68SwfssXTucAOLUNHxIAmwQ4T2qEx+eCeSye7paftNraTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595382;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=JpkZ4C/JGnr5YO4FIoNVTjQOsnOX3x9kOxObXvweBFc=;
	b=4zMF1nasVNm9Ip0ipPPLITWzrxxUfN2yEl4iENkUjy5bf5qs60UdHNKLwjRZCxDhpKQj
	 kJ3KYZqjM7WGY7ZEn84n43Kdf1i/7OX3LvEKVB50YojEd4fJm4K605KLI9jCWMaQdGsJT
	 OjxOwByM5QXay3CylTSM/uPej1bO7ditAQwvNdsYjBY8jtmyRDKGdM11ifyHREx3atCIt
	 dmkv4tf9ZEwsTIKYhRukgzhBMHtif+PNCbNBLXEgC0ouGFeLl2hLuYC6wd9XHBmQqMQzG
	 SDtEsIOaYuV886whMVoRDZ5CgS1fH1A+ZrtfIs24HrhBwvNRD7X5PzXfoj+uBaQ4BpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=GCEpJn+F;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026CC606A33C;
	Sun,  6 Dec 2026 22:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026CC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=GCEpJn+F
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FBA010F369;
	Sun, 06 Dec 2026 23:16:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595376;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=JpkZ4C/JGnr5YO4FIoNVTjQOsnOX3x9kOxObXvweBFc=;
	b=GCEpJn+FHJ2kRe317K0Nm4qiQw2IQfSZrUTQ4/Sn/hAMOQ39ftUc/UyQX7e36+SUMwBOaS
	u8xMtAfitrtZR7GflM1NQGQX90oVdM937pesTAGkc5Mh773+6OaHZNeQHvaN6HhNuOJXjk
	tg+0S2cjrsWV5yoATnIWyT3EEFLoU2xHokUBEHe8NDHyiFlB8Mmtq5taAx7/M3X3M6KD78
	Y5+zvkFNrkTyDhDXkJuQLYjmSKUq+jhHM9qDbNtGCrb6ZnYipRtKd/yOhLThg4AqtKY+qk
	km50uCE7D9BznrLzAKwipowLQKNOfVafDYgSau0v60owBxSNKa5h+tnKmxcMnA==
Date: Sun, 6 Dec 2026 23:16:14 +0100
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Message-ID: <axXerpTWrMZ0cMUA@duo.ucw.cz>
References: <20261204100627.522266145@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="Nlr0XVM1FJr4hrIn"
Content-Disposition: inline
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--Nlr0XVM1FJr4hrIn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.18.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--Nlr0XVM1FJr4hrIn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXergAKCRAw5/Bqldv6
8v7tAKCEw79ONxa3XCDliYHuWNOAsqR/hgCeOPm0QqFcTen+jt2Atupyadpsx48=
=TSbJ
-----END PGP SIGNATURE-----

--Nlr0XVM1FJr4hrIn--
