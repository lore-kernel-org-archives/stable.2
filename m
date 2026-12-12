Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061648;
	b=r/LWawf8A6bv1n/0AH2akE4Zm5jsiN0nkqjo8rBBTge/5d+pNMwbkAewCthsuf3Icsa3
	 b9wvXNEQOXl1qUs77ncRu3E0ldopPoFMkpqN1tJK9+2n9wAbcPM54IvMoHIiojkL9RDMJ
	 UEypZ/pirsaLSMd46UincewidSL5orEtPpVfjaFHm4HJZX5PpQtw/1P7Wn7pRxSmSVq98
	 av4MH3JrroHNQR8tr/Pc8GQOudmk+0fVO60857Tm7S/LhO5mvYThQcD1apS3Cs5IUASVN
	 pyDhG02AUtgQe96/Vw5PZD8UD+J11piaODLux+U9zshPDHbw5RusGnpBy8CAn0QaMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061648;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=BqcczOi1QNTdNUyI6x0+8xnmeV7EYirV+G9t2/KJG2o=;
	b=kNX4KaE13LX1hP6FOWIpXQ3uUZQu51EORsW3LEOzMHOQfISQMZGlxyZb6NTdEbEkRIu5
	 22dKnS+eJmx1jBXshRvTIO4hS8ZLgzkOQBoPTOhk8xUAvPbgaKVIDEzTf9v0EcN0vfkQ+
	 2VsGd2zDAJyHALBOcbSg/HRNSsmQRvHNyla+3xfdRfNRNfVNs3XSgLH2ez1zccy9Wm9JR
	 GeTChaXtdemvExPjjfYI6AKgitawc9UtLlwPeYkd1QkH0ynnOQsp9YsnhI2Vs/OAL04QZ
	 9vFhe71dnTGw3DfgbPP1utby0IsyjZPajWy6z6XYrQCHULOFZcaL4PpwxLZPMEhCZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=mJnPch7v;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D96606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D96606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=mJnPch7v
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id c2OnxteGAAR1icHpHxBVbW; Sat, 12 Dec 2026 07:47:27 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHpGxocoN2M28cHpHxpaJU; Sat, 12 Dec 2026 07:47:27 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1cfc0f
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=MomSJ2ZMoP9_CxAJbQwA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=BqcczOi1QNTdNUyI6x0+8xnmeV7EYirV+G9t2/KJG2o=; b=mJnPch7vanPLMbTA488bOzQOW/
	QzgPoXlgMymg2HNGj/EB1Pm/zU2kZSKMFygs/yw3lJQtxeRYhdAIc3CySCxRszjRV3p6+pDff8gYw
	JetjzE15qem66U7QTh4/Xwh7X5grirrhwpeZAg70GCZr8GYFV1Qd/HZHP0ywr92MZnOzf93HIGDf3
	U1/QCemkF2Xjsm7LJiiBFzIAITGXF02RpG1ME7qogAz7JYYPKqMFMa1b8xDb6dBm6RwGzU8AFR/HE
	34gecIZclq96RseniviJbZFkIByClit3cmrS4wpcrzcwZI/eTpATne+gUlmratf/pPepPRuW+ukMl
	XDbM30yA==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:40318 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHpG-00000003jHM-0sKH;
	Sat, 12 Dec 2026 00:47:26 -0700
Message-ID: <2064721e-d5a8-41d7-a87b-824e768fa15c@w6rz.net>
Date: Fri, 11 Dec 2026 23:47:24 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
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
X-Exim-ID: 1xcHpG-00000003jHM-0sKH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:40318
X-Source-Auth: re@w6rz.net
X-Email-Count: 79
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNW2B6H6p3RBQ+Q5SDiUPZuZ7n81J+RpW5fC5doVF6EE+hRGNgxf0OBDVnMdISZGK7r0eUD2NsvnDbSK0maXP7OtMIoyZ83ic6TYHGUgxL8i/IZqh0ey
 gzfoCkhnQ/K44Hde4odjM269sBIN+ZKM2+FxRA6dhVjLGodYQvofFuvk7WUQC2k6k323NUQoO7FEbQ==

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

