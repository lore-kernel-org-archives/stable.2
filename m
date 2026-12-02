Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228087;
	b=sk3ipRs8xlomyKPmG2vCZYA8h5e2LfyRegHwLUaT26CFM2ARIJE0/CiAfA5w2oWTy8/+
	 3nBC6VvyhVdQez9tXgM8ealDt5irIQ6r51XeeVd9i1cjz16cwDN8xLb9d6os00/dV0RcO
	 yuHcO5FANEZlcNDpDitdOG4wyoO5jd9LZQIC6ml0+3nRsLVCmCUZZR8kAW9TJTtX0TKLw
	 2nKnNx+P6of3akzsmUVgIkEN7iL8hSOlv15b+aMrTWXQWp3wqQjWnzujzKwnbxz+EH4OA
	 7ISrthULd51iXIIooGSyWgzL9nNjmJ1Sd6QXLbKJ4OuvaCVZQTp/4buWRFuCpEsLuCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228087;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=utou6HMZ/TMQJhxeiWvu2EAq0oiVCHfn9qRi9yG9OxA=;
	b=N7g1LGNbrwJkvSRz7S2gJJQFAmtUcVOTDvb4jVGVJUx5//eL9MIrqzlh2jlIfbZzbi/c
	 KBgmLKhdq4AXhwPVfjzYLhSRLHncNHadVnzF2bQ9aIF3YgI03TpGNzVPBN2On8LYJFVo9
	 X+L8kPPEzIFUsj4KixBPkldQGYT/jA/bi0tnrdpxhZBUczr+OzpKm92iTLf4gPz3XJ/s3
	 ow1tS6i7JuBzH7Qoii8VrQJGjDc71i+buhfD6WaXSxJHXC3v6y9sh2ZLov/JUE49I0/wb
	 GSUeJe42vb74zsOSmgChJtd1HqVDNPV27hYY7Tg2j49vq/BPMxP5r26DJz6ZBfn8+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dDDvM9Dt;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD103606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD103606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dDDvM9Dt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E0A66C01332;
	Wed,  2 Dec 2026 16:14:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CD2786075F;
	Wed,  2 Dec 2026 16:14:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 32BCA11EA1C62;
	Wed, 02 Dec 2026 17:14:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796228080; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=utou6HMZ/TMQJhxeiWvu2EAq0oiVCHfn9qRi9yG9OxA=;
	b=dDDvM9DtTgTbwbHMorZkTXDKEGcn2aRX8REFZEQeyo+So8xay8+2IqjAM1sI83NhmR8ZnT
	umKsnuxpT0ctMGjCjHfTmStC9YNA2d72gwWaIjYz7ePIELpqBXfrwqfPAGof9MH0h/fh/E
	eC4cOC4pLzpNrsoz2CG0B2QE9tNZlLCCTSWk394hD27qrPuc+nNv6PSksdpAp1x4bjkiMh
	QuMQbZl4IGvoXimxdOnqK+EBAfQ/v6w6ffd+XHaNKLTrjkeKVEzrKR2qOp8zmNPscWZZVW
	bhZ33nqkMfLI4Hhphs7pGHUkReAqrV81nsm1TkN5iBcQ7rc9A7i3zkYNEAXoSQ==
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
Subject: Re: [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
To: Markus Haberlander <markus.haberlander@rosenberger.com>
Cc: Thomas Richard <thomas.richard@bootlin.com>, Lee Jones <lee@kernel.org>, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Date: Wed, 02 Dec 2026 17:14:19 +0100
Message-Id: <179622805945.1166865.10523662665356196774.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
> 
> Match the board vendor and name.
> 
> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
> cells.
> 
> Cc: stable@vger.kernel.org # 6.13.x
> Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>

I don't see the RB tag I sent for your v2.

-- 
Best Regards,
Thomas Richard

