Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024596;
	b=LuBZ62zolrHwUM6PJH60EgcchhdwyGFjiMeq0cji3/lcCVCvUaSjGRaBhqa8DBdz/5z6
	 0qMDWbWeoZqpiOQTfvHaQLqAJ3QkoqU5tyPv+CyX3rPjcoj5CKdeAKtk1fjL7yWWv67Ut
	 qseXhBtxuMpQDMeoHjwKOVo21qa2XdYJPm7JC3l/3te3qlT/7D2bxKcgOpbx5dzSHgnvO
	 2WlMwxhtk/RHKGbUfNhX/bIbQyak19cGS+mYbeTME3X7ja6XL2ZU5oSZNpMuVxsc8Pi2/
	 gkF2euUsIw0k0/sfXryzm+mGkuI7eZI+aRg5/v7Wfps1GYtjTRHmObY9mHYH1YbICJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024596;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=G6tRcjAjsCD0iYAGqCZv9wXyRlQOdHRhYt1uZ1IsFuw=;
	b=r9INbLLXEMU8gKnWSSnfk8y5HPiBMeft0jZeh41iXPi+eKsS9DhAqzkU2QmLlx1NGFtQ
	 1ZAlP3asi2vzWX7tSlWp3vjH7LWeMF3i5LrYewNW58QcPIe3oVkAEq2F1J+E0VclJuk0S
	 CElLwaKeewRAijUAMlws4qQxql3Lt11kTVYL0o8zgaGbn8chXs/d8MwmzcXPK6B9Kq76G
	 0DsvJeOtt7GUcXWWnfM7jUkQDqJ12qxGJuDQtvbZcT6Fb+2Fp5PO1xfR27bybaUjWCa1G
	 mdUkrAji8FVT32RlsyX6XcUwzVm/e2hbOfr8UOowa6uer/o9LSnXYV3FZhqI6NlUW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=cBnu1Wxa;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D007606A31A;
	Fri, 11 Dec 2026 21:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D007606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=cBnu1Wxa
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 14611102794;
	Fri, 11 Dec 2026 22:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797024588;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=G6tRcjAjsCD0iYAGqCZv9wXyRlQOdHRhYt1uZ1IsFuw=;
	b=cBnu1WxalIeYT8DaV83l7aN6dWmC6zIlNfKHfEU0ytcww24FfZgJCK2xywCJCPunVBjkM3
	Q2DryeQsmfI1wTpndDoHAcJi9rS2B7ZWprqDh8GgK/EWnsUeiFgY6Z7lFxx0g+bRye+RBy
	BI2cUlJmtWeYW3QDpRel3B1AIJfTnlrmFnfBW04GwSszM+MS3gee9UNylhI5+1r/lw3AKD
	bVkgfDthcr5z4ZF/aIKi96k+0klLH6Ik0VMfheXifF/KzGDEo/JZz3ryN83g8E6O+PIye7
	md0cmUNYsLvdH0DP/v3g6jRxCZ7zslaS9djzdaVz4COgvdypsT/5ZkuHFHDJhA==
Date: Fri, 11 Dec 2026 22:29:43 +0100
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Message-ID: <axxrR96qjypQtr3U@duo.ucw.cz>
References: <20261211105158.476393655@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="ZeXn+S6yiJyWC7xx"
Content-Disposition: inline
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--ZeXn+S6yiJyWC7xx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.6.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--ZeXn+S6yiJyWC7xx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxxrRwAKCRAw5/Bqldv6
8mNtAKChnfBBrEHJ5FJrLSS1dRR1RQmOmACeI9Qk5zvWwdtCK/quDhtRaVTtsec=
=vURO
-----END PGP SIGNATURE-----

--ZeXn+S6yiJyWC7xx--
