Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349787;
	b=Zxwe+Qb3TK8UtIKUBRuNgbaBQRGvrk4yawhnvTTUtrDvf47vVeyuCY3qEFxRE31XZEtg
	 ZwabOnTUHi1BXSt5Oj4FPVfbG7G4JdX5c/PLdtGDbA9MiUCKTFUcBRr6UnymZSFPi8QF5
	 PaPt6VfgsFU6egCXk91jStWj1JvKmVwlj1zw5iFJuSrmsCMrNKiXnkcAiuC0cZgfcgVOS
	 hQQY7AIR13nqBFLD7QIrUT6+RtaN5qpm41r8SKFjdvaiQwIPi6PRWeHZYiTNfRhbPfWaR
	 0flEcyT5oJdbugnDX/ETWYyxFT/t/Sq+UoYPBoWzL8sxzJvvogyNR56GrAmpBtO3lPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349787;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=uPijDS6nRwnnnAwRrsvfoofZF/BCckZziBn5MU1GOq8=;
	b=ZPxWhX4XL5xMHUPlTJgTiVjRVGvLBOHNgHJJUhdhhJVi5mfZOchmZw+bnJ4JaRZHw4G0
	 MbC9T5wMU7Zxj5PTt9+tFYzQa+36vqxcl5CYbLchTUxNOiEgVaNIXIcbMl8irqejcHEx5
	 MCWmkJjba0YdWYO/0yCPU/++vMPyPa3fiJtvwykaCcDHYUmt8/4rDMcIpW178eCJ00ZKI
	 7scO5c8JezSfa+JY/fJ4RZbKv1YZOdEeqmh06qhcNmYa8XFzUQ+z2Gc8BKz1I0LkK02X1
	 AE9/n7aunl60nH7aTH3h8AP2gjBuvFtBzb0idiN3jRZU0x/lT4Kkje3U5Knfluxp60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Mv5zk52w;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59191606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59191606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Mv5zk52w
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id dT5vxzowByb4YdUmhxpuaE; Tue, 15 Dec 2026 15:49:47 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dUmfxHf4OuGcDdUmgx4knD; Tue, 15 Dec 2026 15:49:46 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b21619a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=IAbwdOy6q2nBloo-ougA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=uPijDS6nRwnnnAwRrsvfoofZF/BCckZziBn5MU1GOq8=; b=Mv5zk52wjdkwmbaHWfGTPfARXW
	Bpr3fzYZT7xrx/wfloqgSh/3YjwGAobu0p0mdYu3vOL2MIxMA1iHO2OWqrGy8dybrvpXFUKGEvypE
	4+EYyiZtfhNrN9SSm9/2kcNQQxklI3LdrUEB1DQbLTUdyc0qsgf3aYTktgauhJCnI3kRPAi/X83+V
	YapUKuVXJmYqsZB2rD94E6RR4rFRl8eGYhUXbPX7KBqwx1qjrrBe32G+8pe642qZOiXzZzY4OQ7w5
	yrnpgKgl167Ltcr6FG5ugKyEg4vdNOJA0ATvm0kaljdUTPOeM6jDw16JXt9dbaKYYpXtEfLlBjRws
	iZA0c6Xw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59980 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdUme-00000000Qnn-3dSI;
	Tue, 15 Dec 2026 21:19:44 +0530
Date: Tue, 15 Dec 2026 07:49:43 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: linux-hwmon@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] hwmon: (max6639) Fix NULL pointer dereference in
 suspend/resume
Message-ID: <c42f1b42-efec-44cb-bd39-fb2b7f4264b2@roeck-us.net>
References: <20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com>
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
In-Reply-To: <20261215-hwmon-max6639-suspend-v1-1-a5c282e3a844@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdUme-00000000Qnn-3dSI
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59980
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNGM8jRMamxLpTGNVLsD9vM7tXQuICIAiIrO6g+3O+caSPAskfA2pFCWbCbBnFI1OxtMDlyad4+6j/GriXmYw9SSC2aF7e9os7rkKnyJa8c11/SDdQ4q
 dcWqayVBpu3xDmkoK5Nq+xt7K56W9CQ6CkYkwDu7CXdk7pmxJw4KM8lrqG4rVwc0UeN/Tq9zc824ZVr6nU7/FtS/etpNU2RYlmUO8hg9TlQ7D/UukKPUWr1z

On Tue, Dec 15, 2026 at 09:48:06PM +0900, Minase Ray wrote:
> From: Minase Ray <nemu1.2500.o.o@gmail.com>
> 
> The suspend and resume callbacks get their data from the driver data of
> the I2C client, but the driver never sets it. Registering the hwmon
> device only sets the driver data of the hwmon class device. Both
> callbacks therefore dereference a NULL pointer.
> 
> Set the client data in probe.
> 
> Found by code inspection with the help of Claude Code, which also
> drafted the fix and this message.
> The Sashiko AI review had reported the same problem before.
> 
> Fixes: 4e2271ea2751 ("hwmon: (max6639) Add regulator support")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/20260905134840.424E51F00A3D@smtp.kernel.org
> Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>

Applied.

Thanks,
Guenter
