Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941140;
	b=OgLxK22LeU2KAp3l0RqfQGuq76eSfAeBOf2JFQbcLOkbihQhqR7917JPAEmKBBt3I6OO
	 +ABmlzTHo8EAksq9+8oFtP5V6CpvtfDtNBdm/6hdkF2F78OetH9N+54Lc/SADWO2YhgZT
	 o4uEEGshUxKh1ZX07zql8hJ4irotbyeCXCbY9EDh4phqLVj8bcv8q0QRjudKGAVwSmE3p
	 oQYQwiBLG7+8Xa2qF1AqpirKwOUwxJlSLdjP0PjWYWnp3ZSTY2JP2EXqSDmDAcwecRxk/
	 DmxKShC55JdAKMFxXv4DmNON81vTDSVnzu4go0oAdDHtYwGIL4aAcBH6GDLPqXSfe/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941140;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fYKKp16E3J81/eMpQhGtepIb/R7q90qEdUuhfd2XK8I=;
	b=Bu/jzi5Uax96nubv+uWWmqfGw24q5RNCOV3BIOSQMMxgl38uWhy9MgJn2hcmuUwabgXk
	 ymSYvNI5Ew303Z7ofT/PaQN60BLEjy+pS9t9Gthp2vw2heb/a3Y+ocPqGclBRUXF11K/4
	 NSSk+KIUE/mMjah1Qq/0uYT8ZqBnWHvtvwTsO03IZ7NLxnynM95eHGRXWzK0jlNVoB2QL
	 hGKfi7cGZDLKHntCFrHT3/Q5UtkZWidgG2i1ar2sIXCfOmttktiBb7KMG1oOQnbrUpz4a
	 C9tgfSfS01zWeZjPO+EOA20E/VTi0NHlfKIVBjRx7Mex46Hx4hBReEHfHKjxQH1K3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxtx.org;
	spf=pass smtp.mailfrom=linuxtx.org;
	dkim=pass header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=p5mAH6gY;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872DE606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=p5mAH6gY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxtx.org;
	s=protonmail; t=1796941135; x=1797200335;
	bh=fYKKp16E3J81/eMpQhGtepIb/R7q90qEdUuhfd2XK8I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=p5mAH6gYloeLjk7nt3pS8uX73JbgMcaF8IEEXq/e+g53KfMlvMv2ug43lq3pO5H5q
	 wO+4naYGBasMZwdHVPFoO486vXUwm0GEQ3MEpjgZHLZaEOV+OaiexELPFofJ8SHYEY
	 1MvfYgyCgfvTM9HmenYePQUNj4IUY8y70cnXdYCOCCSFR0MA36HHuYMTebJBJEyVdF
	 sftMN34pVXdGWU9lE24HM2N3KRXQpfXQjBDx8Piljt37eA38yIqQJ5d16K7YviCE6u
	 WQCaIevY2RLtR0lmXSxL+I0u+WckVLvU0eq1/lL+uWa6p2SXtoWZhzizF2Td3K1XPX
	 532KmGMC9VcnQ==
Date: Thu, 10 Dec 2026 22:18:48 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Justin Forbes <jmforbes@linuxtx.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Message-ID: <axslQAX6Tve_oC2d@fedora64.linuxtx.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
Feedback-ID: 225434474:user:proton
X-Pm-Message-ID: 28ffaf397b1c4f9b5b2cd104f24864e19a459827
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 02:32:27PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>=20
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>=20
> The whole patch series can be found in one patch at:
> =09https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9=
-rc1.gz
> or in the git tree and branch at:
> =09git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.g=
it linux-7.3.y
> and the diffstat can be found below.
>=20
> thanks,
>=20
> greg k-h

Tested rc1 against the Fedora build system (aarch64, ppc64le, s390x,
x86_64), and boot tested x86_64. No regressions noted.

Tested-by: Justin M. Forbes <jforbes@fedoraproject.org>

