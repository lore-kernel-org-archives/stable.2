Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420044;
	b=xU6CxUbNs6uRfZOI7IdVXQY1ROWTsb9HE8Un26nVw2sWc72JBQHAqemKkaxpuKb90z53
	 FPvD9W46Hi6xpNJHF715pWbt2AXts0CVbOGBjUKqftAgBkG9blh//eE/WZ8+/I1ir14rF
	 Qp9vJvFk9lAiMEoYoUwlfI2g3O7iOoZ2pBocrSubNSlmuPSOsh2CxN3as0DsfGLR7EFtS
	 1i+2rzYiuAkHfXw7H0WylLF7N/T1fBzqgX/PnEgaIkqL7U92amJuH5CH3xHZf/NlOgOw7
	 OTz6F0mlghR0yZVoyIjeZeIAyyefj05UjwvSNBGj/Ue9z9fHoUzGkCFhwwgS+LKzOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420044;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=AOldTVCTi8tmHYp5fGPy4UqIflLijCnOdmAk7lywvlk=;
	b=YPH0FdujBb3z1zWBu/b8Ji+0/fV3X5vNf5W3BZY63JVHrVchwUonD4DDRh/oWtN9UqdU
	 SUaJ7M5lM8EbgD4/18Yn+nnkCKbVg9wZARNX/mDhplSENIClUxpvnKWpTUIatkoe1inn8
	 TerjygLhBz1nHtreNUKNED1OHgLZhquIi+XHdLTSntY6eiAlqe73j5echgATRv3PuIEbl
	 sUnxgnMAMSEe2DmYktN75EgQw+mqzxjP1qPbEjkLVSHG+I7L6q1unigbilXWuL+qFrGxy
	 aalOLS4Gnt9hygOSq4BJ1inxeyxGCm2aVUdkhmr7zHtLzoDPME2VWxLcnGuUl0zFlLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VjeI2ocG;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EF4606A33C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EF4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VjeI2ocG
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 47045C026DE;
	Fri,  4 Dec 2026 21:34:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45DE5603C4;
	Fri,  4 Dec 2026 21:34:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E03FC11EA1870;
	Fri, 04 Dec 2026 22:33:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420041; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AOldTVCTi8tmHYp5fGPy4UqIflLijCnOdmAk7lywvlk=;
	b=VjeI2ocGzwwEDrXlQkXPCuSvpslj53ZXlcs5NBZ7HfGxXOUQx8TlnuRDfmbD+WPO3kUQAQ
	+K6FGeYVo9urLlX6SSk0dtnUQuHyLJBDpkITAmo9cBTr3tSRNz3/bUQQR1uz3o09k8sjnc
	XnkTyxH0CAb7fSeED/fmH6aHgdAdMfknkFfRzWzlGLvwO8fg4kDcBbiOFWE5OsJ7Ab66k+
	xM2EqMR9E73Wj3ZNUJcOxADZOa21b/OWraK27+/7qRj7BH0xwkA8M8aWY2lFiAH/CfCvSS
	TFFseQKTVmqVah6Phx1sEDtQeVowsf3reOJiKc9CHDJb6E/lq2fMKbMA/gBK9w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Han Xu <han.xu@nxp.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Maarten Zanders <maarten@zanders.be>, imx@lists.linux.dev, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
References: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: gpmi: fix probe error path when
 CONFIG_PM=N
Message-Id: <179642003977.1379194.1003164695227509827.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:59 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 26 Nov 2026 21:32:39 +0800, Yige Jiang wrote:
> With CONFIG_PM disabled, gpmi_nand_probe() enables the clocks by hand
> and gpmi_nand_remove() disables them again, but the probe error path
> was not updated to match:
> 
> - if gpmi_init() or gpmi_nand_init() fails, exit_nfc_init releases the
>   DMA channel but leaves the clocks prepared and enabled, so every
>   failed probe attempt adds another enable count;
> - if gpmi_enable_clk() fails, the jump to exit_acquire_resources skips
>   release_resources(), so the DMA channel taken by acquire_resources()
>   is never released.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: gpmi: fix probe error path when CONFIG_PM=N
      commit: 04b9a8f1a110fc5043d19ac15cfac90f6d3bd9b2

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

