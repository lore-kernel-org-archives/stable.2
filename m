Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998270;
	b=GT2eLcFkGY5GbnZPcM4BJca82tl1K0tZvijzqSU3UXH27TkXWsT2uHpyd6ee0nUwE8x9
	 31yFH5UmpgWhC5fe0NcLvr6ou1r5NxsGIz0eTYnEUjJDlUukeI78NXUWgt64hoogsqkZi
	 1iG4xdqXkoUDXjPq9UyHbkmTQBMvjSMfvzn51sy7DqgDfDWOwutLwXFkRCey7KQyXBDmO
	 c9xexS3zDrxAaxh2pEDBVjPiZlJWeXOrzLidBVaCxYCbrj40ABe2mJxmALZkp27gDVZBE
	 P7eHz0I8rxSR+pZivZ7WI5iSe4uJDadxmEvNmWNjvAp7HP96N+STSIaLx3ixiC4Z9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998270;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=;
	b=R/VhcDa8y4+oQyAaM3iwQNkKYFyid/nTr8bTa/XiAYAnTIugHe+n2RWwPvP4+0UJB8RM
	 aVhNU5ZElCyZAzHMGHSCSFcBK1l5oJYjVqnktfphY59cIBvRvZXEx79DLBiYYqGotu75G
	 SesTlv0MGJ9iAHaLbwdeJ/cmElKR7XgUEFW1e+6Ara9h40g1ED1De+0PsTtKtuO7Rw/Fp
	 wRm1TF8EPlcgpbo/kQm1Vj24KNXwEAWam8YyzCwB+XSL0mkkng0woBlUgHWOGTfob3ptm
	 q+2/QSktNrIaOLbkBxmUmcqooOZ2Ej2wXQI38ak03zvtrzPJxINr+KLwl0pWtJihpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC1C606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id bjN3xwFfwOOJnc1L3xcY5W; Fri, 11 Dec 2026 14:11:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1L1xEcghuGcDc1L1xFi0e; Fri, 11 Dec 2026 14:11:07 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1c047d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=0Y1Ws8CkgO-oB3N5obcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=; b=RdtpLIzzyAbqyULfxFoaiscHu8
	IFE1fXpgeAsq+tjMSnyPlTr2CIB08ZKvLopEI36DsPyqrRvqGfmwAIku40uQ6vFdj1Pj7Sniy1/P0
	vHc2IKs/5K2DZxBrqRC3+G9ApY1lvmXsEn+8SbDd75cc86yoxubsyCb8EmYC7pg3R2kF8Jmvd5lzB
	52qVw+a6Sr3/j9pHgXULhAX1C3AL6wt4BKHOgLkVNkaGQsg/nj0TZGPStkoyACB3mzmokHHoxmOMw
	6BZ3CyfXV0NkEsycFLGjH7OmXUXNxlcuti6ilbqdCTIuZiLPFyuQkLQKWTed0xybIx6NXTPMXl+W+
	fMYp6HEA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42902 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1L0-00000001LgO-3vLw;
	Fri, 11 Dec 2026 19:41:07 +0530
Date: Fri, 11 Dec 2026 06:11:06 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] watchdog: imx2_wdt: request the pretimeout IRQ with
 the clock enabled
Message-ID: <e1841bfc-3dcb-4f9a-9194-8112334fe128@roeck-us.net>
References: <sashiko-outbox-263037@kernel.org>
 <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1L0-00000001LgO-3vLw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42902
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDo2GVZ5Q8ah6iqLyDXGAcX6jl5MzsO7EZVN/gpYA8dtFsR4gFqzXuK14Z0p3m39TrNOdqKGd2dn75WgpVI9K+SDO8zi/aZRa8SNTsTypFEMddw+q1hF
 KergPTi8U3skZpv8fmbVIw8PGJZbwrXXgmNzcOjC2JFfAeCWI/S6iLHHlOLRyjoT0nQqGdJpLnMPqac33heACTGlzvz2M5WNY8wZf/rO6u7GXXzFtiZAfr+Q

On Fri, Dec 11, 2026 at 08:24:39PM +0800, Yuanfu Xie wrote:
> imx2_wdt_probe() requests the pretimeout interrupt before
> clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
> interrupt left pending by the bootloader is delivered as soon as
> devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
> while the peripheral clock is still gated.  Registering the IRQ before
> the devres clock action also makes teardown disable the clock before
> freeing the IRQ on probe failure or unbind, leaving the handler able
> to run with the clock off.
> 
> Move the IRQ request after clk_prepare_enable(), the devres clock
> action and watchdog_set_drvdata().
> 
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter
