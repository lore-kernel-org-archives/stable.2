Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061120;
	b=DgkY+B1QyoUkraSBJHMK91sK5h3DrqyqURqdcmBP+mck9pNr2X2T3kEbmHcsF934i9Lz
	 6GJ6gWXWCe5vwEJO4ew7lKzNDlXr8JGOjUvMf6YMI9kxoKrF77iXjjkEO8sG2sCxb41lm
	 azHagm7pNs8sNvMRjjKsRcxLBYD/EaODitg5q0ePe080sym0OTZptXEHMUxNCcby1zrTU
	 O4JBLg6FpX7SbtszDdnDW9F6pe5pJYryAtlvDR07SQxP+WmJUn6UhQSkEz2EP9fjIUcCu
	 EPsN7AB7HjoAOWN6S1ewb9dmAXE1fwahbgdM7fIJfv/n/5mfG16I8dGrikr0pxdy0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061120;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=Ph/vQNIyUX0KHlO3BV5AWBaKlsu5hT4dTipC6XGnsKo=;
	b=Ys1JuYgPtnubl3JHN3ubfNulBK8XjLZG6nBGt4Pa0j7KPh5AYr8wM/WczAFzG+VahuB2
	 u/O/3GdrjZFda3yQe18AEkOAWW/j1swRKoHSnawRmPEADFjYkoHrYpmhN3SGpr5pH1bXy
	 FC+XNxJMixK4sRpIxIEs42vE/9U8Eln+BHSJW1gbrrlzPduGBD3dQ0hqZTTrp/4YMQQyI
	 KX8GOYMU29MTxGGbSB0Rx+rjOL38oRT20/NpR3aLGhgretLtn7RuzOxQYuSRBPVJAhZFC
	 tYElAAiX2ANZe85GhaY8sn9118ofgS2EgoN6wiWuPR/vM6Cijh4rkTSV4IcpiyZazsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OL0bm+QV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592F5606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 592F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OL0bm+QV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 71428C2AC67;
	Mon, 30 Nov 2026 17:52:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C8186007C;
	Mon, 30 Nov 2026 17:51:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9441511EA0560;
	Mon, 30 Nov 2026 18:51:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796061113; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ph/vQNIyUX0KHlO3BV5AWBaKlsu5hT4dTipC6XGnsKo=;
	b=OL0bm+QV79RjrjCfYVO83S36gBTCfc8L4+nqwUQ3wQUn1m/gvVlC4OEyynKcuWR1g6bV9v
	tRpzE8S+roVyN9FdPMlJmAm3lTbqRpQSXGnLLIi1Qs1KrwxPtD2XVis/2ChuKy7bRUOXCc
	Pw6KdTXTPPejSiJwUlxTEqIUN7FZUufbESkVkQEMUKseS4KcER6bDvcgNY12I4S5Z3a1Ut
	SRIDfhb2wi0z50jB9ReVc068pVElFQhA/fAkyvhteCAtLPvPQAmHaDDFgpWUQ+CzjCGg5x
	WGQUdGbdZdc166kWo9R7A6jhj07KRDEXcShJ1utKSqitst4O5oWDEaX4BBY+gA==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set
 CPLD GPIO OUT not function mode
From: Thomas Richard <thomas.richard@bootlin.com>
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
 Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
 <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
Date: Mon, 30 Nov 2026 18:51:36 +0100
Message-Id: <179606109674.3952238.833783133634181034.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 30 Nov 2026 19:25:37 +0800, Gary Wang <is0124@gmail.com> wrote:
> The CPLD I2C pin mode setting through pinmux-select is not correct.
> Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.
> 
> Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
> i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
> with `modes` to prevent the value of `mode` from being 0.
> 
> [...]

Reviewed-by: Thomas Richard <thomas.richard@bootlin.com>

-- 
Best Regards,
Thomas Richard

