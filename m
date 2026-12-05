Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455698;
	b=fRxH0B/+jE+UFn+UwvUPMI2HXGx9nuiO5+qz1joGZd2Zi9mmxtxWNduxfhkxdWdDZf2s
	 yHWNTecFNmRJjJ9sDrlHhKjTrrLaKpsnS144cUjJgUsZGiaPJReb3Vq01Mv5mq5li9RoV
	 vvSs4xHW0OPXaHj/SSg+rgBa9VXclyEfZfgAvY/1D5Bug1Q4TK0zf6yyAd8MY+vqL3he+
	 iKmE0gw08wkq33j9RPM/i2n3HGfqZU8jkW8PlyW11rMuapsnVeBY0vIvLLHWUMZShEK//
	 o1/wbac3rnGjLKJk9Jz/VGmV6TKtlM7EeYKXqQ9l8awx2avCFvamuXyKHVZIuyBgduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455698;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-META:X-MBO-RS-ID;
	bh=yViZEchYWMJotyUnyxL5G6dVHyHXlhfQvcFKInb5td0=;
	b=4DwG1/PmklBpyHyzS5NT5oFzjK+E3Zk/6NBzPz8D5X6pMMvoc94v9hoPHJFo02vZ5632
	 1QT/yz7dEB7YSv3mqWEKdOcnxzLrHZ+LK2kXS/qv8q+4vGvBMexEoEeprkhfOnE8ifQna
	 7aAZ0EkpNyfJsTEZwD6bOmiYtTXkSD0CozYMaP9vDoaZMtHVHVNyTjEW3zHDmCTmamfsN
	 NiyhqCuGOutShqVoVYRBxFu/h1nqHHms7Qs7ztB2irHmeEOVYbkALsSk2ZF6ywz+/i+if
	 cnitUt+H4bJYudRspV4KYuFQKoneGCu/oFHir3jpAKHoOYq7JT7Be16GELgUkmjbKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SmnvOI1b;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F41E606A322;
	Sat,  5 Dec 2026 07:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F41E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SmnvOI1b
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jhKhm2W90zMlMg;
	Sat, 05 Dec 2026 08:28:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796455688;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yViZEchYWMJotyUnyxL5G6dVHyHXlhfQvcFKInb5td0=;
	b=SmnvOI1bWBrhIVpUNf2Z0+DFsRZrk489L9vRZVzZDwtkKNhXp2vfHXnPgIdSpW2hG4okXs
	xoGGdJfn42r9U9HX7jjlQ1gcC9sZo/pw7xc26Ti1C5D4enQZmkZHS0qDhSvpXPJB6ZXzuO
	3I82DwsRjlG37RqoCILge0M1ESCiO+HChOKBsZ+o6jId//D8rvgahLFYfADT9/mKW+1J9H
	Bw+PSt3x3dkLJJM6fmRJCBkbvgg5GaEyNnkSkMGVN4cR0Z8Ihd/iFQKrdD5CL0olAh7Jw2
	TSdsja7q4dy7lmBRENK/s8leSk7oUNMNki/skE4PIGqqPTmgkq0ZT3KhWzPfxw==
Date: Sat, 5 Dec 2026 08:28:06 +0100
From: Benjamin Boortz <bennib@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <axO89br0gpCibqcZ@bb-82jq>
References: <20261204100635.034361255@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
X-MBO-RS-META: sgmoibw6gs7tt4e1nfkrsn46bdot168z
X-MBO-RS-ID: 04055dd814124bb5d97

On Fri, Dec 04, 2026 at 06:57:44PM +0900, Greg Kroah-Hartman wrote:

>This is the start of the stable review cycle for the 7.3.8 release.
>There are 742 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Build and boot tested with QEMU for x86_64, i386, arm64, and riscv
across multiple configurations, and boots on AMD Ryzen 7 5800H.
No regressions observed.

Tested-by: Benjamin Boortz <bennib@mailbox.org>
