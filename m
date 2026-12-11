Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984731;
	b=fuzj0NUK+G9wXlrBZMzvg7+bhHCx0qkhq+O9Ubs3RWy8fDwscXDKSVYPSr2WzSHgxKlV
	 yETgFn8WSvEw8qmPHCaBKGhAVwfURjos2iESIgBbb1W1iCQ2RILh3HhPc0llkybze3hT1
	 eOaJ8wREq6jdHVXUSUJcC8aUlYADKVSwNXqoBtAsurTOGXCN+dG3BzQO1f9SWBVXz7pHd
	 IUG5D5PJ+4msXRNqY7Bik/AIbZKy+8SO26ftB0ABtLWhqod2IEUcEj0rVKlfnVXKx+aQF
	 u9dOtT0pPSiCG4hz/04PIV82F/IL5DiFGdnorQ8C9XIA8hj0nbQ2DExRqPDaI3abPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984731;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=l1h16Gv5xq4gCDXjkUDFFLw6aCoD6drV9uc3YqQ5jPk=;
	b=qfh0+/PBRHgL+31zlxYvlDaQxDNXLnFHTAqCy+T0lTNh5N0TRBxBuyKIKhl1kvKsoBZT
	 4E40MBR59A6e8R6E6fKB5QywTMOms1rZL9QvJ3vJIhYewjb+yRoCcb8NRb6qPkPLEjLwM
	 5yT6rX6f8C+trUllnWpJC7gh0nb4fqpEc7JYLG4RRYfAsNXTYRce0UQ6KyaNcYIm74qMo
	 WeC1BLn+R6cmPZC/DmBE9NFdMOqeEYAiPKAd5KfKFZhNGYv5bJIo83ADZ4XzxpsBWA95o
	 BLx2mfkXgWW9Xyj1WT/JzieTGd5QIirUuLW96kchZv/joRBXc7bvw1KrNPQYJH/VnUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Va6D+FFH;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53A0606A31A;
	Fri, 11 Dec 2026 10:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Va6D+FFH
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C3E61025EC;
	Fri, 11 Dec 2026 11:25:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796984719;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=l1h16Gv5xq4gCDXjkUDFFLw6aCoD6drV9uc3YqQ5jPk=;
	b=Va6D+FFH8eG7u+MQRjjX7XVSOfRaoFSFYW/uEOmeAEUr2YyoIE08YvxluUqTExDltNS3FT
	UozUQY6bkR6GamDz56DVxHOQ+bk7EiL0gEdALjpUiFPYYJImLghRGMyD7xAs7xNmhVcaUt
	ILw+uMi10gCDcjFfY5DAE/LeS0Qc5Dtlv6CFTkKIJpgyn95rUo6tooBRHKOTJ9l7ydxG1Y
	Lz2deQun5YQKIuxMb5D1PEDHnurajTe31PjHCzRMszdUk7X8d6Za9t1R9UsQLHbL0Wjcqr
	6xfQCmeH4oI98PISE8caNFsUVBu2tbjtuV3VmBPQwkCc7+erHQMYP1hQ+oXCxw==
Date: Fri, 11 Dec 2026 11:25:14 +0100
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Message-ID: <axvPioWbQKv9OPPF@duo.ucw.cz>
References: <20261210134023.226654407@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="1HJtuVhNMPCO08ck"
Content-Disposition: inline
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--1HJtuVhNMPCO08ck
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems with 7.3 here. Other kernels
have problems, as I and others are reporting.

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-7.3.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel


--1HJtuVhNMPCO08ck
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxvPigAKCRAw5/Bqldv6
8qldAJ9V0wIGdSO2BcHAzws0jmEVPJk84wCcCoui7qru4/860JQzegj69pS6X84=
=e5G0
-----END PGP SIGNATURE-----

--1HJtuVhNMPCO08ck--
