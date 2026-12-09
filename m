Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813831;
	b=dulYO4VsitFwsZ3Ekmr3SOXtYdj0hA5ptNTVvamt3EWQ3frCaKxcBJegExsKc5rrMbcR
	 vQivQmfT0SoJlfg3gQILJGbdwFWhay0JChPppN6YAYt0wJJtFyUhpfNIeIMOeDLlLMjmZ
	 KzrcjzWRijCY6e58pn870c+IZhtMxTzVuMofOWw9I8mE+Iunhrh995QQd/H0n18TA/DRx
	 mH7MgG5yotuXrfJA55w1k8wrTWXackHWEWLlcZ0sH34nKAegRegmXPzORnyU40pVipeEY
	 615xACG9ptHsqzgUMHWOLnizsi8I7AFMYeMFCOPu0CS0l7UqFWxxmnIGbq7H2jzvtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813831;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=mF1HOQFCDCzCLCxiSBDEBLH9hfWljJwY+18T3l7gmdg=;
	b=5s3PDo/8KN7XZB1wvkq1Br8mt7gK1FH6vGxjQHWMd5aioC1XxvXcIxzRWqEsoiGw530J
	 r2gOLnwehRQXklArHkq0cZVwsNfVSaufLSJ2cYBocP17lytqaUEMbbfecFZ7RVT/Djg0A
	 pvklItqCZRZVvsayERNUh+J8yYg9IlrWctbra+MV4bgIPsuXUY/fs/G2A3HBqnlYOpxJJ
	 bQrCvDhEAEpalX3cBaRf5VfYtzMC0ADbtGQU/cpYubqS7hDcm3JZngGsSzFupP4/VtG31
	 JfIpubB7yDj+u1OLc5DO0kLDuUC0jqsInw+o5q/AHgHYkjSxXG2yclPingGWdp1Mg5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y4m1CWTx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BC0606A33C
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BC0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y4m1CWTx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 45F7CC08CA3;
	Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3DEC7601DE;
	Wed,  9 Dec 2026 10:57:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE40911ED0A32;
	Wed, 09 Dec 2026 11:57:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mF1HOQFCDCzCLCxiSBDEBLH9hfWljJwY+18T3l7gmdg=;
	b=y4m1CWTxwEwNveq6QbgIqJT6P2PWjkYKM8VUaFc2d35dKnvYJUyZ9HjRBNEQ6S9lfX5nag
	OKwSkbsFqIFJBERKcYJtXN3rUuwMdcQazsO/W4UVZp1F6rem9KXn7B4ClxAjcV2gB4WF1g
	V+tUdpn2vgm+vhxvQaUDz5Jc2xPV9hhcOSW/FvyiFxJK9/pIce2dYTGMxabL6DuIlZHDzM
	+CLZH30oiISVeR7LeGea2PjJW++nUOQ5aHrBV4op3+vLO6xVF8ydazSvw7kBFEpq8Mt/47
	NAQaaMiZ/nxcafEPLHpq1tighlkmmpuD7bbwy9z4S1s9a5GbOoM/uEu1u9XQEw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, Rosen Penev <rosenp@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261206044122.306763-1-rosenp@gmail.com>
References: <20261206044122.306763-1-rosenp@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: ndfc: correct ECC errors in Smart Media
 byte order
Message-Id: <179681382658.2410270.4421987539826284454.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:06 +0100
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

On Sat, 05 Dec 2026 20:41:22 -0800, Rosen Penev wrote:
> The NDFC calculates its ECC in Smart Media byte order, and since commit
> 418b2e56b8a6 ("[MTD] NAND: use SmartMedia ECC byte order for ndfc") the
> driver selects MTD_NAND_ECC_SMC (now MTD_NAND_ECC_SW_HAMMING_SMC) so the
> software Hamming code corrects errors in that order.
> 
> Commit 309600c14e36 ("mtd: rawnand: Allow selection of ECC byte ordering
> at runtime") replaced the compile time option with the
> NAND_ECC_SOFT_HAMMING_SM_ORDER flag, but sets that flag only for the
> software ECC engine. The NDFC uses the on-host engine, so
> rawnand_sw_hamming_correct() has corrected its errors in the regular
> byte order since then. That swaps the two nibbles of the faulty byte
> address within each 256-byte step: a single bit error at byte 0x01 of a
> step is "corrected" by flipping the same bit at byte 0x10. The read
> succeeds and reports corrected bitflips, but the data now has two bad
> bits instead of one. UBI then scrubs the block and writes the damaged
> data back with a valid ECC.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: ndfc: correct ECC errors in Smart Media byte order
      commit: f192338bea649e0eb08025fa2b41e538d8ae1276

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

