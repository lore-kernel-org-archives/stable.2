Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887755;
	b=VJayHvSqv9u0IwBJTxggMyOdRSpsF/CkGtmlsZd6CtbDYo0zY8uMxrvZwxVi7f3BIRZh
	 AeGttYty0fOSr+srel3fazYO7bBgw3D4hpeCc0O6CzUkNYrH+d2PUCINVY+kkBs/5f2wU
	 Fa6vsvNh2S9SW2pWR+sjjxACVybLhraz8mqeEX6pkpiRUVxM5XxG0TZMGGqz3AYAH+1ao
	 5szRUWtZaiLliori6R1Hq1iPKyRB30S18evcL4DgFWUF2eWQUEI8YycArXLBBqBCnFQqz
	 meGa4V8IA8oEGbXwv2mCQrohYjvR7fEJ60cnGYBz3Jst3QTYaZBAj5J77/DcfTPDr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887755;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=NU0hTO9AZV/DKng8NRDkJfagu6nE0mIQoh1YJQvXvlE=;
	b=Ii8Ri1dMBM/UR1TFCwXseAc9+bKlgIX6KAY3v12OIrpe5418CDTkHpJgguqED93wQB0g
	 wFcQvYagKhh7x1TkYN2cQP9Ps1700vYS2jnhuYgaEL4vteTMuwJSF8ZL0wMEjb5S7m8X+
	 0poHZSYNRjWSKDsFElKExP9eUvp7+l5eNsh5FBrdvyQWhfke/Q/Wk+vXimQwbUqdedXtd
	 dxv7DJ2WoFBsq2CjVt8s38jqwCP62iqGVEXMrRMHfg2a+2yzutgG0DIuwxBngO8vwuFxw
	 P3bjhbaKNgBe8/UvK6VWoWlP+dSb/hdWefay8ZlM5cw5rqkj5FjD9Llr5le94e6rvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=SboAwfQO;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BDC606A31A;
	Mon, 21 Dec 2026 21:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=SboAwfQO
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B887111C75;
	Mon, 21 Dec 2026 22:15:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797887748;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=NU0hTO9AZV/DKng8NRDkJfagu6nE0mIQoh1YJQvXvlE=;
	b=SboAwfQOAfMP2Uci8mF1MZaE3CHstqtl5LeJ00SHCxgbjoxiCH9rV+apJ2VWWz9IQVfxUs
	8eQLGpNveh3pMDbBw4nglfXCEWyLUSnBiTqQa13l8VWzDPik9GzsJWLA68cRSyZuoyuTZj
	J/8hpjJ+LnbiPET6Sey1VLABnCZ7IePePveYC4vGOHlA3F5PlfPebCe4MiywbzyR3LwwJ4
	lDKr6ytudy/b5pF+Tp3jA1ZDI7TmXmnwnkRZ5gyZDWe2Tq6GHFH8F4vtGnSI+XzSxiPTFP
	AtunhgD9FKiipZ1HAsSDqblcZmmDZx9QfP7QhQBvQ0A39KBUSnRYI2EAz32LDA==
Date: Mon, 21 Dec 2026 22:15:42 +0100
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <aymW_nD-Z2DOjgTT@duo.ucw.cz>
References: <20261221155105.993400613@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="hVtk7Ix5qbk8zATc"
Content-Disposition: inline
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--hVtk7Ix5qbk8zATc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-7.3.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--hVtk7Ix5qbk8zATc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaymW/gAKCRAw5/Bqldv6
8re1AKCwrvQSxYd+E5p+YRk39Q7tXvmwkwCdF2SVY6Xdl/xGeRw/UT5U4s0ecYA=
=h6iQ
-----END PGP SIGNATURE-----

--hVtk7Ix5qbk8zATc--
