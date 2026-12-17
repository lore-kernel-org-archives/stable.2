Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506774;
	b=Z5FXSHlpfHj50vZFNlnIeYCodS19rWOnUZdiJvXi+M/kLft2xXOFmUwnak4awwDvUHi8
	 naLDBUXhYN3t4b96H7UBhrdWu6HiFIu6c8b2DNbJk/GlzUTxImqWFoBanR/ejXXGvM2XX
	 R8IEV7LRirlE5S/UhWRr62xNY7V6xUkhn6oa3PDNVIN68GTwZtopGd4WVv0LNLdzIXsY8
	 +m6y1SXV4RoXDxGU7X/RDubCJr4DhGphIhmIRP205H0CUPrBHtVZt35URn3ySTRqiSBuY
	 lFofpfnWKj7KOrFRzdfcT0QixdIRgYyXTztT2S2jTMfHruBpZoy5zfP42QhRUx2dMDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506774;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=how/q0nHjWAlwOPm5hD7zu59YDXVYX0d6ZNVKbf+ELc=;
	b=IJyab5Py4cfDmxSFKQy8N6P+pP9MJHvUeGfdRF05cXKC0CS30v4KhSGgKeC/eEd4/mgz
	 wWm/QfXXn+VpZMIF6xMAVCVhQbNGqDqoD/kkyXDs6BDrH/yZwzw3MD2zknJfWcZK0WF9y
	 IGvXpzFB3OGKCmJD8X59VcyosQpVzQO6Zhzny6IkjT4VIz5rPhkCUTlTGecw1ZzuocLWW
	 WpZPzP4FvJCipUVuuzoryDuWkfGxerPqpS+HQh9hIqmAOi0KOUudh97F6HNjc/RLmaYML
	 NjJgQqz5Gn9gHJEDUAmtrmGKSLYPRgvCctbPreBCWj4vQwP13HTDKce9kGVmPolu8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="xkdE/wP/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C07E606A336
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C07E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xkdE/wP/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1C2001A1AF6;
	Thu, 17 Dec 2026 11:26:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC4A9604ED;
	Thu, 17 Dec 2026 11:26:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72840103C1F09;
	Thu, 17 Dec 2026 12:26:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506771; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=how/q0nHjWAlwOPm5hD7zu59YDXVYX0d6ZNVKbf+ELc=;
	b=xkdE/wP/mvNTavlQOlS1PKKGUtfqoo6SIN0gRNfsi25avo7lMPgCG8jDkGZSUIPPJPeG8M
	SP+LkyqiElUDsygiKxEcQklo6qSJlcYCUWUriszR9kiWqCAN9vye4qbsdiH6ISHsJmQ1zE
	7lHRI6q+Sr3S4RUW7L4dfwjIdCHN1Rbrxo9t+o+vodyH7+Sni7jC5BopGiclbo3kK6G27m
	7NCbzGX/sa/pf9d6ToiDo/FuwdVItsZF53UicygIlloecLkpp+Rd9KrMG6YzGH71LYRpog
	eSRITmISJKBIPPVOtMvkNSBrl8H2PwNMwmffF1vsnI5iDOS57mw076ti2vOauw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
Subject: Re: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Message-Id: <179750676730.120437.1951807613057850477.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:07 +0100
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

On Wed, 16 Dec 2026 10:58:25 +0100, Miquel Raynal wrote:
> Small series fixing a report dating from September on the Cadence
> controller.
> 
> 

Applied to nand/next, thanks!

[1/5] mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      commit: 968644bc0520f724aab50d5b4a2acd394b7bf96e
[2/5] mtd: rawnand: cadence: Only copy the delivered OOB bytes
      commit: 7cdb978f3428be125f7c4e741a639c552979fa28
[3/5] mtd: rawnand: cadence: Size the bounce buffer correctly
      commit: 8c9e6137b84870fcc29a7f702a68d7385ec5c5b8
[4/5] mtd: rawnand: cadence: Scan all chips before registering them
      commit: 2a30ff479d028e26037459efcde28b236b662d6f
[5/5] mtd: rawnand: nuvoton: Scan all chips before registering them
      commit: bb971b043c8107ec2c31b1881616195ec520a01c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

