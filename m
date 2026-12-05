Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470840;
	b=M5pWYWaTcnbX6+VeZZ6xZI0OFRAj2FHZIGP1g5+6xkilnYhkDjek56Ef693qQ4PLZE2q
	 O/qKDhmu1Vn3vUKyScxfw8CdvhCHRWCI6Ey9zJ0ou6dfPJyPDOtOOsFPSKwKJX6Kl7yZY
	 1vDoOPB4x46hQMEh/0ujJDrg28CCjaD+LIko1/fvBWhu3PVdiBWokEysLDGTj4kCyQPDF
	 4d+0n2oyJcrt0PkFCssRJ1MjFft1Aaeiw2+RrY5vVxCbnh20/lzzYBoAFtcBM0SLAjH9N
	 6KJwkt+nvKl34xBHkZso1uru4bcq3icaqAOdGrbxyjgnVbSgNNBLmYzkEdyiYWWHmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470840;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=rgeFHcG3Csmghh07DqhGqRKU6slmhoQdbKtDnpnnmcE=;
	b=RryU7OnSlLcCcGi4zAhK+V4GittSZfYGyX8cbRxrKcnfYFeiz3eokOZZ6M3E5IdDQqua
	 w7ix8YDKMXD+PGKnLCS+V/kbAC9zyJBCu4J+DLHkwZ4lGIn9JsBAKpL9/Vomjk0wtZaDG
	 OH7+/1lwzI3brMvIflj04vfxeqybNg6ki5VvqXzmgnkIiAmqDGVhmDOGSGGki6ZPmCtJa
	 C7NkuDWTejcPFcEO9MqD1KbSWPZRUNyYO1ch+X7q/GaCiTX0eR66q+ikEIoJt5xLC09hz
	 vRfX6sfjTJZ3ixs5GQLxyF9jryNlOIUrNhAEplEdCf9JVdUJ/dAP3vH0TBacQbe7/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=t5Swcm5G;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926DD606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=t5Swcm5G
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ZXPMxEdA0yb4YZo86xYJaj; Sat, 05 Dec 2026 11:40:38 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id Zo85xBdJjZHbuZo85xalgr; Sat, 05 Dec 2026 11:40:37 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b13f835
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
	bh=rgeFHcG3Csmghh07DqhGqRKU6slmhoQdbKtDnpnnmcE=; b=t5Swcm5Gg/G1kV6M8Xe9iPd+WF
	4yWQ/jt55OFy0agvjn4oTafO6yBF/vl/zf9/6oqtyt4ASli+czmz2jTHDp7emjfd8fr33CSsG0CkN
	+tAE/SnpZnkI+Z11AewDs0Fw8RvBStn524ntVkvdSBKhWsuu2/eez4hpVt7J//N+MpAlWGZvd7mQ2
	+REVcf9bCtGmzU+SM1HKYXaMte3Vvvs+lvpzshMH5FLSOb6hLzcb/uy28nojYeAyyXaX7F8bH1pIr
	ZrQpA5iYL94TVcR9GK4Ol2QcsaogkPS1MM4lMLo+2Nm8FoRnFWpZGpPVDmJplsRaRX6PiZnca0/rn
	dTii/+kQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:60030 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZo84-00000000bPw-2QNo;
	Sat, 05 Dec 2026 04:40:36 -0700
Message-ID: <c3c3c5da-5d5b-4c62-ab25-8f2f69082934@w6rz.net>
Date: Sat, 5 Dec 2026 03:40:34 -0800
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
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
X-Exim-ID: 1xZo84-00000000bPw-2QNo
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:60030
X-Source-Auth: re@w6rz.net
X-Email-Count: 19
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA3OyDWK20xuYb6ZvQq5+LSqQzbM9peK9Ar55gXFX0TVHLvDEfam5qyxlMjTx0F4sod7Ki9Jmld696qPZaf5XgoK4i8tL6b0sEVI5lFNimBDQISptAam
 EA86xATwRhyv7l6TzCfxDStQ6ZUOpChE3ciL7EgdcZLL9G/oYR6T3S5wZ83erNSj16zZDXqra2eg5w==

On 12/4/26 01:57, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.8-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

