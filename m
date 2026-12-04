Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420024;
	b=IvG4J6EO93c7UXb9IJTA6uzqmdltvkhT3CbzOk61zCZNDAyYsV0+jq4Y/FM/Ej8DtijU
	 wKQf06eeiU7hE2/dvf1DQpGK1PriA243Uid5mXnl0V/NBk5Tdb2yMcxGvIGdYT2fom6gB
	 Z/Pc7T5RIckD7P4blr4vt2MM7PIYmorc8RpTAZ0moDdAImLcsYSBpBw1GaZxyf9yUlaNF
	 LtpDGn2AngZ0UyxoOTQtZOzqcPCJzsNu1Wf3ODbWrsf42kNgNEYW4teXoZ+WTwuwrHwvg
	 /Rx73LAzjF4lLcg1Nt4uhayvH/G0KPX5DfOJv2FJYDNR8AmNCX1GjV+Zvrq1waYhKog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420024;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=dWnPo7wzk6JzzikWA0eKIRtxMls8VfNl+nRbMUxee8w=;
	b=xCclAGiuFTy+e4TBXNzKuaJZo6JMg8oQds7DanNzRdF8UmSeDrKDUDDDW16DMuR/rNw/
	 DZM0L82XAkmV3yH18j2L16Pe7JiOv5vS0vk8yhMx49ofo1Sn3BrjwclGJXE2LR13CYMA6
	 joWa34a5n3ZFMABp6/lHGaDiaEK1CxAuBq8lca31Zm68owUvoEK1rNES5I1NBFlZiDxJZ
	 OR6ODj2/0fxe3eTJwxdN4c1UkyHEaZYD4Dce+YLODvvU2+dgs+3UEkn10zB0dRb8KNePd
	 Y4hisDFEZ51fPwySF57rjBnCZ2r6UyBv+PGN79UN9+DY6r1p+6hVP9OGi5oc47xDUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HY9KZY6K;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE7B606A33B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE7B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HY9KZY6K
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4A0861A1943;
	Fri,  4 Dec 2026 21:33:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1FD2D603C4;
	Fri,  4 Dec 2026 21:33:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9397811EA0CC9;
	Fri, 04 Dec 2026 22:33:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dWnPo7wzk6JzzikWA0eKIRtxMls8VfNl+nRbMUxee8w=;
	b=HY9KZY6KDtXSLaHyDUDIA+rQVFpSWA/piBTDvodmlCNNvpYJ+ezeiDy2G0bCl4D3dCh+Pq
	HWw2c8SYVVW0M18I0vvEP5CBkl27o31LHtjHghf/5lO4NeNvz8RaeInFhdxcE6OZEAbgue
	kJgJrBtbtCybVuLzUR0exAndAgcBBsDMeEgBkWsTvJ76aOot7FXGpXpCEO82GCve7kbE8G
	Las9dPqslTrBCR1yuHOesH8tFuh32SUbEJWwnRrVrKBp/dQWUw2UZ8RoagmGrMrAIh7KMo
	tJP9DK0IXlKBkDzqJo7+IOmkGCGLSC/oiEO5wKrmvd4oyAzDNDmSC+YEsAz4BQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
References: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
Subject: Re: [PATCH 0/4] mtd: rawnand: restore SmartMedia setup in r852
Message-Id: <179642001918.1379194.7886280145645539511.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:39 +0100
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

On Sun, 08 Nov 2026 18:29:19 -0700, James Hilliard wrote:
> r852 installs its own NAND controller, but the shared SmartMedia setup is
> still attached to the unused legacy dummy controller. Run that setup from
> r852's attach_chip callback so the media-specific OOB layout, bad-block
> handling and page-size checks take effect. Restore the hardware-ECC
> default during probe so the PCI path selects a valid engine without a
> NAND device-tree node.
> 
> [...]

Applied to nand/next, thanks!

[1/4] mtd: rawnand: sm_common: restore the first ECC region offset
      commit: 947c468e00eec862ccccd0dd67cabc9bbd686458
[2/4] mtd: rawnand: sm_common: avoid recursive locking when marking bad blocks
      commit: f7e00d3f4a984d706a7088b0e54768f6fbd0d9b4
[3/4] mtd: rawnand: r852: use the standard OOB write operation
      commit: d8bdef80662286c5dd7db2b608583bbfd1953c4d
[4/4] mtd: rawnand: r852: restore SmartMedia and ECC initialization
      commit: cfb2d8b8cc6fa577ff0ff55f6064c5592b5f4b52

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

