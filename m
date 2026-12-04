Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346164;
	b=NIo0e0x8bbSoYyFvLdxm/Aoqj3MEinYiNjouUNv2/kDvNXllPF6wM9mBj9jTyKGV7LyM
	 1OV5Vt8mMgMyANp4FQE3CXf7L1I8USdPk/+CD8hcGvgd2JJWifdI10OSasiKet18+iRQX
	 CWNLgaKVtedIr8BcuHRRWif3Yv3lCeGt/84V+N0dPIiIKsahCMEtgREnsJG1jSldzd66u
	 4hQTHI3zAcFCP2F6ZpJ19ne92n7B5IvPtwK+yKh6M29ummYREVFKqmZHvfHDWfGnerVr+
	 K/tI6So9S0s+0LkcrJnH8m/dqZRufS1MBZVV8TM1ud5hoEqUw9P/KvDtSHLSXYFTkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346164;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=7slszynAARywQ2T1mlWxHo3SCVYiUdippxGXB9hSwsk=;
	b=bcNlGQcgp3vBK0X4L4vM7hoecwTUIwjvgB5qmK6g15+vXOqCZ7bgmts9UvxC8o8esVi2
	 VTHDOXHe02h2/bgcVLP043FGlletS9rUj8A3C1o222vYBAZFf8eLaHrb7hYQdY0KtxEsa
	 wk9RE681uKV9e4ESG1fpJY4PEfQcKRVdyOSRONiazMqLtWKwDv3/S70txZ3cbLir6jtlZ
	 2d0SSycEJy/4wDap/D4eF7o1AqTv/SrDMhPW6W9p28IQ2b6yG5jQUmaVNjsJ4NJSYZTO9
	 UIHLY4LD2TTfBctgZYVMpV/MNWbUcvPV+OhkYsvCf/YDcyNIghXdeuruAQOhKB0M51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tR8ymNLc;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFF7606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tR8ymNLc
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id ZEXBxAHjPyb4YZHhDxN87r; Fri, 04 Dec 2026 01:02:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHhCx0vClqJ31ZHhCxOTbv; Fri, 04 Dec 2026 01:02:42 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b121132
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=mYXO3P6C8shg424outsA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=7slszynAARywQ2T1mlWxHo3SCVYiUdippxGXB9hSwsk=; b=tR8ymNLc1g8W3IPCZDD47bfPoz
	GpGlkllq6jVdQQ1yx4z28GM7U+uw66GhBOJzF8Zj4AwfjfyA5RHc50B1ZR+yi+XXSsdcWvVMaowSl
	4Epmtf+TFIWjTsrzsxSkZhilPp4RoE1XQ1PnWzSLZiBMkFokaPTcBnweZfYCcbiejkmxEMfnUmKXg
	OxhciNchQ1zjSiZKj8IgEvmf3sBmKvJg4Wgi2A6Frozy24MgtQaTSIeH/5Fm7qCpOcYNfBKVFgmIm
	OAjKJIeicvLte8XtgVOLQ+3BWqjTc9W92h6J0ApcrGe5F6WqUUJgafuqd6wu3hiFwS9Ugpbm1Gnue
	Ev7O4ukQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47484 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHhA-000000036xQ-0d5U;
	Fri, 04 Dec 2026 06:32:40 +0530
Date: Thu, 3 Dec 2026 17:02:39 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	openbmc@lists.ozlabs.org, linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] watchdog: npcm: Enable clock before checking running
 state in probe
Message-ID: <7111e190-b308-4480-9aa3-e8fff91e9fef@roeck-us.net>
References: <20261203173039.1142495-1-lee@kernel.org>
 <20261203173039.1142495-4-lee@kernel.org>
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
In-Reply-To: <20261203173039.1142495-4-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHhA-000000036xQ-0d5U
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47484
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEINhij0JLBnoBm/80hK8cCLZ5vLFpevNOPHm0qSKbWabamvnaFDNVXQAn7edmwSTsj5IL2Uy236cwVUJzr1EbCWvq7AlhXS6L6dWR7yGUYXk9/dBdvE
 s6P9Bqr45dXANsnGYZz4ylCQpbRiMokHC0ym7Rk7sBQty3clYWObwy3g5SDF8vQJeQ+UeN7o1WuFmsbzZGTdnQ8jZnXmrevSADWm9uZgR7YDsmb3VGdbIX3L

On Thu, Dec 03, 2026 at 05:30:06PM +0000, Lee Jones wrote:
> npcm_wdt_probe() obtains the watchdog clock via
> devm_clk_get_optional_prepared() and immediately calls
> npcm_is_running(), reading the watchdog register before clk_enable() has
> been invoked.  On platforms with a gated peripheral clock, this causes
> an unclocked MMIO access during probe.
> 
> Enable the clock before calling npcm_is_running(), start the watchdog
> via __npcm_wdt_start() if it is already running (disabling the clock
> otherwise), and disable the clock on subsequent probe error paths if it
> was left enabled.
> 
> Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
> Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter
