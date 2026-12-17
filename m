Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506380;
	b=PUgR+dflvIDNxk2xIeiEpe0xeqJQOZnc03Up1RSqwOx3tlZrycPGgvlk/2z0hlqibr4+
	 VOPewi5lQXtFDHVFMwVamaeD/dxLedsg3+NYJudK9GC5+GYLeMpliunT3mqYQ/C8aUzJI
	 +a8L2qjnq++UILf4bF73aCp6BBnuaHhlg0EdprxCH6TS811HFedIpytXnK+o/qykfVAnq
	 sh2UbYlOZioRx9PsUcQb159JZCqaDV4BpvI6zWkKxayD2W/OHm+P4Ge41sahbzGTjORb5
	 OiRh7rUGRZ/RvzcBNV8/TflI4vmpKbG61/iUoPT6BoX9z3rIE8mrvCRbBQlqmhDB+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506380;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=H/n5be3gijUkHGfPGzIU0yG7riAEHzr/wJA03ZvqvuY=;
	b=VlB2lbJFFfpbGixkEPs7xtkEuXnFbnKs59anYdUPkCqKYB94wTV3qj5rEfGY388WATiD
	 7pE0GnqCSAeN+4KB6QWXYUB+IE1vWdxKQTnpRiZMbhSK8n6PnfDFpq/aXEp766Mc0/lgf
	 AUeyvWyZGldgISJUxUsL9KxfyDXbOyaEr7IiDPdcoH6G6v0Q6G8lSHXKtmbU+MzA6TFra
	 UcHPQvc0WxKR6gLauVb5gYgkCBiaSYzt1zE1RADTV/J4rKoXx9F+8tmZ8dn1FSWovsnqo
	 Dgm8fIYDb+g7AtUk/MzNEyk2loY34JFpke7cQYSYCwg/BuxQZqpTemFB4hjL2EEjvDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMY3QHA2;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7B0606A329;
	Thu, 17 Dec 2026 11:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NMY3QHA2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797506370; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=H/n5be3gijUkHGfPGzIU0yG7riAEHzr/wJA03ZvqvuY=;
	b=NMY3QHA2Ks5WSghtOqcBeJ1rtxqkePjB7d8FFKwyssRx00gpbOqxVFh/A0Dnmwu6HFwhGhiJ6GXiO0NqRXnY6yMixQFRKqZzvHrSdxmgJva/M25kEY68+PgPgsgEqGG79P8jStmoMzdF6kqL9m8AjtrgHEBI4di5eaEenC/Z3dM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XHbW4eQ_1797506368;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XHbW4eQ_1797506368 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 19:19:29 +0800
Date: Thu, 17 Dec 2026 19:19:28 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org, akpm@linux-foundation.org,
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
	lkft-triage@lists.linaro.org, pavel@nabladev.com,
	jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Message-ID: <ayPFQJdvZYONwxI9@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261216145253.832805489@linuxfoundation.org>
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
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>

On 2026-12-16 15:42:56, Greg Kroah-Hartman wrote:
>This is the start of the stable review cycle for the 6.6.166 release.
>There are 631 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Per-commit build and boot tests ran on x86 and ARM platforms; all checks
passed with no regressions found.

Tested-by: Dust Li <dust.li@linux.alibaba.com>

Best regards,
Dust

