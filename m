Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898718;
	b=5axZ4QRMqBHoIRK0qijHB1HzEXjkdm5NBemVkRa5Y2kreHXUhcG2+/LOFNwc5FqrMVeJ
	 1W7KgR0aqEkRUx7IhPa7Ku5k0nZwCtBQcfzhQPedyWttYM90tHBKb62Lvx4PGToOku/hT
	 5vjOIxrkqDW9b1MbQtIRe5KSip4jK94RPDJ6NbxGABMr/+DYn4M9VTVRMT59F+biUJCTp
	 pu8nt6kbLhUIU7PFuUx4FjBKSLnCdpQr4kFWbEW8CZLRLbYbWyrFl4m2Zfi0ZXFW4/npy
	 JRMj/GMOwlM76YSwIS3othGbZuu4kIR4BQBxyQ7rebLQ9RcuhjcPOei30QoMGxMTWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898718;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=TAm2lSCQxPdxdJiRcgFtCihtEWJ4qVLqk3xNLFdikxA=;
	b=QhgBjZBmyMG4NhqLx8vKHmxY9+PTU8bx+Xn8/Tq6TZaB7JRaZ9ouaYGGJQpubv3qsz0o
	 DbpJ7uAMir/j6GtY6Tr3+36y9Yok7czlsnYkieWdz8zpUeKqNsNCoHcASjaAuoWy7ua7E
	 CAuh3AF1/PpgY4fBAvyJ+X6qsInhQ8zKJuASJ4OjWrGG8kq3CmuJIo+jlZWCSBFx+EDpD
	 +0R+IboT9X+V7VY7RbdrWmFl6fnf5+E6QRk3npRQqMlccxwS6KX/PCV4XtG8hui32XHET
	 B1cau5HL0xRnMI9vOMq/VlloSJxOMC8CKw9X3pOOKpDr3W2OdIQOTb2/KzuFEHj96EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I52hilid;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6342B606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6342B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I52hilid
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B5F29C08CB7;
	Thu, 10 Dec 2026 10:32:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 44F4E604ED;
	Thu, 10 Dec 2026 10:31:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9DF0311ED273A;
	Thu, 10 Dec 2026 11:31:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898711; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TAm2lSCQxPdxdJiRcgFtCihtEWJ4qVLqk3xNLFdikxA=;
	b=I52hilid9gCMibSeClFutRW8PoZUU8kdMc8HKxlJDYpkHyyn5p9Q/rVyco/nyeqaXAfXg3
	7YQN9UOzYQ7P0ggW7Fc/g8NTuzV1dMI4Ujqg2i7S6uA1bW3xn2mVJOByCzldhugzMXYpno
	8PPXfTJszgCpDm8gE4uBr3y4i0LNM0SuniYvmpjIdV2viTfxL/9dRvDjC8sz+uJUBnhbgo
	32lSs+bp4ukt/Lz9VJqGvsmJSnSBS3SwzaH4w2wqEIcGFF4wVlYP3NqI6GQtJqFNstTYlj
	SUBmiFxzbnbp8sa5+gFwXxipyMpMZrAVjCBNzPeI7EUfU/1cT1pp9aZEZnpqfQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  gregory.clement@bootlin.com,
  maxime.chevallier@bootlin.com,  thomas.richard@bootlin.com,  Cheng Ming
 Lin <linchengming884@gmail.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com> (Paul
	Cercueil's message of "Thu, 10 Dec 2026 11:22:50 +0100")
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 11:31:45 +0100
Message-ID: <8733s51l66.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 10/12/2026 at 11:22:50 +01, Paul Cercueil <paul.cercueil@bootlin.com> wrote:

> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.
>
> Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
