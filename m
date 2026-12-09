Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809870;
	b=uY20bwMgVYrlW14tWDSOUONjSJZK71Rm3UgODETlyOCS1YZEvkWynsQXZfXJZ6uEdHzU
	 s73eXJIkcOW/zJqCCOh2tvSrDKc4WMNqPBaKTGlMLIuj+iZRarBdCACyGKgexG87isvUo
	 oEDdIG/grRtrix8h4Bkt3mQPBaFbVU5ttQz5io0dJutisaumCGf8jGNiE1AzltIbrF6Zf
	 j6m6ty+vpyyYvtZXHdR4xM6x5fixXRWxYYZEG6eDS/34ohhX5f4fhwM4FRklQj0Raqgs0
	 oYGWXY0aSZqPub2zb+zhXgj+rtwW0JkOYr7pc+CmA49zPlXfnG8aT+YjH7nfxeSDOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809870;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=wEopVdmwdHX7JDpIt1drJBCvGDuQp5OJG4n1lTBiARI=;
	b=Oo0Pnv94tGyLI+q8KrvQXv0fIvT/Kzmqia6gMOsNbBcLr1vXzjozyaOVmNCR485lojvZ
	 0TyyolmrGMEcYmexA/AFxytFBz/w1QrgX/9t5sOOk9CsHyzgArV8oxCEr2TpD+fB4CB1t
	 LDJW3lbZdGK8nV0YZDTvA8kjXrN/L1GxX0L5pmmjIfOenio4U6laCLUUd+zGUttgoXcIw
	 8RGHBcdZ2ko7nm8i0BEERQRwfQw0ES2UN9TB4fUwxCAwfk3zCUorR7kANZUmcuyv+LtQY
	 wpoNCQ8NgJiYx7Xv1HByJb9GlxwfNFFm+ftUXHXTPuijU6er5xEmkICLdZ1HYWzyMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vg02laAq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F933606A334;
	Wed,  9 Dec 2026 09:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F933606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vg02laAq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7643F1A19E7;
	Wed,  9 Dec 2026 09:51:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4202F601DE;
	Wed,  9 Dec 2026 09:51:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F26C911ED02E5;
	Wed, 09 Dec 2026 10:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809861; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=wEopVdmwdHX7JDpIt1drJBCvGDuQp5OJG4n1lTBiARI=;
	b=vg02laAqHbndBIYv9grlD7Oi4kUhdl4/E+hMBJZPrR3X3GLmotofoeVtqANX4mRvuAIFrY
	oE5cEtyp50n4CnneyVAVxdHvNGS9LVUlZ5wpHNMbBmfi1iU6lgFfg16hD5+jIR49jPe+dz
	Fp+RLJR9YDvh3hJ5tq7dw/XS5hUMPEkfh4y/tSeNz01T1za9qBgSGwnrlGJhhgHqII82kn
	/9O1kfU2vvoX/Sd4hhoupqw5shj7VRxW7WWtUbLNWGvFFtZlP44svofwFXPf4XZj9Bu2lS
	wW+Lm3k+f8StzIVvfnXsGGGNa93hegPInCZGyIcBTqRoZC9isXDooL6t+uAXSw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] mtdchar: keep data and OOB aligned across ioctl
 chunks
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
	(James Hilliard's message of "Wed, 09 Dec 2026 00:08:02 -0700")
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:50:58 +0100
Message-ID: <87v7524wal.fsf@bootlin.com>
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

On 09/12/2026 at 00:08:02 -07, James Hilliard <james.hilliard1@gmail.com> wrote:

> MEMREAD and MEMWRITE split a request into chunks of at most erasesize
> bytes of data and of OOB, and advance the flash offset by the data bytes
> each chunk transfers. Two cases leave the spare bytes out of step with
> the pages they belong to.
>
> On SPI-NAND, an intermediate MEMREAD chunk whose spare bytes cover more
> pages than its data also reads spare areas past its last data page, and
> the next chunk reads them again. Patch 1 stops the spare bytes of each
> intermediate read chunk at its last data page, as adjust_oob_length()
> already does for MEMWRITE.
>
> An OOB-only request transfers no data, so every chunk of a request
> larger than erasesize bytes starts at the same page. Patch 2 advances
> such requests by the pages whose spare areas each chunk transferred.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>
> ---
> Changes in v5:
> - Limit the series to the two failures reachable with in-tree drivers.
>   Patch 1 is the v1 change that stops the spare bytes of intermediate
>   MEMREAD chunks at their last data page. Patch 2 advances OOB-only
>   requests by the pages they transferred.
> - Drop all other patches and the DiskOnChip G3 and OneNAND
>   prerequisites.

I wasn't bothered too much by those. Can you reintegrate them? Also the
mtd concat thing might also be broken on this regard, I'm fine fixing
those, that's not the problem. I just don't want patches fixing issues
which are not reachable.
