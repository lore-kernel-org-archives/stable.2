Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.227.220.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443415;
	b=qYL2F7JnNTgpNNX7zBCqdVsOw+tSmf1dFehn1Sx/pvBAHpWYUh0rupTSPPMB9jnYpLoq
	 Kd5ruizfg3Xh8MxDEAcNMJX52dBaWicEXoZcdhgwRrNEj4I/Q/HfQE2DFYWNrfZJXIbEg
	 RDe65tvDVmS7SURjhIH1VJ5GNvOUub4wg4oZ2uqr4FZmul1Evx4eJQFX3TP8lzAs43jgk
	 mYTn8O5/AInZNwU8pQGqzYTL17vLPmoXW8eTBnqhDFDY0ttaO+x5psEZLFa+XpJiegx1c
	 IKK41yamtzEWiZR2N7RxUJGNcmThlIB5hmhxvWhjhRTaVbk3wZW+m1WmjHfbnzprcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443415;
	h=DMARC-Filter:Date:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pARdHlffuCITVL22+xC+l+p0uZOoVsaA9EjUQHzMXUw=;
	b=NKUOO7YfY+9pHFRNKhlFXi6Y2WD2iatC/JvyDKEyWs0610YpQbLPXRHFfuLu5FmCWraq
	 5OeRGXDgADyzPiZAcPDCVl3B26tY+EH9szStIWVtdjOO397PPHvlBsRuIvkWGJm5ISVdZ
	 37BmTdPi/sqXDG2HchDJ7Cb3oAR0foHdKCGL0X5Dx8fvmmTcslHnQpb/32iCjsoAWUPte
	 ctlL8M0wKKaoXOkFG3UoPayt7BsL8nYpvSvZRUXgnBVw9pRONEFCwTLfadss7BcsZ4V0g
	 RdO4B3PkoUfr3okycrGmDvauFk+Ev6HUxl1UtfISS2+xTrgMmYpPZQi6CuWV56prWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mareichelt.com;
	spf=pass smtp.mailfrom=mareichelt.com;
	dkim=pass header.d=mareichelt.com header.i=@mareichelt.com header.a=rsa-sha256 header.s=202107 header.b=Pj4c6Y99;
	arc=none smtp.remote-ip=91.227.220.155
Received: from mail.antaris-organics.com (mail.antaris-organics.com [91.227.220.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B239606A324;
	Wed, 16 Dec 2026 17:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B239606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mareichelt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mareichelt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mareichelt.com header.i=@mareichelt.com header.a=rsa-sha256 header.s=202107 header.b=Pj4c6Y99
Date: Wed, 16 Dec 2026 18:50:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mareichelt.com;
	s=202107; t=1797443407;
	bh=pARdHlffuCITVL22+xC+l+p0uZOoVsaA9EjUQHzMXUw=;
	h=Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:date:
	 author:from:to:subject:message-id:in-reply-to:references:
	 mail-followup-to:openpgp:mime-version:content-type:
	 content-transfer-encoding:author:from:subject:date:to:cc:
	 resent-author:resent-date:resent-from:resent-sender:resent-to:
	 resent-cc:resent-reply-to:resent-message-id:in-reply-to:references:
	 mime-version:content-type:content-transfer-encoding:
	 content-disposition:content-id:content-description:message-id:
	 mail-followup-to:openpgp;
	b=Pj4c6Y99HMEF2lJ2YL5owGW47XCVqY7gYIjMmmHSv7DsKA3oVnNn+UDyuC2AivtdZ
	 Z1L8S8EpooyHtVEq8xUJL1tjJ6EHKz1VpQNjoO47R2jMyk7HAiEO5/N/vtNv2O/uI/
	 p5E1o8HNsfZCKMqQaLvs+HekaeQDaj+Rp2IcYqGvPejX/oY7+ietBwX3uZ70FRl1uX
	 fuczDWR9gJT+x8naO7kBlebSjQnLRnlvGshw2Jl7vmluWPUCSM+p+GKyZIeJdX5ZAS
	 8wgBpUa6gbpUcIOOHqv/418t1fp4PQ19gUcDt9vLc3e156auMvhBEZJcYNkqoxO064
	 Nzkuszr7ihLrQ==
From: Markus Reichelt <lkt+2023@mareichelt.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <20261216175006.GD2942@pc21.mareichelt.com>
Mail-Followup-To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>

* Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.

7.3.10-rc1 compiles on x86_64 (Xeon E5-1620 v2, Slackware64-15.0) with my
custom config, boots and runs on x86_64 (AMD Ryzen 5 7520U, Slackware64
-current). No regressions observed during boot & my custom tests.

Tested-by: Markus Reichelt <lkt+2023@mareichelt.com>
