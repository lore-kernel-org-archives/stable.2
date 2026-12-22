Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961959;
	b=BBlkxrL5lVA15h3IJI5T9fXpLAHNn9Rny9oaPmAoAhIbTtUZtGKKNNFRGKB/D4QJzEDL
	 zMxBtN9x0E05AAaLJ0lM80AV2uKeJriY6RxlhLNRFsiX2Zilue/j2ejhBWNvukg5EV/Do
	 gCejUWlKWZcDsVRAERGI31BW6e22yS1mJN+DeqdHjKrYB+Viecj9txNrti99uZWDHUS5e
	 AeRn8kZfGDFnR8vkwJ6aCDFDlYQVyODx2ZXzcgDP3byDf5YN2M9ueZTz4HQ4KLFgqy9Xr
	 K+ICRTKh2DH9yqQpMkM6hZqVv/Qu6MU7LJtAdqBfCFm+VsSWqUVqozrymy0UXEG0tWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961959;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EdqFzGfezsAl+EKDCOgoxl3BDBQMeJcwq4XK54UqVgY=;
	b=xbvjyMCB9UiOOgUaNpPECsQT9HosqsuK1F5Y4IetXe5YggqHgsujjOPschqALUB0s5z3
	 WEqw+su/WUSaqU49STv/l9Uri2dTCEEqHPQfTPVeGIctufE1ohrW+5D9votTupnEDNO3M
	 L5KcRovb5D3RTud0HGZPnU664f4u29ReMlfFIOyQWYj4uSJjU5MYn7UJ/gLDoV4c1ggbm
	 bhrnRwWojrgkmbOuuPqMN1TxnRKz/V1yT87cAo/c4JnKnScAHsImHIZ02x5XWe9RT7+mr
	 1hAMtKNW5NPmT3KOdwHfBGXJUKxbYw0Q8UefDmDFoj32t9w+XWAMOsSOoMdKwydjyPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxtx.org;
	spf=pass smtp.mailfrom=linuxtx.org;
	dkim=pass header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=JB4RQ4Ay;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C824606A31A;
	Tue, 22 Dec 2026 17:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C824606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxtx.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linuxtx.org header.i=@linuxtx.org header.a=rsa-sha256 header.s=protonmail header.b=JB4RQ4Ay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxtx.org;
	s=protonmail; t=1797961954; x=1798221154;
	bh=EdqFzGfezsAl+EKDCOgoxl3BDBQMeJcwq4XK54UqVgY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JB4RQ4AymULxKuh3vw5v4zbGCa4lOTz076rc/DIKPJ3MQ8sdvbVfGeJeTDSg7yeAP
	 3Kyx8pIOClz6jJB4xTC7YjvBodVKox4Uk+Dk1mOSgP7WDHGX9kHGhpc6QQ2EYgDHQO
	 DUsdrVyJN5kbpKee7cBtb/d8qyGFbLeeA54jGalkHkU6QR90WVDy7VnM4lmrFrnXcw
	 L4ITUbamww0fiKRBFkoUoFfuWYCD6HEzmmgwedFQ7bnacvcUNLlkRqgWtElUMIzQ5t
	 OWG+kb93t9GjI1tSJU/JkQtvI3+BhkAcDJ2SseydeGlxUCqOIE508ee3JhTlaesatm
	 c2JKsuKJcQTsA==
Date: Tue, 22 Dec 2026 17:52:27 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Justin Forbes <jmforbes@linuxtx.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <ayq40LO-HsQmePFL@fedora64.linuxtx.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
Feedback-ID: 225434474:user:proton
X-Pm-Message-ID: d0fbe19c34d00bad88a903e8c0d60dac67bd7d58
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

On Mon, Dec 21, 2026 at 04:48:20PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>=20
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>=20
> The whole patch series can be found in one patch at:
> =09https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.1=
1-rc1.gz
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

