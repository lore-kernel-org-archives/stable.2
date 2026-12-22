Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930766;
	b=1n84jqIfmE95Ll4QqRkTkc2+7BCsVwngR/SQcBE2GPORjwX0oAa+aa9HQ3xd4v29T7q3
	 4L+FD23NXmxnAxrH/Arw6eBLktUFhcbgZ9FB8M/xqqrA6BIDjHYuEMBierzrSHiz6pRK0
	 M/+BkoNckbgNEtbNgKZ/Kvaq3fcTcIXsoY1vBb9bgwu0s5SqOrrNj7xet/VqcnO70b5yM
	 3WgMvyK6ykMhBemdzglQbwjdqmB8+9mTUIjD/eTof9lVdnegV5V0fFOgH7wsmyqhv28Jp
	 1Q5a83PY08On+Mas2x2jpgfMg4qdxGNTg6t44IMGtHzntw+eouI7leJMYFMCZrDe2/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930766;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=X5trllQQagvuB5ZRZrE967Yx1Pdq6owGAWWHHLh++wI=;
	b=3N0PWuBIKNoCa9IZ6NmgLS7wtozpPV1GOGuRj4wm6i0L5frweDs7MPLEnjzlJhjfZ6H6
	 B8BJ+76QQjxa8HdoitTP+jYdoom2zTMFVQ2bDSby/3JpvUd08BsnSh72PgXLp1FHtXYSL
	 wymLVXyFbY1taTeX5qPGufbIryZOBeknIPGuXoyaEvxDMJAQu4RM9zB/GP/7dGfSLSd7M
	 vi8jYlGBfywb6hKsmEY0bhkhcp29VcyoHk3c5mou8URnAeKsGeg/9xPJMfj2y4LMRUQy3
	 6S60dLhbXPGICS/SAkQCBIFPsQLvdrPpWCO1EOjpA1MO6+12jiHa+YhtidiRExRT5tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=EhsxKL1W;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67E6606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=EhsxKL1W
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id fuRpxSQp84vCDfvvDx4nOc; Tue, 22 Dec 2026 09:12:39 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id fvvCxP6Jx2M28fvvDxudLv; Tue, 22 Dec 2026 09:12:39 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b2a3f07
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=5d8ouf6VY2zo9kNVMBcA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=X5trllQQagvuB5ZRZrE967Yx1Pdq6owGAWWHHLh++wI=; b=EhsxKL1WRO9PJnEynPmA1lMdLz
	28DdrKZv/7HR8bTuzCcRlx2fjfTslYuE5mJ0gTiPN4BHVv05rELb5Sm7aNyDM4hnNDjP7uM2yYIaA
	WK6nshTa3kQhnA/JgD/wv8fox70LXVvND9XNBceQ+5VhpqlQ9y3k7WtSmmJ+uLR76YcyFZOfwnJ+E
	Nv9y/XayaiCrk0Vy5Ow7HvboAzy9NadNB6YNHeRDL/X9YAvTiD/1b2MatlOflh0WsA0oeFG4oA3WM
	CPyXTosVJn9qVB9594Jf/PavUWKcW22BH5Kd6GSe+CDG+wHoGCG0ht1qsHhbfWd5JXsncaO9JRE+3
	w5rUbW4Q==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:44902 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xfvvC-000000000Bh-0kwP;
	Tue, 22 Dec 2026 02:12:38 -0700
Message-ID: <dc6d6aa5-ede5-4482-befb-7b1dc0cbb97b@w6rz.net>
Date: Tue, 22 Dec 2026 01:12:36 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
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
X-Exim-ID: 1xfvvC-000000000Bh-0kwP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:44902
X-Source-Auth: re@w6rz.net
X-Email-Count: 39
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPk45t+xrs8tOP1v5UymwudUOA4fvyPLXh45qhpUnicvFVKzrFgGvvvceq6zFplVEmF7zCElPaqmj//P8/opuIzhs1/z0vEtGGwBxY/8oJI8iv+GmU4U
 9PAfVIido8GzBFpzrmcKiuszB02Dp9NmACPfEIF1qbpC6VLTIhwWM607mtIwGKcEqPGEXkH91NQ03A==

On 12/21/26 07:49, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

