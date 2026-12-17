Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519729;
	b=dn2/jkMYNL2lNiTqr8ig7l+VkuvkPoMGT6HhXuWUhItEo+OKuqdpsSsl+2LdYVb0TaY/
	 jRqwYUJVzKqCWh0rgEL0B5EbyaqrLJzFB9ZvaeXureOaPTCORQYPi3EADDPjc1qImmT9T
	 JmGQwTyjcZX6XArpe6pY/iikaxuXwpKmtS7q78mmO1CeMh30Q0c1GwGjIkbrsENJ/onPJ
	 UP2eX7GDn5rIBJ/RAI9G1B9iJ+LG3QRRUR/EaqMOwlhm9vAeGRLjpOfAqZ7QHy0tmsZZB
	 3F5rXd7oVX9Mga1Jma6wgy4aKAJ0MpjC1Tw9U16X7RbyWn7pv7238nY25uT49c5W5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519729;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=Yf7f6UB6KoN0a4wVCMKa8FOdiblIEB8U3Em+70+Egx8=;
	b=tAhOG3PtwZ+Q8t269C6mkD3x6pGJvPJYwT6B/bKgXEgo3+XZEHh9LIvhP8X5+DOx2puP
	 Xf8LGfu7WMHMQ3eDhBOVnOrWkW5CgRTD8dfpbtaFGh9/66kDNRa65u5TxOyQay63K0Qnc
	 wpJTiQ7lJj+Z6Na7owXyNr43YRRaIC34s2Gs1wvMDe4FWbaf68J4J3ACjzGZHBBSTMeHm
	 q+evHZRyRMzFDIQMvcRR0cx7WhYZLswLv943kj+Pb9PXveEXVf8e5Vkv4jXdm8NRnO165
	 aa/yLsR+cXlsxA+xnZhHzmeyL1gG2huLLPo1dehhTTCj/V36j78L+aWwVMwEAG1SFlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=iOZ7coYd;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAB7606A323;
	Thu, 17 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDAB7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=iOZ7coYd
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF876101FE4;
	Thu, 17 Dec 2026 16:02:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519723;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Yf7f6UB6KoN0a4wVCMKa8FOdiblIEB8U3Em+70+Egx8=;
	b=iOZ7coYdIMO/jIeY1zr24uGzUGguv+EjHIZdCyZpOldpJsEqG0ZhBuw3Lo0YZBV0eV8f/F
	YaLmg4kybioMmCNAsNHS0250Dvq815yRzRWSK/MIbMS/MU5Os3kazqZa4axJyS8DvfBYy4
	v5lvka9+FHYxWgsIRuKIHaf3nsKz/uleSmeuBQRvtCM7QXBuA9sRdkbJjQn9uaG3FUYUfT
	7mi+og0qaFeBPURDnOR7tHEcq9BdESVV3G32SNeCA+LqjQW98Cc/kDJcKMFYTe+TgYy55a
	lY5psC2jSq3ECE9HVl8pwahgYw5XyC8vcQSYi+degQ2n1PWU1V9kEcrXucOalQ==
Date: Thu, 17 Dec 2026 16:01:59 +0100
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <ayP5ZzQrcJ8QmZOd@duo.ucw.cz>
References: <20261216145305.510565757@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="JPi/o9YjgRbh3Odw"
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--JPi/o9YjgRbh3Odw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.12.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--JPi/o9YjgRbh3Odw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5ZwAKCRAw5/Bqldv6
8rCYAJ96330ZbRaHmsnJS8ceAqEQfGRIrACgiNiqHisSqtdogSzHPSuIyYCFb+o=
=XwcP
-----END PGP SIGNATURE-----

--JPi/o9YjgRbh3Odw--
