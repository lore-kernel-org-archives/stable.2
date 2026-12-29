Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539665;
	b=nxvAws4exew5CMR0KU5Ppw88g7FXv0BuZ3bP9qQQhyGaJbX0452EbLR8+bG/b/IoSUk9
	 GEIsnLN+gpf7/lpjKkf4c70nwNqLnFLozRQ4OAae+Ny0hRqxNtnJJTsLJ48NCljf+r7pu
	 dGn7WHUmd8Feku52qqKIa57CXZ7rwZVMxUZJs7ws9/8fbl/zTP4bzpNPL8XJ3mXqHTXCB
	 TzA1892kOYqSWNcAnk2BdpfQXKh81lOYkIVfVh/aB8N4eLu6MC8mVn8yELt0znUjPQKyp
	 pv6zftsVusA0ltLHR6iwg1Km6g3AnoxIM8K7Q34Y96XUBc3kyvwd7eGS3Kqe/TLRzaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ThmRWOBXOgRixr+ounxONWAl9GXapWWe1ijgLRixLqA=;
	b=zKjoNpljmM3UlCE5GtU7QfmjozBuBORLLbX8twB78RSshqMJD4ZtaL3gqWYEbViXFCJ6
	 NKMmNwVEHAnMEThb/orTQrJTl21poWbJIDFOu/fpw61hFvMX3hBGbxxitAifezoE8aCDJ
	 B7HsxEWaKBDqn0T1lOOdeKax160Br6EAJSjF/yS5F4OsVoaUU1hou9PC+2LPGzmXmQ2D+
	 kqlLnLgRxFaSCfcvc4lm7telCpQBOF+b0p6HSIhnEwY3avBm6y4XKkD5NycH7JA3MIFEX
	 zW8EiZYNJrbn+yeXLQbKGml/uiY5UDeJT+cUBJSoGTySC24F651cOT1HizCDttou4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y1yzr4PU;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BED606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y1yzr4PU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1CFED1A1C92;
	Tue, 29 Dec 2026 10:21:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3AAF60772;
	Tue, 29 Dec 2026 10:21:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9280911550051;
	Tue, 29 Dec 2026 11:20:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798539662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ThmRWOBXOgRixr+ounxONWAl9GXapWWe1ijgLRixLqA=;
	b=y1yzr4PUNAI48jATAIcg8UsnPP+b9ppHyh8UKWaNbZbGNZ9PzkkDV+VNQfb2arKM2wgrFt
	6GvW0bGJ0qR+rVdkD0LJYvvUaAeKujzYu18jL7lPRcsc4/Zn65cKslAXieBPEXDCtQhVWp
	Pw05Hr73de/+mOprllBnniqnlF2mV13XM2hY9SEO/uy2cDa8UQ3TmJT2FaPs4+So/oI3+P
	4oosaXxEzaOfhxaNQ46MtLpJjPZHgjF3zbZnNz9xv6NW04hLNI+NoQuroP1FsEmkmMkgu/
	cLrZTr7Xj3MLZmHv2gNljz4vwuCr73eSfo+0WXCHc1iafrOif19UU3xyQs0T/Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Russell King <linux@armlinux.org.uk>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Nhat Tran <nhat.tranminhk2@gmail.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
References: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
Subject: Re: [PATCH] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ
 disable
Message-Id: <179853965539.100768.2702961722540189133.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:55 +0100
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
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Fri, 20 Nov 2026 22:00:04 +0700, Nhat Tran wrote:
> The CEC oscillator calibration pulses the TDA998x interrupt line low for
> 10ms through the "nxp,calib" GPIO. Before driving the line,
> tda998x_cec_calibration() calls disable_irq() so that gpiolib allows the
> GPIO, which is also used as an interrupt, to be switched to an output.
> 
> gpiolib only allows that once the interrupt is actually disabled at the
> GPIO controller. Since commit a8173820f441 ("gpio: gpiolib: Allow GPIO
> IRQs to lazy disable"), disable_irq() is lazy on GPIO controllers that
> do not implement .irq_disable, such as gpio-omap: the line is not masked
> and gpiolib still considers the interrupt enabled. The direction change
> is refused and the calibration pulse is never generated. On a
> BeagleBone Black this happens on every boot:
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ disable
      commit: 02f79240cc07b436ce79e352ccbfdf80eb0396c3

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


