Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420031;
	b=5W3/2yv4hf5BfqAzgE5WSEq7UEc/s9YBNhkleg+4z1l3ztY+ctGml0Qi2EtgXRaY6zKs
	 K1PPwYtR5tn7ovtDg2ap30UHM/hCuVbyE2OwhW7M/jxN4EZVZzuMw/zu+5tNA4MuNc0FA
	 4EK0R/HBAm7sPw3OnaGs2vlb6RJggghJEqllEyM0zNEsvMEeXVAt6ZI75/MF4Q3DcOMKW
	 juDzLe8zcQyeeW1/cz96pQn5ZXVHz/Y9TtdV+K6+fvCsxZfqCvYSxDbCZEnyBcnX/JR7s
	 qh2V6awacPrEdl987e5Ud2IeIfe76nWjvKAgKdoAY5jg7h8b8wwj3NteCa60rwDK3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420031;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=RXQOZiH79BuvvhFmynjaulX+Ym849Mc7rOe0iMrEHegvOyrv6unSyzm98gtqs/INpF6H
	 KmaQDAyxLPyk5LMzLWJxGPfi62FnMyWBsw2zoHs2FnN+9lmtOVptR4lLCb5Da5kx/V1r0
	 x7YcAQqUkolsmn/n4uRA4o/qjUHr2twPgWroR/RdydPGbgYYNatskck6Cq0W7rtj6oEZ0
	 N+HhdYIWJfG84Dofl6OsToBMifcCy71kq18mWLYfJICzqNij4n5nLaL1gW1T2aohoqwNW
	 D99da39uEI+xQMHXGk3RAwiDmmTAXA/W87KxMT4xIG/fFHDhO4zvIQ2tU8JDrwujnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F773606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F773606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1112AC026DF;
	Fri,  4 Dec 2026 21:34:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12011603C4;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E5E5411EA1870;
	Fri, 04 Dec 2026 22:33:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=F+P1jyuSx6BX8OiwXhlKmzTq2f7s0Wwxse8Lu4xsjRQbttv61D30ScS0zFSVR1mbOWU0zC
	1SacYdUJk1hk6eFW89pNX9wKEIW653rjAYR+GdUIw/qCDmhNnuBukq+aKcTA2G0jT01K8/
	m8QmEqnDQ/uj9sAby6tmLsoyFgVoUDcnBxeXxB0/+6EYmuXSmEgnUTyb67rk6y8iEfMbLd
	Mdm7J27teGau0asHOYzM3hNdCCbaGCEkTtBO1/wOOaYrV0CotgFIgacwQKxCYMstOkmR4v
	WOVe9wGmbCv2JeDM42ZZqA0x7SbMizG1fuV8DGksWU907Rn4MWqoDfJHsZj6LQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
References: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: atmel: keep the HSMC clock on until
 the NFC IRQ is freed
Message-Id: <179642002749.1379194.9675713372416004917.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:47 +0100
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

On Fri, 20 Nov 2026 09:00:53 -0700, James Hilliard wrote:
> When the Atmel NAND driver is unbound on a system using the legacy DT
> binding, another device on the shared interrupt line can still cause the
> NFC handler to read registers after the HSMC clock has been disabled.
> The remove callback turns off the clock, but devres releases the IRQ
> only after the callback returns.
> 
> Register a clock cleanup action before requesting the IRQ. Devres then
> drains the handler before disabling and releasing the clock, both on
> removal and when probe fails after requesting the IRQ.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: atmel: keep the HSMC clock on until the NFC IRQ is freed
      commit: 9ac2b2ea83e06e586341c94bb7f41765db7d623f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

