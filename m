Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505911;
	b=A0ifOT5Ql3Nu8cEBQnf9e4kUsRxcu51vhKMttsm5APddTx2GB0STdO/zPn7ee7e6usko
	 dcmFfMBFkuLh74ZDLS3buu0zYkoN4c9Sdqq7HokoNGJ99TmEE9/ZQePhUFe5MPzm1075z
	 zMWKvUBSA0iGI5Iuh69AlcJTf1zd6YSDRTZIpnfNFpn9MXpWFO6zLi7QrEv+k53uub3XA
	 hZnawgioXB3oBCX7AfModE33OZWclrNS3016pF+RvlgWZzk7mHx5WFNp726vvAxsGYgpr
	 VjdIeVWbPoCFrlDq8G3Y+vFJ/ABs6tIQidAqFDqkf95xIg+ZFlAjUpQLC/Mut8+RFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505911;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=uEbAUalh0GYF4g5wVcU+PbQEYEoLBaDoOXCB9vCGHuE=;
	b=A6PhOMkPAb68eZrwSBul3WT+OgAteiY9vWJWo0lIWNcbQOrQgw5STc8z6nI7aGud5Fa1
	 RX+dZeQYL96Ycv7hTOP0ofGGiKZs5GYRqQ/EBgwKdzXqeemjQhdja+h/25g2GfWToocCp
	 0+muoJ2owxUk4cC3u8THQiEFZeygckCJ8enL+rD4kc2GUAkypY5xWW8W82DGqivS7FHHO
	 PSBLbizAg6vC17rhsjnFLLrFserUh79eBmoEUPnHWdF+IXFKrtILvpMTXbxXnH+3B91qd
	 2e2jikRurgPNfEWYKPfPxtKbdE+xxczkuzjdKbglGssvzShG9J8N+mTzWMaezDl4NBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FVGUOpO4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DE8606A31D;
	Thu, 17 Dec 2026 11:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FVGUOpO4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CF4C34E419FF;
	Thu, 17 Dec 2026 11:11:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A561E604ED;
	Thu, 17 Dec 2026 11:11:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9287103C1F6E;
	Thu, 17 Dec 2026 12:11:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uEbAUalh0GYF4g5wVcU+PbQEYEoLBaDoOXCB9vCGHuE=;
	b=FVGUOpO4DJO0Xt1znxYC5EasCEvF6cXOUNZMkOiV2plwzsKwfCHHLbKCAdFd/cl7yszwyb
	rzupRwTjkQpJq/t6go0lOrpsd9KzqmDZbAxxLLJv6YmbsE7t02ol4sstKevDT4L8xL0s8/
	8WL4G3Cb0NrdISIrHUd6Issr4CjzFKx0sN1ZMC3PsPWf1m7Y2sEl8kJjZAdBYDu9qo2Jwp
	BqUI4YQXFoax/Y63XC4WtpP1pmb+3SMcvoYElL1f4RNTJq1x/uyYJGMSx27EaHSAG5c2ZC
	hzP9B9KjtPIJ7lKeBNaawewZp9IhycHVjsgeT8P1a/4gNhQBUUna3UynernhcA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
References: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] mtd: spear_smi: initialize the wait queue before
 requesting the IRQ
Message-Id: <179750590561.94611.13142303744562305033.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:11:45 +0100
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

On Sun, 13 Dec 2026 22:37:01 +0800, Yuanfu Xie wrote:
> devm_request_irq() starts the interrupt before cmd_complete is
> initialized, so a pending SMI interrupt left by the bootloader runs
> spear_smi_int_handler() and wakes an all-zero wait queue.  Initialize
> the mutex, wait queue and hardware before requesting the IRQ.
> 
> 

Applied to mtd/next, thanks!

[1/1] mtd: spear_smi: initialize the wait queue before requesting the IRQ
      commit: 714477f6119df563d305f4e231a12bda5e812cbb

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

