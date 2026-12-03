Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308999;
	b=3Cw6fpSvSSYsD8M7dCXw9pYX6MC/OVICI1s9gp3NwZZXx6oyLcPglEbfN3Uvcj5qk/6F
	 5Zc2uqsb/PniGoBVX0U0J51Nla3dQz5X4ybQ2YXAQdru/ovpOFWECJr0PDGfljnPgQs0U
	 T4N6TLShv4ZMwcw0r4arSPstKKDwBigSYipYUZNSffe3hB7aOrW+1wNUjkSvply7YvAp5
	 Wkwu66fYtcNOkotvxj1oh/X1Lu5FzADaGUxmLgFx2rO27FoTFfAyPaHKMrhDCUzEpliOA
	 u1F1cTciNN0vhNHvdVZhuBMAc1OTnqTVh20BHLhbAaNJwf340CDxP5UH61CF9r5Tgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HkdsEQ8kMzI97HeEFmGv2l7S3YVPevaeWOMbQIWxnv4=;
	b=fcPguM46z11jcvZ8DKbqMgx0PApFgMEwWfxyT5hFgPQzKzX83edp+xBpDkHaZStp/49G
	 JKnLMxOtUb2QcmbXs/1i6U7+1X/AZpS2aP4cfKq8A4RL2q7d6lUJeeLuyqF9IROn6MNHP
	 hZSeday4ANL5lf7EqVlUiG0qzlS9ZoIkIUgckWk+bIgSSrDdO28sLKE6F0CtMqWbKBprj
	 JbGOudNr0uBeQk8oiitqbAMmZR/V/ld77dBr8IoCFrMPt/8X+fZdzoEkzrkXiAZQ6Taqy
	 1Vcow7eb6R2mDgh1ucefQVplrFWpf2txzs+zeZlBJnrFSLIpbSmFodsh6hHQSD29k/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=b202iCYA;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD14606A322;
	Thu,  3 Dec 2026 14:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=b202iCYA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796308999; x=1827844999;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1WosrzdSK5E/LIrjiPAtCU5dG7m8g1bRyjhskELx+7c=;
  b=b202iCYAL+TeoOjsXu6VUwPMFTDe4Lg0I70OOLv+/n6NbEZIcyWQuOQz
   9zEiVHlGajKpQO7w74IB7O7Xrgr6zzh914JVZsMx0SuerzNBd12HjFA2v
   47kxaxCryLotKT7QX1jQ1ZDyL3sBri/E2/z71SIorgSteFoAR2azqcrW7
   Dm6Dzv64Hn/B4RaosJh9hb6ePrINIeeNAqElzTn/bpTnYmep6amlJF9Ff
   a3gImyu4NIuub8VTRvCfPidYVTaNmXA6ZwmUHMJRde56VB95/2I3mdx6g
   X30cTmNtjiPhKOA+0Vqn8rDp/xqLbETC4Ncb7pfd3SvasMqznTrElSPBd
   g==;
X-CSE-ConnectionGUID: 3mQw8cJKTx2bmDbUkPkKYA==
X-CSE-MsgGUID: V3f1gsgeS+GgKrjeyNaZBg==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="scan'208";a="67412863"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:43:18 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 07:43:17 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 07:43:14 -0700
Date: Thu, 3 Dec 2026 15:43:13 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Ziheng Wei <zihengw03@163.com>
CC: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya
	<gakula@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>, Subbaraya
 Sundeep <sbhatta@marvell.com>, Bharat Bhushan <bbhushan2@marvell.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net v2] octeontx2-pf: propagate ME IRQ registration
 failures
Message-ID: <20261203144313.cyw45qatjscfolba@DEN-DL-M70577.microsemi.net>
References: <20261130134151.1412009-1-zihengw03@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261130134151.1412009-1-zihengw03@163.com>

> ME request_irq() failures are only logged. The next request overwrites
> ret, so SR-IOV is enabled without its ME handler.
> 
> Return ME errors like FLR errors and unwind all IRQs already registered
> by the failing call.
> 
> Found by LLM-assisted static analysis. Build tested with allmodconfig;
> no runtime fault-injection test.
> 
> Fixes: 547d20f10dc5 ("octeontx2-pf: Handle VF function level reset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
