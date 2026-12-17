Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519625;
	b=2Mx6Oasosoa9H3oFb7GoVMzqhJYhcxhQZpHNV+BV6PctlKsTDgSY16KFc9PjQf6EOXTR
	 pgEQWbLEid/OVwLkHlDaTE6jWIysrnBd2ESwUjubEnOAfGP2DXaxm9BaW4ILL54NxFceg
	 OamTgrmxh6mY7f5LaMLQY0hgw/zZlKAHawTf63R9Z/Alv1qmuUF0jiUrlsxlAKry09Ktu
	 Xg+C48GjA6vNNLlAiSj5YLmr/tJxMEbAFNP1tRhKSSZBatnGLaEbNAbzwI2YIlbfa6wWJ
	 d3xVwG/JlFOdbOD38fIOKo0MaMFCXoCqe/zdKfcHM2DVjYgnUsA921nC6vVn3Y0RnVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519625;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=nr3gLipaVqmmDaB2BvhndkKZsLMu9of+ULnk8ihkV3s=;
	b=V8C1tfh/OjF78utswfRVWjALfJBk9mNIWZsmzyMFZUzs2897AdibsL7HUYY8afdWPTXO
	 cLLiSso9PgW0fyFEtTNx4l7GYukuBtzdTzTRnHzpzX8dVBzFRRbCjfOdLqAEF1eNkqYBC
	 VC+HvuiVZ9JiZA6tBz3kzNd1HEoOGkGZFjEa0mZosYheXzDHYSIeMkfwTXTuPLNvQcYSc
	 t5Zs31s2+KTfSxtc4E4131IePsPfQLTrX3pWQJOsSW1DcchSjXh5ESfU6t+94CjrnmipA
	 0r1o6iLQn4XDyntVxI2rbwgc8mXImTZNwtp2MHLM79BwPR/zWAWYdNrWObMecLKVQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=C1dbctyl;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A5C606A323;
	Thu, 17 Dec 2026 15:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A5C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=C1dbctyl
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B97E3101FEB;
	Thu, 17 Dec 2026 16:00:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519618;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=nr3gLipaVqmmDaB2BvhndkKZsLMu9of+ULnk8ihkV3s=;
	b=C1dbctyl8XGEy4eYUhcVUnolr7tuaParccUNtJBaJDIqjcNuP/aV0+BW3PSO1yg0D9UPzA
	Ez94+z3jGPl+Yzh00Exzq/C5IYJt0r6Gc1bVRM8WH6mIBJ8CXHq0qeqKBA6oybAvW4CEsE
	/FrRZ09VLIxRTRCelB5xLUa5tC9iZ5jVXqKkp8wdDUqQnJBPLd6Lt7jWXyrap/Cr0G1pcV
	E36BBQmU2+jEhlE+25zTjPvwjWqXQxgFAovIY5ClI1wfNC1nZZgVctzbVfWVlB0NmQLUjP
	mgl7JagpuBIoad0XSl7BfA4XbnV4I5DaGrJJ8B1Y+rRbKT/yEuwuE+oAkxbTwg==
Date: Thu, 17 Dec 2026 16:00:16 +0100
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Message-ID: <ayP5AD5iCB0qDmnq@duo.ucw.cz>
References: <20261216145329.350441726@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="mJf7nqFfQvzfQldz"
Content-Disposition: inline
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--mJf7nqFfQvzfQldz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.18.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--mJf7nqFfQvzfQldz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5AAAKCRAw5/Bqldv6
8jbuAKC+FfJZSJWpP/PMdqty1e86jZdfWgCdFdF77trt6MW0eq/pcl72RuBIOSo=
=Mq1m
-----END PGP SIGNATURE-----

--mJf7nqFfQvzfQldz--
