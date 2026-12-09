Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813825;
	b=Xe0umo96kOvBpM21NykYiE6tDQTHruphLrk0DAIqvYz4UX+6VhCyfpY0vHVvC76skgl/
	 16lcyIH5z8/ZpFRGoKuF3yynuCZb9OIBE64RwUiGEmkn7XSrUonSsc/omwo2jRFZqAK3p
	 xBPJ35SUbxuhjHtKfiowP1eLE77RrR4P7sajlKCZ9e3iCAzroFNZNiSjhyGYufpBCZ+hc
	 aoM1NAKTkycMbACDH4aGWXXzKfe9pxy7+5+YJRP3NH5C8/uuSS6aXWjeGvLBWDa2P40J2
	 9Mzwm6S3q+kwoSvDSJPgYZRw/mwoNIMWYf2Iw0+URiMUTBaTToYwXh44NEspIWv6rSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813825;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=eoJh3FhSk45iihMP0x5az0ORCAOApSE9urzHYG4HXTM=;
	b=pB35G6TnqSstJfsT75DHk/YCTO0EE6yoUut7oTqcz8AReXnDP5r2kURwU0ecpRV0cpxx
	 u95UfAU9oU6BMp42XM422Q9749BUCxB7VNJQBwIGf6QxfO8ZqBoJYmEmzvEneTXnEZkEm
	 i1lvSf0pRfO/C5BbHiYenNrgsUvZQ54E7ni+mJEA/XKWyOO5DSyo6tNW0HJFApj+f5WJl
	 AGcJVEwlsjYM6d7uviwDZ7zkx8a5wZfBe9gTbYhqofLe2Bpgq+0RH2diQvkCE7uBAbIlV
	 V7ZXkohrK8qMqpM40rknFOS6ytli4Spm/pNSc6jOVvQOUHZPkCHXMCHK2UmVyTtAxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IMMnQwyU;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC3E606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IMMnQwyU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id DC59DC08C9F;
	Wed,  9 Dec 2026 10:57:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA80E601DE;
	Wed,  9 Dec 2026 10:57:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 597BE11ED0A3E;
	Wed, 09 Dec 2026 11:56:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813821; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eoJh3FhSk45iihMP0x5az0ORCAOApSE9urzHYG4HXTM=;
	b=IMMnQwyU/nSGcqJqIsjJjQ8LxfrEFA5Ymk4vytUeGAgGUxG/XjJst6JuKLitQBUgR5XdR0
	1n4icuqcwhMXfY9wkygPDALUTtCK35+X8YzB7WHdVi0Ndg/zEmiCvTzjKN1WdILBtWSUOF
	O7hGt98N58maT38vJbyNkWjJSTRdUiNb95wP5akDYIaO944nSvg0Fpi598UaKwZrYme+hh
	xH7dIfXRVknr+SltvkWNygicf/09+pAtx+87kGf56dCODKLvDt37tXRunUmw/CcYAV4duZ
	X/LIabNjH/YMKX9LDhTaDLg6TNjwK7d2oMnpdG40mLBTCxuM0SX5pI4qYpx1Ww==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
References: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: r852: disable the engine when card
 registration fails
Message-Id: <179681381889.2410270.15797964450654720167.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:56:58 +0100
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

On Fri, 04 Dec 2026 15:26:58 -0700, James Hilliard wrote:
> r852_register_nand_device() enables the NAND engine before scanning and
> registering the card. If sm_register_device() or device_create_file()
> fails, the error path leaves the engine enabled while card_registered
> remains clear.
> 
> A subsequent removal work item sees no registered card and skips
> unregistration. The device removal path also returns immediately from
> r852_unregister_nand_device() in this state, so neither path disables
> the engine.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: r852: disable the engine when card registration fails
      commit: 0f5bd326e7ad0e23c2a96805c6a6779d0aa9508c

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

