Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640157;
	b=ipQJzIrND1DIb3Pl3NgR8gr6ghjBdHcGkBmgcioESNWBRsWwu7N6G4GJMCVrKtZ9epLc
	 dJO/7ELRFosuxrXMOTxDQJvx5LrDl4MCEF6cjK4Ysu4RCIzq/EdHb4QlsuR/QXHxLlwqV
	 p9zdleUP6R8zZlUCDoqEjcb6G5UTI3HzCBNkl0vCUrN4QNM1H+1DTw4UaJRfoHKCMeXVY
	 06K4J2GFHUZQTwjzaqruwj/dkiDJnzLUyXohM/XNYkGwdcAGMbaHFa+YYyPFK8KwvmPSL
	 QJ8aJGdYGoUwTHbJVf+fnWMXEc61rOjAUzGGnVti6DcgKDGLg7nlY6tD7ajNNGzZTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RoNOE9NxVfYqYaR3hN4DjcJ0NngiAGTvKlxCKfN60j0=;
	b=qx9i2bsUd6xR0ayJjWLvst9Qymf8unpVF6xqhW9R4iNZKkms0LnfiAsfJ23dAeOeHgxW
	 J0e7qr1m22S92E1rEbBL5FyngksrsMXiRMfHNOTRsB8D1JSXUr7sXe+6YLz/BSNQjMpI5
	 bMdm6yT0cl3AYkqcBqmGO4h0hwomCDoRO+BU89DwY/bI+Wrsi0EVxAgYQPSMe7pXsjO3x
	 GoAOR3tfdppaVijWzAtOHtJ31jGBNscJJledMyVI7GT0HmLGjA+Edf3+A4OZQoOK6Ymux
	 H+gODyJxbXJI8agvE28NRgmQ0aP0U3Bm/rqRoiQU4Dc5ShugW68YF2GrAL+pW9zSORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xibmaVxY;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB95606A31D;
	Mon,  7 Dec 2026 10:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=xibmaVxY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796640157; x=1828176157;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=N+pVAPdzM1lpB6tAq1IMU09Aty9RwTUEphvQH72h3JE=;
  b=xibmaVxYy4fe71YMFo6B2PU3ZSFsalAieseDYKdV5TVRsawJVg2LZ5mH
   a1Llx5ywSzB8yFYy3EaeNF5jYCC7qQSKqWz/UMc9WMIBL19acAhfYILos
   YzKmOhCajqODAjKlfALVdzfl6zZSTp5laqzxUACmcYbMF47eZZARZBrMl
   16ervt7wn1B52Ky31bm4JKuYi+CoUKFn+fJBzUNdLO5r1XQxY+RxdYag2
   fssWdBkel25TysWBNLnGmiUfJmMz1a/7L4dH/IamHyBOsmUkk2Yyh3Gcp
   xJqkoDyA2w65oZzBs83Yy9L5cs3TjlAlKaoM+BJDV61bRI27020SmM2Uq
   A==;
X-CSE-ConnectionGUID: AmrMDDmqRdeSMs1ugzOIug==
X-CSE-MsgGUID: v7UXU5tpRa6CVNwo7o1uEA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="66555778"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:42:36 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 03:42:35 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:42:33 -0700
Date: Mon, 7 Dec 2026 11:42:32 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Ziheng Wei <zihengw03@163.com>
CC: Horatiu Vultur <horatiu.vultur@microchip.com>,
	<UNGLinuxDriver@microchip.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH net] net: lan966x: defer vcap deinit until after ports
 and debugfs teardown
Message-ID: <20261207104232.qwu2ux4ygueycawg@DEN-DL-M70577.microsemi.net>
References: <20261205074426.84167-1-zihengw03@163.com>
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
In-Reply-To: <20261205074426.84167-1-zihengw03@163.com>

> In lan966x_remove(), lan966x_vcap_deinit() destroys ctrl->lock and frees
> lan966x->vcap_ctrl before lan966x_cleanup_ports() unregisters the netdevs
> and before debugfs_remove_recursive() tears down the vcap debugfs entries.
> Unregistering a port with active TC flower rules, or concurrent TC, PTP,
> or debugfs accesses, can dereference the freed vcap_ctrl pointer.
> 
> Move lan966x_vcap_deinit() after lan966x_cleanup_ports(),
> lan966x_ptp_deinit(), and debugfs_remove_recursive(), and clear
> lan966x->vcap_ctrl before freeing it.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: b053122532d7 ("net: lan966x: Add initial VCAP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Hi Ziheng,

Thanks for the patch.

The init/deinit/remove path of lan966x has several problems, and the
vcap teardown order is only one of them. Fixing it properly needs a
rework of the whole path rather than moving a single call, and I have
already started on that work.

So I would rather not take single fixes in this area for now.

pw-bot: reject
