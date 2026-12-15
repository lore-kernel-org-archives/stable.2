Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356385;
	b=or/n/H/6IJXXXZK4pKMGSHsrmwpCTP/BePJHT/QifG9gtQglKLmXTGwL5h4jkskjoyF+
	 /36W6eWnwVVbdjrOzYnBYg0jzrEe6lfhnyHNFlwq7Douu1Ah/BqE7X1O7aRrTUlNe5lSn
	 yXJ0D1yZcbXzDfDoCCq59HPHZ4PrJvfYwtK3SE/UCtuptMnIx72mHmgHeHtLWg29mWNmc
	 DfpVy4qgGxrLxVRh+XGXPICwe8Z+trCltrmqZbR7fAwBuj8Fm+xyNCImzyxx067DrINiF
	 zULPPLa6wJ9iAzgKkiL70f5qhTqLAfaVBM558UvLlSwA+IaazwLQDiLPIsPfhwDufhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356385;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=zhO5NTHPLGX7ai0oS4lOD/BZ3nh/1/iHmhvTYHM8xYo=;
	b=sp1oErUVuEiSmNKcxSUmnNw+KLA4OxD8VCSUSY1priwQcKbPRNtBhiNSr8OcnGaouy3P
	 qBGTV6YK+9ZNr/fKA9NJaQE3HZNTNRLuzIgGDFDazrLP0V8K4fzXn2lz8IIPO2ZAHm9Px
	 fsyjodm9dzVFDDrPRyEjLV0gpb9nSmDIF/2IYHg1d24ARBxXqSezkkgPNjNrHjv47i55X
	 v8diHHJkbPS8QfhBf4pYAOqNsq44WtjFcYaccUKpWJr0F3zB6Rsiipo6GkOHzJmVKgiwT
	 T/r6f5RTb8zcmgWLVyJqR9Ccj9yKkroh2cGm3f0AYWWkjvYbbJB1tzz10hkCRs9FCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=e7LhZpnx;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9F0606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9F0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=e7LhZpnx
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dVHqxsHTP4vCDdWV5xBDp5; Tue, 15 Dec 2026 17:39:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWV5xpl9NZHbudWV5xupax; Tue, 15 Dec 2026 17:39:43 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b217b5f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=P-VpIRYymIdnXp8JkrkA:9 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=zhO5NTHPLGX7ai0oS4lOD/BZ3nh/1/iHmhvTYHM8xYo=; b=e7LhZpnxoflDVwBYwdqd6ACOSJ
	+ymJPQoWlm2oQy+thfxHnbuUcdO7bgf4lUpFCGlTXBl2Ehst8kKNPvi9Yy6rM2q612UTqDk/y+7ac
	7glTp3nTwzJRHLZNafyx0mkQDCApcSFJqy2mZfOKGu8uSRmGaPxYFydZ5OmCKBHjM9NFKUPbrQZlU
	yPv/Ru3A/NrrAVzNHK4uXtlAZtKQIy34lXQlC+xWGRU4rhzb0P2DySLQ9v8zu7zvI2SBnD+dtyoIm
	Dh42klCgX3j470Yw30eLBqOUscXcOllXUHUuwBYHQNnHYLawE9bZWh1Yoz0Ph16/MPkYa1xW7amlG
	qZ5fT8Rg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34950 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWV1-00000001Pvl-1Xss;
	Tue, 15 Dec 2026 23:09:39 +0530
Date: Tue, 15 Dec 2026 09:39:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] watchdog: imx2_wdt: Request the pretimeout IRQ
 after setting driver data
Message-ID: <a9345bf2-f71e-4b65-afe7-7f798206707b@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-3-stefan.ghetu@nxp.com>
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
In-Reply-To: <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWV1-00000001Pvl-1Xss
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34950
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 37
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHTDjivaMbsjOqqIMKDpJUAFTxJUZExVefoslx0JYtpmWF1HjI9EJFckC9uPNUNZiSrsbHVQITpSO5RvGGmKTMybHXThBRDAZdutXu8dCaFFT0q8uYxD
 oL4jEI0f+mn4njkmL9tDt5IDNN8WoGlwBEs6x8/VvQmDL8decWAqIUqHsg0YnrKQo4bz0S6l/TooRwyvBIBjsw/lFX5RhngeWLc9hthjHnDl2Q8Yori803Dg

On Tue, Dec 15, 2026 at 02:50:23PM +0200, Stefan Ghetu wrote:
> The pretimeout interrupt is requested before the watchdog clock is
> enabled and before watchdog_set_drvdata() is called. If the interrupt
> is already pending when it is requested, for example because the
> bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
> a NULL driver data pointer and dereferences it.
> 
> Request the interrupt at the end of probe, once the clock is enabled
> and the driver data is set. This also means the interrupt is freed
> before the clock is disabled when the devres actions are released.
> 
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Note: I had to resolve a conflict against commit 0161945c64b0 ("watchdog:
imx2_wdt: request the pretimeout IRQ with the clock enabled") which
essentially solved the same problem, but requested the interrupt earlier.
I decided to apply this patch on top if the previous one because it seems
safer to request the interrupt as late as possible.

Thanks,
Guenter
