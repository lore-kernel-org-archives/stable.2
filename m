Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505519;
	b=pVWIbK+cL3WczBUtvfHLQhk0KuoCJZrS3vV5Mnw7LynIJ5QuInArPQ1EeIt/jCPiM06c
	 H4WCVuNSLLVKCYJ8d9XTn55YFnUuDDdOFR7WC5KxOh3g+XUtKhXJmcAx17FDFCg/djEpM
	 zL9LlnuQdHsIiJzSouqw667BB7d9H0fcCZ/68+JQMXRZ4fVGr9h9dUilzB5tz0Z1iBrtk
	 +mcgCIA+/jlsIY1H0KziXhii3fILd0/Fr4Oay8Mt13WZP++fHgvOJ97ujU+0W9zYUUl1Z
	 FWCkDVd6GcGATBr/smNpubDUZrDxy/+lWt94lrLwHfU6kC/ltCiEKfvuoFARuYIaqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505519;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=/9P9TOXvLwo9ptMwx/1ZcR7rfLmHIej5z/Ncp0mpib0=;
	b=WB090ZmqCCFodXTI0KI4c/R96r2wXdSFkp3mFH7l9w7pfEapl8N7fgGABiH6HYdtLWJg
	 z98HrGLeIDgesgyq0PMLab2IGLo+J5UTtzv1simxBSGTg+13rgnAZ1URu8H/Vr5RRvSwc
	 56BCsvpL17Zlg9GyuYJd5/bFJUvtuZw3MVVyFMJtHRNT8O+8d/iUTyC1CWiNAvaaHapRH
	 FSQbJcTrYAlpYpATGasIPXpIskiUl6ejk3kNOG1cFL1o9lRDB+h9bmreDXp2baIR1Nm0+
	 oiMzdhCwaPHYqVUFdeNPswwF4yTr7C5DnV8Uo34ewInf9NHBsI52GYoK+eQOHE7qO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=XLUB6xSH;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A01606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A01606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=XLUB6xSH
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id dqUrxxfLr4vCDe9IUxQKaH; Thu, 17 Dec 2026 11:05:18 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e9ITxzusHxnYNe9IUxeksn; Thu, 17 Dec 2026 11:05:18 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b23c1ee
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
	bh=/9P9TOXvLwo9ptMwx/1ZcR7rfLmHIej5z/Ncp0mpib0=; b=XLUB6xSH+59x6akpJMr6tSgkhh
	gvsHNbp0oxczY81HaUmZ4GnivAru623npr0AqSIJQAvYoGiDepKkbUM0lz9hTghKs51UuhDzqgRo2
	yzssy8G5Vxz6CZUEEka3PqYJ+aaeeQ/iNiqadVs3qM+36WwhREFpY98+THXge/eUi6JMf1zXPOgs9
	oOoyi23LbDkebwwhEMzkCSi5TVdeKYfSGvv49v6s/ELGupx3WNKxNQGSLtzTqnL3M3r+jrojSNNPO
	AGdfBSI1id2W0FnkBVBXgTkIW02W9hWALyHb0aqhMadHLvEvigePXUlZt26ivBO5P1PpThWeRKXmn
	YtGmdOXw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:54620 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe9IT-00000002rdo-0EMH;
	Thu, 17 Dec 2026 04:05:17 -0700
Message-ID: <acd71b54-9a61-4c09-b264-ac1d9f3c21d0@w6rz.net>
Date: Thu, 17 Dec 2026 03:05:15 -0800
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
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
X-Exim-ID: 1xe9IT-00000002rdo-0EMH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:54620
X-Source-Auth: re@w6rz.net
X-Email-Count: 19
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAVSktY17WfwBjjTfgj1q7y6TrZcO9Z7My7jVt2gHeretJdXIHQpUi1J8EcP3FSAiXQ0XF353pzG4mnRJrB/oX7kgPRQQNZjOZ96g+kEGTQLIxRk9CP0
 qcSxZ04vNd8KVIvrob3zzEQOb9gHt2HIz4GScCpszcpsD/cLZ3TgMyDs4n2isCerJC41BfE3gI+3Qg==

On 12/16/26 06:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

