Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934606;
	b=QQecRBP7AZKmtXDZX46eheDlx2WiJt6FczNcXJ3O0LdKDg2KYIAH2p2l42YZsjoKSkTm
	 zAKk9LQdL1SWFwSuJu6/KglUTxceJcCFrlZ/4lArc7Vr4lpyZcVvR8x4gMmpYeGXZMyG1
	 FFIuhIzOtvmn0aR3cn54PQH3KpKDlWD8c2Ce8pbKWlOUhxUhehNs+px7pWv0Kwc1oltiu
	 197MP7pmhtJvvHQPrCFszqgOGxv9LPNUzoN0bfgXFkrNh5gBgjClH1NjNz22mObqgxI8n
	 dYwNWCTF4uanzdHL8CUfdc3mypxR31ww9rJHtSEBbWFigNVtZcsWj+zcoY4lJvIGAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934606;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=DjBT3jZypcQSC9abWCCbFmye4Xyy7nAyDr+Pjquc0Qw=;
	b=Jp/+TVnPk15ut18DjSLCv+Qble6hmVHWWsmUY/29FTG/uW3ZskjwiCCCz50pR/cY285v
	 LvunxzLBBnEuYsjC7YbVVk60JsZ++7XygxUlQnfsOXvg5OaGR95sv5n6EgDAFKVFaHMYT
	 x4dCKzx/nrf9SnwGcpKLmO1ZRIU+og/B+htTKDXDHz/bQgDqZVI0XvIOP+vleaXdmKKin
	 Wtr84e+LDobuHmM1440kC7pSy0XmOdj2eiYD1koBMj+vcEUCidA7owU4a/o6I0aAT/Je0
	 TwjoicV8c3RVqnzCF3/yerKKMWw7LQQnYgcrzyvdTtokaZEExb/M2PWrKnWfSM1fYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qned5AWT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167A0606A31A;
	Tue, 22 Dec 2026 10:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qned5AWT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 877274E41A86;
	Tue, 22 Dec 2026 10:16:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5B992602E5;
	Tue, 22 Dec 2026 10:16:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A2D7103C1B77;
	Tue, 22 Dec 2026 11:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934603; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=DjBT3jZypcQSC9abWCCbFmye4Xyy7nAyDr+Pjquc0Qw=;
	b=qned5AWTY3/lLmPUYwgnAVdS5vNhDE5q3jhDFrMFLxcEA4bT4VOr/KEXk6PRDABVBVjnRI
	HBWcjqJssTln7lSyI/79HcTPGK+4Wyx0Ae096Nzi3QYGilBBlmdTs+APlzMbtjPY9JltKl
	ugu6F+RZ/F/nQWWM8yHgSrD/PJtMMhZiI+dTfo+QRqH1iyV9TmoKjD3i/TVQ50iJZbvy5a
	QsdlqVYT3HuK95cU0F5iWeDNkhic7UwaXGynWm767NO5OZZIf7qkqK6WpEetBU0WXuJlJW
	mdzbo5Qg6PDEC3f5df8hQUpre5wN8+huKfm6b9Kzx1kxY4IKk9fmEsBNLZUhQg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Liu Chao
 <liuc63@xiaopeng.com>
Subject: Re: [PATCH 1/2] mtd: rawnand: nuvoton: reject invalid BCH error counts
In-Reply-To: <20261222100116.76262-2-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:15 +0800")
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
	<20261222100116.76262-2-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:16:39 +0100
Message-ID: <87ld5h8vso.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 22/12/2026 at 18:01:15 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> ma35_nfi_ecc_check() takes the error count from the controller status
> register, masks it with ECC_ERR_CNT_MASK (GENMASK(4, 0), so it reaches
> 31) and passes it to ma35_nfi_correct() unchecked:
>
> 	cnt =3D (status >> 2) & ECC_ERR_CNT_MASK;
> 	ma35_nfi_correct(chip, j * 4 + i, cnt, addr);
> 	maxbitflips =3D max_t(u32, maxbitflips, cnt);
> 	mtd->ecc_stats.corrected +=3D cnt;
>
> ma35_nfi_correct() fills temp_data[] and temp_addr[], 24 entries each,
> from that count and then walks err_cnt of them, so a count above 24
> reads both arrays past the end and uses uninitialized stack words as
> correction offsets and values; the count is also recorded as corrected
> bitflips, although the driver only supports BCH strengths of 8, 12 and
> 24.

That's hardware. Unless we have proof that the hardware is buggy, there
is no reason to do that. The controller can only be configured to
correct up to 24 bitflips, so it won't return a bigger number. We need 5
bits to store this value, that's why we read 5 bits.

This is an LLM hallucinating because it does not understand the physical
world.

Thanks,
Miqu=C3=A8l
