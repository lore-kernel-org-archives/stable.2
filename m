Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471584;
	b=DKjF+jU7mno1ABY/nREsV9NC1gxgVqRiW1yf4jyFoJWHIG9HEKUpnFyyFhlhv5mOR1PS
	 smQPjcBBp8BBlqH8BVoFh7+fTAIsLUhhC4shBzvVxhRI2xTqrqSaTx7wKMSpAApyg2I89
	 i+tcYztMmMaEsl/Ze9sPQcK4EKRU6FBGLbMDVjuJLCNXnJqAYzx7Beme5vI4C4bIFJddD
	 F/R8RqCJ8ycbOxKmQ0mjQxdFvRlJVD1d66pjh54dAyGYfe2A5pixl+etGLklKO3Sbm/nW
	 4NQe+0//gFHWe7ndO7/z36DyAGq5ueFOxZuTx2EOrZfn3mHyJ6Hyv+OoZPJ+t3/CMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471584;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=CFDhUuIKmmTJjEgXqGYTg5WKAYsUbTCLVGudud6YcGY=;
	b=2DL5KqE1oFkA5pxIcwY2xavFck3+sZMzuF4jl2byuREcKSIdVLwp4UybPwwC1EM6kEhC
	 peDJTNB7eBV8qRBnOtw2la8ZCafsgfqVG+culnS5XNeQGd7DlXC9+QaYXUptTGluPy4SP
	 8S1q7JB3zON+n419s7ggloWCBOnUFwOTgfNZowjYQrjm8hLIQlrfay7T/QYzGoGbNTeAI
	 gFL1qoI/xWpSTbmN8NKnmCyCtNdY0FMPwZNRNCUYn4aRcfKA4v3lVJKnprMpIgFQXSUMX
	 EntCPlIgGseZHIClZFxZg8uBy0BsygxCxsJj/uVKoBS+bGO8OhzIdaOhGQlf8ZKhKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=avRtVxfu;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68668606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68668606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=avRtVxfu
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id ZbJyxFiSOyb4YZoK7xYMAW; Sat, 05 Dec 2026 11:53:03 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoK6xua2Cl0cZZoK6xI8yj; Sat, 05 Dec 2026 11:53:02 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b13fb1e
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=49j0FZ7RFL9ueZfULrUA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=CFDhUuIKmmTJjEgXqGYTg5WKAYsUbTCLVGudud6YcGY=; b=avRtVxfuXJEAaq1YwUN2mn7UPH
	LGYdu6OPUm9BL7X1lV0oVYS5+xFZzSUVDzV5qBDFqHsG+htqZmXr9JOc8Ju8TuPW9IVADy8/XkZm5
	aLCZvCCyGDwzef55KqLhfV8kR2RUFmOjFIIT8fUaztSW6xc7bf1zQEEER0uJlWIUHF2QTc7i0KUTN
	GzYSlTTvB3TB8Qcg6kbYQoqqjs93QOWzcc8eT5hy89vKPoQNjBp6o6g63YClb1sOOHLmrEP2aHUMa
	nc/OetOmKK2Xy3lSssCgMxFxj3yNHqKNn+59ubjhCHlH5gb6sptCEqnjXUenrtyCBPRi2xFWoXsFz
	ZVY/EWfg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:59996 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoK5-00000000ioQ-2W5y;
	Sat, 05 Dec 2026 04:53:01 -0700
Message-ID: <2cc4535d-319b-46e3-82cc-8b7d7a660a91@w6rz.net>
Date: Sat, 5 Dec 2026 03:52:59 -0800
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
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
X-Exim-ID: 1xZoK5-00000000ioQ-2W5y
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:59996
X-Source-Auth: re@w6rz.net
X-Email-Count: 59
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP35Orz3IdrUOnSrzVZ49T7mhd7cQoJX513/wY4ErgfH5oYJyHGuBtxd/GkBDhJ+GJZXegPRP0o56y2WEVCBUWWpAstjmTRyBcRdz8OsrK0bxV6kfCZc
 XRonq+ehcYn4yiNqw8/69zRmRZJuRcXIa49kr80rQgFhzMuY3W6UamoYjC/q2M9NDm/IJvuZW4+Mcw==

On 12/4/26 02:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

