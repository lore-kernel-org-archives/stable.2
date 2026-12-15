Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356421;
	b=jkmuZv3O1J7dYP07E3NLRvDE1A0FKbO2Wk6rFENG628gSp+p78MiKLcmgvqvBcU7N3y2
	 R5Vd1mY9FBfOPKag0jvcoAuSBLw+liFvH7EjNjDZ5KAwyPcGrpkzHjpdTAOGRBtLnz/h5
	 WEnQk+RcjQMtBdOKfeew4B/QfFJFWCJHObmY6gVtZ59dfRlJj7FVAJMEp5+MVxakD64YI
	 r0TNTGC/GerzAtOsyUojcml5qAFhwnlm0uLsslZeBTd/Z7a+7wbt1RonaUzuhClqHACZ9
	 KFmqrAr0ffiEGiS901Y2imWAhRbdZ2x8S/efgTXSbMv6JVEb4eSgSX6B7tAZgG02Svg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356421;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=+FVNzx4ng9DD9dcJE9zXAhDr2qa1/R3+DNS6/5h0+Do=;
	b=eFk4I9TIuek/CH7Pk2fmRf6fPRKY//bJB7xeXpJYSv1u83n8i7Gl9qkbmiZvlz8LwxUe
	 93LMI52aPtyv+rU+/uvAhVXxl7w1Dd4fmWn8jSouhnXtIS/ExtKATlqA3D6MoOMSBiE4Q
	 /wohmoBSvbuNmpA0Wc3nw5C/M/habqRkzYxn1yHYW05cSJYPMAU4ePpSY3lvQUTe8lx/v
	 zlRpo0RuBRcWrKMmB2YJlE4csaqKr9scUtedx/a+aTZb7BbDxSD0oNmWeqkPuhDHIjitV
	 stUyFq0bpQsBnXe/+rMvZdNAY2hsXdJLxhYP44XQSaznhD3qFBk0l7xKThDhWIOP0UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Ufyp30mM;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FE8606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FE8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Ufyp30mM
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id dRzUxrE724vCDdWVgxBECp; Tue, 15 Dec 2026 17:40:21 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWVex4OL2YsqSdWVgxVZ9A; Tue, 15 Dec 2026 17:40:20 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b217b84
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=5V6MXl7H_7uQKfA0nggA:9 a=CjuIK1q_8ugA:10 a=YyHzwicl4MmIyFKzdPST:22
 a=ST-jHhOKWsTCqRlWije3:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+FVNzx4ng9DD9dcJE9zXAhDr2qa1/R3+DNS6/5h0+Do=; b=Ufyp30mMTDifFso/eEaR1n5Qqa
	0BQ/XiI/DGBdzsfNc3FgPur0kYL56L+YMrG1IEihOC8WMjNWyPWLtAD2WmwdEa6I3b4Exg7KV8osF
	rM+TfxquusBp6ib1k74YzW/sqPYJfndlKgu5sBY+qgjWC43FB64kO+zPKtqPE0P6/Vegte0YW7Vhr
	djaSbtt3PGrpcxV3CgYPQNCS3s9mzMf4komXJSlbfmT8XfeWh7LKkA2Ry2z4SJj3IyMlszWZaPUQO
	RvB7L71YY4TXlkHtR0j/129cX+O0KoJV9bYSWb/NUWV0J+8N0wIOB02cMW5zmifB7GqBmzJ0cdwlH
	Y1YikWqQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42340 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWVa-00000001QDV-2yRb;
	Tue, 15 Dec 2026 23:10:14 +0530
Date: Tue, 15 Dec 2026 09:40:11 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] watchdog: imx2_wdt: Allow deferred probe
Message-ID: <e3b6be7e-4697-4a4c-8a22-7b5a73a77020@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-4-stefan.ghetu@nxp.com>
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
In-Reply-To: <20261215125024.2253228-4-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWVa-00000001QDV-2yRb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42340
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 51
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOTMEvGSbneSE/EBP8efhE95oXDkPbXHRIxWtmvFuBKMow5qHx8IrOF0eJLu/vptoeCKyzWRsGHZgsPFFYym5AK4DbocmYowejQBQs0RywXbO5JfXscU
 uOQQ6kOKAyHZuNlNnzp0sMhdW0nNzEFmaeonRbmsz8UtZR5Col5emGTlFGLMpIOkxRSUKp6FzZZv4pu6xRzzyWhWUQqEC4MhaohhKU3uffnxQI6t6iFHKT8q

On Tue, Dec 15, 2026 at 02:50:24PM +0200, Stefan Ghetu wrote:
> From: Alice Guo <alice.guo@nxp.com>
> 
> The driver is registered with module_platform_driver_probe(), which
> tries to probe the device only once at registration time and discards
> the probe function afterwards. If a resource such as the watchdog
> clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
> the device is never probed again.
> 
> This is seen on i.MX8MQ when the CCM clock driver is probed after the
> watchdog driver, leaving the system without a watchdog.
> 
> Switch to module_platform_driver() and drop the __init annotation from
> the probe function so that deferred probing works.
> 
> module_platform_driver_probe() also set suppress_bind_attrs, which
> prevented unbinding the device through sysfs. The hardware watchdog
> cannot be stopped once started, and unbinding it while running would
> leave it unserviced and leak the watchdog core references. Keep
> suppress_bind_attrs set to preserve the current behaviour.
> 
> Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
> Signed-off-by: Alice Guo <alice.guo@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Thanks,
Guenter
