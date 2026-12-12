Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060947;
	b=RypeaHZoh+cASs8OFThvh0j9MK8tD/+O3KRe23ahFtM1ovKO6nf64+QkdLWom2jiwJHh
	 Ab/HohjhpLlXP5suAPJm6KNBq7iv/IIqkESOFQXXZUErr9Nox50IzOvJDiK+lt9NjyLk5
	 LQn4tSUQbB+hdmmf4cfDhRcgOGYyO/7W/cxXwJjW7QQ2nc/kUC06PbhJCDFicMpRol6wn
	 vCtLl/QqHyP89KTpt4gBa4NsXcJ8DacbFF+nvUCx8ClueZeIBCh7ZoiLOs8KNPFP8w9/f
	 haJOt2V1mL0DYR7ZjmxNgdu1rjbQxMhV3ONuLE36qK5hhUR9Jgi81GCqqfCk1t03S6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060947;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=;
	b=B2TT1lw2En2iW/4b/iMBE3XBMbff9E5RTQ6krKjkxwx/rmngpLvbNDkA+PxtXTYn34hz
	 Lmrk8hsFue8F4onZKAWmwxoxHeX0o15Y1NFZickk5X7HWsXgVXXcoJAoKtUm6f/hT3fX+
	 gusMs0PXsd5ixAsvXPKDa3oauiKrrM0DpWD3Rp52oXn8kqqgEu0FXRkN8wjyuZG+OnrKT
	 0/6f12cIjYOFqRTOW5Fu+wFz07LIlNHuxzJyfF6S8qpufvv0jdmWcBF8y9v7GGj2a+seM
	 03V1a4XyfeFbhbimg4hFdb8JT76QSIG3FlhwBmi6YWiP37RcBdAK0/yxSbrykm8Tnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72041606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72041606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cH53xcL2K4vCDcHdrxnlja; Sat, 12 Dec 2026 07:35:39 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHdqxcGQDZHbucHdqxNlyu; Sat, 12 Dec 2026 07:35:38 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1cf94a
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=yGsB9uhfIywJpVGAxqkA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=; b=swQ+1vzGtfxTUjO4U70/rE8fXv
	ysTRJpFY0RgnrWHz1Tfgjwd+oryVpPQGJI88NhW+IOwubNOUDO6Nc3Q56PdaovEIbPwVMJyFRiFMH
	9gMbNDps4aeFo0UgOE7lCd8T7Vuv+UdxjBgR2W0Siu1D9wfZwWhAXaiQFFVAtSWjXPbWlP90byVIW
	c5y8RqyQNGK2PZxgcPg4trIYVUAd8ZNUP7ctPdeeFiBBMM7E83Vs1NHFuDZCXKgHEyDywX5vrWHiy
	fwCl6Wc/1fI7VZSlgDbzEmhwaPdzRw0y+brlEw9W10bA0GMVFpqEjmR7LhQ2S053n6AAULrdYGwxE
	Rcq/0vAQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34758 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHdp-00000003c1N-2aiR;
	Sat, 12 Dec 2026 00:35:37 -0700
Message-ID: <b1114e9a-09b5-4512-85ae-133498d87b5e@w6rz.net>
Date: Fri, 11 Dec 2026 23:35:36 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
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
X-Exim-ID: 1xcHdp-00000003c1N-2aiR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34758
X-Source-Auth: re@w6rz.net
X-Email-Count: 39
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBDLhOuiOiK5QejUCoaBa5ZqmMbd7Pd1z26+3ToB4R8tazox89BNHmk4FAxvJBInyU+lrwZG2g9qiQANwISRiyzJLSwnMton+DITGx6KzPMjta7dVBzL
 Ce5TrYgR2FNbDFiur6OfujG5+KLaA7uVjsUifyCwmYNOYVQIRrHuArxktILG9xdSbTd6KlXlaveWGQ==

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

