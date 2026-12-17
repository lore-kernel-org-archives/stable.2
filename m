Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506753;
	b=dAniWx02dP1ufoCFPWWx7Cddd+XQYWwEgiPiE/pgHviRfINHFIcrengVjFuP93Yumyyg
	 BHvc1+m0HKaBoEI6PmmeLcIRqAGIJIulUmECqs05MnZXJEUeakGY0+rMpHAg6GwX5Z9aK
	 DWFPHd1sgSC35/aG2KzM0nTwMa4Atn9gGWixT3xuT/nUUO3UaAdOrV7croRTCwZay00hb
	 fiuhZfWF+OSccmOUVwiHbAGJ+BEJPBDY4KCmbf818UVms3+bsop2yGx2U1/25tIWnq2PP
	 oVOSGwcWaoxDxaPD51Lwqh6TEyEef3Z4fTnQiNSQYl6NO6aiH8Ia6G+CasHQSI+TA8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506753;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=2lA7SD5z/Kk7upZ0oFhAJRALdg/etQu0ZW9nfhM3nSg=;
	b=1BZ/ASAUu8yva0tGMmb+zHJH7P5Gj+ae0vDa9FOG53fEt/RKyQ4Tekzs7I2C1dUEDypQ
	 00pSEbrt/JWLD9dBE2g35VsViKmcDEDZ7oLGEV5xwhuzdZ4KnBaYUzoZtqOwiJDIyfAT9
	 xA9hN5w6ztCIGyQX++6em2rJ01XzdBQGP7xfjtMFvoWPXP8r26Hl693EjMS284740qX92
	 3deot2IDto8BYZ93x7/NJELOAz/ypq+9DNhJjYafgcbjOxTtxM5PQ5FPt66YmeI/6qXxq
	 y3DRc6Sc17itmp4/fchLoHHGp8uFTFUoHtKN3ojEMrc1aCLHspZDtXCZ0XwMc9Pr38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRgEFxYY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D9C606A31D;
	Thu, 17 Dec 2026 11:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRgEFxYY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D54A24E4198B;
	Thu, 17 Dec 2026 11:25:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9488604ED;
	Thu, 17 Dec 2026 11:25:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2554F103C0B34;
	Thu, 17 Dec 2026 12:25:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506747; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2lA7SD5z/Kk7upZ0oFhAJRALdg/etQu0ZW9nfhM3nSg=;
	b=wRgEFxYYFM1E2RbmmjGVv2baYu+DLcgYaIFkXbS8Q1WpIOSLXQdV8mzxEdTdtp5Fo+n/D3
	zjZSl/WzgDpRhjBINDFyI8RHgR+D+9Ra7xt4dFk+F8do+0JO1m0UR02Ge/JMwm1X3UD/He
	Z7cK0uYRK/nQOHGbrZM0MJaGcEjoJOeSvJazBa27zuWGEXRG/D03jgpJTjo77XpOf63sSA
	nJy5+ainM+IlE1wuxelH+7c/BNwOnP5nNJxDfNn111uG8Emjo10C9UnsX0Zfmy3HM1ukmX
	bLgvo0zN9EpBNT+PRCmGBXzFNalQKaPBh5Fg38Bl28qkz/w4rsmAsNwvgoIEhA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste
 IRQ handler
Message-Id: <179750674502.120437.10364917016766368825.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:45 +0100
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

On Sat, 12 Dec 2026 12:42:21 +0800, Yuanfu Xie wrote:
> flctl_probe() registers flctl_handle_flste() as a shared interrupt
> handler before flctl->pdev has been assigned.  The handler dereferences
> flctl->pdev on its first line:
> 
>     dev_err(&flctl->pdev->dev, "flste irq: %x\n",
>             readl(FLINTDMACR(flctl)));
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste IRQ handler
      commit: 89cdc469dfbf9e424b6f66fb38d677b9b556d616

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

