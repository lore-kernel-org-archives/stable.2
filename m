Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035458;
	b=m7Homv7IDLZ/gSy6ouDyWFsngQMl390giqLQwfry+OjFfUF85es3rCENmsCZbwOJNlEY
	 MkA67+NRwG0nXY48i8VIeI7AVkX9NADErB8N9tn4sXyqCTG0pGliAMwxAnLVgR2X8zNmn
	 JAbdI1UfHE0JMWJHotAf7K1V5BXV4n5VFm9XrzVLtgm96KXAcs9/Zs/jODspuLEKdGiGn
	 fHb+YWPlrt1zYc8jHDhZ3oPlngc5Z4Yl4Cx2p5s8s0u/OO/6ybMpyLMdLIBYahFg6btf7
	 V+zg9gBmV9RHZoXw7NTK3PURDEYmNB6uZZScBZtjhxrRNXk9ajmzG/D+iliF6mgFj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035458;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=4P7n5A65ZHcODo1cDznxpV5csRIpP8FmBmdtwEtaRv4=;
	b=Fq/BUZQ6wiPlGs67QlDO9x+pcVgNHb2DygTF0j3zirAdC7afBCQXH44R+8bsfhinr4bs
	 iFoQHBR7XqA2Pn4DrLPDr0JroNqTrVZQD/dNoEAaXD3BCJjH74iflAWuC2850GgbDt3O4
	 fAa1pIGm4Rh6HeUgqCxJQ7FJcUBCKmXVgAenlvGNpqFRA7/esa9fBIL3RfCnnwg6aJfJ2
	 4e6cIgUFp1USJbc5p69ek0wBrqMEZWb4BQCho0dzVUGehQtBpJV8uk7Xhx292kate0cRe
	 04I+D0xz/92JpLv29RAudJJ+Q7ycOf/nApuXWhNtBz5DtBhHaxdZ7foR/fR1KWWxctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BQNvMWXh;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609F4606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609F4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BQNvMWXh
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id gMsvxXepcVK9UgN9ox1YiD; Wed, 23 Dec 2026 14:17:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id gN9mxnNOuDPUggN9mxgEcK; Wed, 23 Dec 2026 14:17:30 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b2bd7fb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=GyXw6SiNlJdsU65MfZIA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=4P7n5A65ZHcODo1cDznxpV5csRIpP8FmBmdtwEtaRv4=; b=BQNvMWXh8zGepU0YjdCNDCveic
	/fMo5jMINk0EHsdh8GpDe7+oS0ygnTH62zULMRkazd0Y2+xbQKiHA6CpZ1MPnRXKS8IxwwcDferof
	ju//wHSNrtBBVBtSLg1N0nuANSihjXHN+e8n5PATEwe4U37WESGito8LvX6t9g6moJM+q1nk6Viu6
	JE3qJZ1ePqbPOZRJO1xiuhq1w3WcYeH/aym+hrFyy3UGrgdUiGXOFm9A2HEHfzWiKfkps72hjbZA+
	UDoOLgYs4sdTrXNFuaGzM6Ly+46kUWTNrVD0/JTWPRKboz8TSDifmaU98i033c6Y3CCCL6bE+jFnR
	38ba0Lkw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43996 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xgN9l-00000004B7r-3xmK;
	Wed, 23 Dec 2026 19:47:30 +0530
Date: Wed, 23 Dec 2026 06:17:29 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jerome Tollet <jerome.tollet@gmail.com>
Cc: Vegard Hagen <veghag@gmail.com>, jdelvare@suse.com,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	yahoo@perenite.com, brian@bmak.me, vegard@stonegarden.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Message-ID: <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
 <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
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
In-Reply-To: <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xgN9l-00000004B7r-3xmK
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43996
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEe+ZXkHeahyKyt5yW1EcYWydoaCI/KmK8PXr7ydXSPDeqvSQ4+L4ngA8aAyL1rOy15Q/Euaw98dRgKu3NprMiqGGu8DXrj/4G6s2Bs3m+7y7h8r6NsE
 +ym6Mpf2k9XLbAHtDTcPgb8ynAB6jl/2HHT0lHLkp+1/wqRvWi4C4gs1Taehxx1Uc6jjxtC64zku/qy20jX7zQQwSzduaSDydEqTA9u3xKwal2S68lzSljzE

On Wed, Dec 23, 2026 at 09:14:09AM -0400, Jerome Tollet wrote:
> On Wed, Dec 23, 2026, Vegard Hagen wrote:
> > Select bank 0 before accessing the chip, and restore the previous bank
> > afterwards in case the firmware depends on it.
> 
> I tested both v2 patches on the same Intel N100 system with an IT8613E,
> running Linux 7.4. The chip probed successfully, and all three
> temp*_type attributes remained visible and reported the same types as
> before. Repeated concurrent reads of those attributes and fan2_input
> all succeeded.
> 
> I used OpenAI Codex to build the module and run the checks. Patch 2
> needed a context-only adjustment to apply to 7.4.
> 
Your call to make, but if you want to be officially acknowledged as tester
you would have to send a reply with a Tested-by: tag.

Thanks,
Guenter
