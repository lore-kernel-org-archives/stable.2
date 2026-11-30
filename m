Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038020;
	b=xYMiya9+7cGG5z0W2Ckw5XT+GKGfTharhh2aaqWVxHYYvaYbUyD3yszXWDiZongycqfM
	 loEuXjs+k9NpO+F2J5KXMqCGBUKW1g4VfQMCRFO8gUAGAYAv/2TAjrbYsBucl9645cTey
	 4m0uzhn+qbYgMqKolyD6vGkoIPlFr91nmjWlobt1O++z4mi5POcqC2raGwc2vOzS1sbc8
	 FK0AZdbqe7D2+ScchxqkTL14taJa92HfRm3Nr+4oqs1AOpIxa/4MQdMiuAiyG8divNwlp
	 yIoDOID71rC/fSLvyCXXPID8UAcuUe/TbD0soy7P6Aswxn/dCF/q0DpxmbV6alL+Ucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TGLz22E5nIzxz20+ZifS23Hlg7/9nr9qbLtuQIaQJWk=;
	b=h2l5rzIXux1SNKH+VaT2FiX/z8kugfDfB70s1zx6VJQh0J3TwQIiDAmwHaEu2FTrws94
	 lJdL3mrvRyluop4XVOrG6FWtzDU7SI7nN73p/aPtwadgWvbad2tVZTAVhVEVJxneN7pW6
	 9dLPLSggbBJWpVDMs6yaDjk1ZeJGgNtnw6bYVC5nPps3s+Kr8z/s3XF2i06BNLUQh2pNs
	 7SJN+h8VuDv0A3KgKsfSVXtQSIuJaGHq+KBcqpvqYe/PlTWxUkdCvF+XY/Sre2RV1OjOb
	 D+JKBALN6OmEqz0g16RNAHveWUYC82cBv97XbXRynjUv/lINf56TjAR6TcZiPf6WZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=W0A5aE42;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2E5606A31C;
	Mon, 30 Nov 2026 11:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2E5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=W0A5aE42
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796038019; x=1827574019;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=X9qLgy46BEr2FObtk2kN7L15InkIoLUzakBNF65Byn8=;
  b=W0A5aE42N2qDk4UHCJlBMlq98vJ8cAaDezLReSKyV4cDFAxKBvKar7oV
   6LI7UcnfCavYc5hOtyQQAw8F6hnL9S4G3/cx2Jgp8gTdAKmCpfh+fHUrr
   E73czLYmyyZfRdtZ3m8ZCwdRBrdU0IJjGZLw3aXCLR+tcnTbpTxGjjqPp
   XMYVt9ka5wD/4c9Q65CGCmPNAvKR8fED7fCwrLANrbALFjr5jdkER9GV2
   S8tD9twXks2YyXjVHD/QCiHVaZpKMLiAkz5LADvgX/Onvbm50nT4Ka2tj
   qiv6veQlhF6TKozyJP9HU4QTRzDtIvHcsThaANPa79Jx40GjRddNvnrB8
   Q==;
X-CSE-ConnectionGUID: TfvpItxFSc6JdQz604OWOg==
X-CSE-MsgGUID: nDPviStOQQacCPvm4yL4LQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="234251961"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:26:58 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 30 Nov 2026 04:26:58 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 04:26:55 -0700
Date: Mon, 30 Nov 2026 12:26:55 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Ziheng Wei <zihengw03@163.com>
CC: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya
	<gakula@marvell.com>, Subbaraya Sundeep <sbhatta@marvell.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Ratheesh Kannoth <rkannoth@marvell.com>, Bharat Bhushan
	<bbhushan2@marvell.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: propagate ME IRQ registration failures
Message-ID: <20261130112655.xv5igtnefscyw6e5@DEN-DL-M70577.microsemi.net>
References: <20261123102322.8620-1-zihengw03@163.com>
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
In-Reply-To: <20261123102322.8620-1-zihengw03@163.com>

Hi Ziheng,

> ME request_irq() failures are only logged. The next request overwrites
> ret, so SR-IOV is enabled without its ME handler:
> 
>   request_irq(ME) fails -> ret overwritten -> SR-IOV reports success
>                         -> ME events have no handler
> 
> Return ME errors like FLR errors and unwind all IRQs already registered
> by the failing call.
> 
> Found by LLM-assisted static analysis. Build tested with allmodconfig;
> no runtime fault-injection test.
> 
> Fixes: d424b6c02415 ("octeontx2-pf: Enable SRIOV and added VF mbox handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

The fix looks good, but I agree with sashiko that the fixes tag is wrong.

/Daniel
