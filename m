Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922899;
	b=1FwAfJPqto0Mc3j8Zhk9L18f/rZjg80cccxNLW+vt/s3Jd/QzQ56a1URSXXNxc1nCjvg
	 3qgoJZ5BCVgQheIqwocVRdhp9QC/O7ucatGV2AplYXxJyN9AomuAJ4U02R3FwPJZZXZ0d
	 cPu2g8Gf+7kR25KTOngll5h9o3MEaBPhVuhDs5VtmEBC9aPXmJKYIzQb293arx6X6Aqr4
	 keMu8ebstvxwDmNir6fqJDC119uf0xwBaEs12M+bW0WJQMxB4RymXE1H1Qve+R8ha43Tg
	 Fa+V9KY9cDfTLgGB4zMxmC7lIhI01YTneA/5k7Wki9TUV/mAs27hEBa7eM4suSwI9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922899;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=R5qzAvAJuiEspXULz49PoIoYKLO0CEmFpdXzdJVg8bg=;
	b=fgcBQf0hp5I51gC1a1Z2d9aHQcH8u8mWVSbOYdUxM5Gbrq9CSE4eIj8C4Yg4kC3lUmGj
	 0KQKFdR2LWKst9KuVph45czJzyg+lyoKl+CAPlJMOZOPxi7TuzpYTxoqKDHzCIhZ6TMoW
	 hCY7RCco1ujACfaL1PGeVYeohL36RNr9pALJKrb5EgAdPKUDwsPhfvN5WuLW28AvFk70h
	 yKv5o4p3nT6ciZOk2J7klzKFl3bGABDNr+4i6CQb2S3tjAQJXj29+Zk1HqLwsa+zumgno
	 6D8YqPCv2DWWOAWf0zQJoWJd1zYmudn5t6dHhvkfh9elRICmzo+5T+l31Uyl8cCN1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0C7ccpCY;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08BE606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A08BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0C7ccpCY
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ba0ZxO1lPV16IbhjNxElgy; Thu, 10 Dec 2026 17:14:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bhjMx10RWdTimbhjMxyjfy; Thu, 10 Dec 2026 17:14:57 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1ade11
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=uzYGrQXAdCDlzfqtGPwA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=R5qzAvAJuiEspXULz49PoIoYKLO0CEmFpdXzdJVg8bg=; b=0C7ccpCYw4vYQ1+/TSesFGSX2N
	Fs2IUwkWgxWFE7xN2MDm53pBQ56mPtiSftjCq787wnjl31/jJv479SyJaZEHDqUJsRSsAH6+ClxPs
	YQb6TpJlt4CfDQ+NNqOcELVQT14wttC/59JTfZKmcK9NNb4Vg5zc2TSrQb/GGVpQiu5LZklrUc1K4
	/XqsPqqdBo5Emm68jagcesCH++kY6E8GKCCTiLlZSNp52eyfwIxymWtThd/yk0pIe/01zfnvvKfaV
	6//I0Z6JzJ7Ai9lis8lPNcVXgMEGxgwJVe1HkjwV7/5Q55fxu9sHWEOColU7eEOFlvddCKL6CyuSL
	SbKT7zVg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53598 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbhjM-00000003xet-1rHU;
	Thu, 10 Dec 2026 22:44:56 +0530
Date: Thu, 10 Dec 2026 09:14:55 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] watchdog: dw_wdt: Guard shared IRQ handler during
 system suspend and resume
Message-ID: <bb7fd5e0-7ca2-4592-9fe9-1c35a6351cd7@roeck-us.net>
References: <20261210113032.2108990-1-lee@kernel.org>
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
In-Reply-To: <20261210113032.2108990-1-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbhjM-00000003xet-1rHU
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:53598
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 20
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPwA5cVPxTPZ9zEKhpygX5SA07t+LQ/f23Mi9QSznVD2H4WtqSXkA3lmvTqrDwjhN7eHJFg4MGJhz530IIm1dHt6zlrkQRmLgX3YM+v859PYHVgjnqQf
 758d1Blf0L2vPDB8lYa+PJ7Skz7o02AuwBF8JIEy0uZ6VWHnJg1jZDiOH0TKmbLjDK19N1y2Ka7rmvfwHaupR4YQCpwMon8aOF4+hjZlFo528L/0N9qfQJcH

On Thu, Dec 10, 2026 at 11:30:23AM +0000, Lee Jones wrote:
> dw_wdt_irq() is registered with IRQF_SHARED and unconditionally reads
> WDOG_INTERRUPT_STATUS_REG_OFFSET.  Because dw_wdt_suspend() asserts
> reset and disables the clocks during normal dpm_suspend() before
> suspend_device_irqs() runs (and resume_device_irqs() runs before
> dw_wdt_resume() re-enables them), a shared interrupt firing in either
> window causes an unclocked register read while the watchdog is in reset.
> 
> Track suspended state with WRITE_ONCE()/READ_ONCE() and full I/O-capable
> barriers (mb()/rmb()) so the posted MMIO read-back flush in
> dw_wdt_resume() and the status register read in dw_wdt_irq() are ordered
> portably across weakly-ordered architectures such as RISC-V, and
> synchronise with any in-flight IRQ handler via synchronize_irq() before
> asserting reset and gating clocks in dw_wdt_suspend().
> 
> Fixes: 46a1946314bf ("watchdog: dw_wdt: Add pre-timeouts support")
> Closes: https://sashiko.dev/#/bug/linux-f2a43bc3-4f5e-47b2-8d47-8fd4d6ed485f
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter
