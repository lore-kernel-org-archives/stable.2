Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505156;
	b=IWwCOTNHkXAnLfmK7ndtdPP7OsS/E6CL6SZDwGJ7LMYhzp1hnqdOufSUPf42//FOAO/G
	 pISfwbp/348oqXfEech2QSa0yYEVdBrc5y6rsLqhB0rJcQtgcWYTc5qDTnFVOfLDQJBX2
	 XYHoniX1G6QqRF+xYgfEr842U+Fbj4NE0UiOhR8RBq6wMZVbuOo/GUkqe7N6Pi1GDCM/f
	 bwOaQRTXeRpGdZjFWElZXsnnzy2a1r8OJ380ICOcfNdtmYcX7B8MGHHzuvBdPJAG8iOuy
	 sOC20+qQPkfif7rYc1HUqZbRgoPiqSu6OwVpcHGkBllatuZH80zI/8atFB7QhGTIhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505156;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Gjy8YjQyQpCt2lQ1I9vufd/2pOP0Hc1JFDyeAT3k1Kg=;
	b=aOlagkvwrppvfwkdI42MxnELezfWb0hqpJzhpj5n2P5+IbJ4gxYI6AEYIaQRSO24yC5+
	 oh8vp1Icctwl32vnNEoX0OV89DBq7gFcq2fUscpPD0vVk7jmM8AjTcx2WwBeSdl1vctCG
	 ND3sBMAU2ky3nNGPmD9bxM+xGzElt8EiPKso0cQxHbU5p+FsEBJCRWGB6KtV2RtTslR4K
	 VRnI9SOBtp1rEDcVqayudvT9b4GRU0CDEIAQE/xkTKmnFwSraUrl7wiJJHNTbRwOu0hMv
	 xZNvLFLD6LPIjhkUvcth0v07+KlTOK/ypqT5NN2TZkp3Wel15q43uvKZC+ouPUJr2og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=TDyuwwRY;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0918606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=TDyuwwRY
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id e5TDx0uegVK9Ue9CdxC08J; Thu, 17 Dec 2026 10:59:15 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e9CcxIiYo2M28e9CcxHBkN; Thu, 17 Dec 2026 10:59:15 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b23c083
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
	bh=Gjy8YjQyQpCt2lQ1I9vufd/2pOP0Hc1JFDyeAT3k1Kg=; b=TDyuwwRYFfAWAjgZN2HKR0VLAC
	gYsQTOdAvJtbhxEDAAr8EWrbUAggis1a1mEB761JGOI4fp5MqBwGAQI0ykKShpHEpKeE5UfRRm/kc
	W1UXjCle8G425oi8LwhJFBlpuyAv+Xdx2TVaZso3W3kk2h6x8PnBhLvWBoBoprzTRm58FutKPy953
	E+hjcnr4+75BmiV5BcppptHW1EeOBZcJUn79avx1BFXRAb/NvD3Yr0rW4Mqn09UmOpNwd+xIEfnD/
	9Ma/KNZIsqDx4SBpfRHxDv4GGRO15TdJoTlTlbPHh+ZZ/MRD5o4JpJshE0PGhpTuuj9xs2pPqLLGv
	NoOcfmXQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:43208 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe9Cb-00000002lIp-3N2Q;
	Thu, 17 Dec 2026 03:59:13 -0700
Message-ID: <553153fb-222e-4547-8e98-42fb0da6ac70@w6rz.net>
Date: Thu, 17 Dec 2026 02:59:12 -0800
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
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
X-Exim-ID: 1xe9Cb-00000002lIp-3N2Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:43208
X-Source-Auth: re@w6rz.net
X-Email-Count: 59
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMYSCRCCoUyy5NFsJFL5ODrB9TwOonzyih076nxs7VvoG9IgHC/9ulloAc2t9osYSpeVJU1D5SsigBxnhQt2sXBzJnvDWmL3rCwWkuFjNbB1bGF3Bt9V
 Pd0IKfvtriArEJQvTg0H7iZ8GP1mJWj9uxw1rgXQlTBMCVlRVwnjEdroVs80ps0k9lOcM7pUQGAYXQ==

On 12/16/26 06:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

