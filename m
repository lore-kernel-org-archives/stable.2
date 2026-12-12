Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060535;
	b=4gRpvr0qbHR+AZHG9JiMUsWDSI4w3R2krKxrUI95DXsvrsmjSbTpTilR+ToYhpJHk/kl
	 0JT+d8FANJHTwMdY8C0/1fF8EQzj+ryMtRhq+whjR8PVjrKK1VK/JBQKqHpWgQJBTuhi7
	 viQB9UgYjVpPA3JOqmQs1Oo1WHTufbVVUB+iW4rfpVi9xlXg3YRzm17NSbYzwoQohs5gQ
	 BNwMVdgYQNrVQ9eXl43KyLNmcb4izdMXAczN5sJDmxsveP3x++roFfdMFUcBF+5K2kZJq
	 gPtTEfriEmefNQWA+4S6b6jtFh8VGJFX/1E4I/bH+lP/3AZ4pO9x524N18qbUashuQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060535;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=;
	b=eXGq1nqqHJF9kNmK3P9e7A3GEg0cE6CLq0nT1xWippKWn6sVFFr/M9LHPLSicS5khpD8
	 VGEtFj0EbybMMiL7p/RIumF+ATJSiv8rQNTVdU0Y/l8MDcpRQltFlphEBX6SNaPUcyUxI
	 CGwUix3D43DLCYL4jbnoXM3KJPPud3muPNn3bIjjBKYr6lmVoF5HC4bJJljgPX1ypY05Q
	 JUUqidjTSLVbSV2OXWop7nChz1WbWEXsDUoAXLnJkpvU638ygpaa5Ni8VjOwASBVhTb9p
	 pjvaRc6Uh17xFElobYb9l0Rv5u0qx4LXRf898QgTyxY2hWjlHRfIrdt9FhnKuuHnGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AA5606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id c7ikxnxwAX1kwcHXExOAWc; Sat, 12 Dec 2026 07:28:48 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHXDx8CPS4QrncHXDxmpgx; Sat, 12 Dec 2026 07:28:47 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1cf7af
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=dAlHCcq-1QFIFSaXt7MA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=; b=APFfZc1j7Ra+CEodRG4Gf6ip26
	OMme63Mf8AlTIjp0vOOlVWQSceX6YTl/2YCBi6zQKzfObXPzHpFDLPJ/QXgidSAO/67tmOaZRqPZs
	M3EaZcZINqPhBfnEUXaSQYMJKpDtrgi5Q+EIHDkPvG0LfZIuIx04PNTnechTJyKzz7EOEThodITLZ
	M7T0o4BTDfnrPGq3JBiwDleFpyg1+2emFnB0tGKj9jzB84VYwBfBv2gPFnyA+rEEGYVQqiDofEpPS
	90sOU6f+TlVRhi9d6YNzbkow/qfzrEq7GWpjjoyrY3q6iSWFJ7o9MBPqR4Ea50Yf/O684qaic4JxM
	ccWQfuRg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:43884 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHXC-00000003VTg-1D2b;
	Sat, 12 Dec 2026 00:28:46 -0700
Message-ID: <405686b3-a688-4539-826e-bbf483a39feb@w6rz.net>
Date: Fri, 11 Dec 2026 23:28:44 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - box5620.bluehost.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - w6rz.net
X-BWhitelist: no
X-Source-IP: 73.162.206.103
X-Source-L: No
X-Exim-ID: 1xcHXC-00000003VTg-1D2b
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:43884
X-Source-Auth: re@w6rz.net
X-Email-Count: 19
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOfQ7tbWCU+w+gGw5KzV7E/NGcrAlc1R24EriabJyJOWP0tbl80LtVZ86ASf4VxALyHM4pwp2nntGmFKn9Ov23JbNBNhqb95UqH4Ao1UUyee1hdqbovO
 fxQa9TIP4qlbD7G0eTgObBVIx53pmpwpzMyRHSTsTtrDJgwDuvIG+J/FiRYEuuF/Aatd2K+wwr7KBg==

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

