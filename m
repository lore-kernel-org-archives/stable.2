Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723398;
	b=zG+X9a3fVXJC6PnHaKdtbp4DqHDyoSKcUsSpPkATAAR7TOnzib/LyHsEhigB7BjiSA7L
	 YWSP+0SzI0KN/pU9h6NGxpn5UW6zwXGEUO6kOXuu8niq1ZY750PEEgs8vIARf9tzjJrvr
	 WmN2kvT6WPCtdGvo9MAjK5NQcL0wmg8m95LVRD1b0A+IVL4NW8Ecf3QByfYucoxmJ6RC4
	 ZutV+WCogoZbHjP/rP23Ci6Z4NIOP5fjgALLXKYLRJzeF/krPX3XplYV40aUowzXfeo8M
	 BiW3I4es/nOV+8AKjtLLM1VZ1r7NRarY92MB+qnpDMfb1Pops16MU61uIT1w0WPSdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723398;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=BbNOjGTrQuyR95sIB3gsJfao483ApkpU3VNPr02wp60=;
	b=lS2hrUr0JHQkghmyCgv2xfry6LuphlUk2mrHw32OWAi+7ytWh6EK61VIIoecXS3IqkMa
	 N1nY6ShSscpGFNohzC6gEuDg2AEKVfLePqqi+nYet9ZGCjO+wMt+FQHNPe77yBvx176MM
	 1wBRg3TIs6cvSIBiZmi1Oe3Pq4h+SF6HWuYkT20JfsY697D8lPKjVRO75Sgf0CQpRJBcP
	 aG5h5azZhryD5i3MWwUjU7OWV+4A7Tz3Tlff/UUazGWlv8U//vQ45svJRGb1NPC+BocDl
	 mc4jYPZKWmH+5xylJtFy7z7Du0HrMxGoc+5eNPPwcogzovWs8zreErVBSWoG/HstGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i7qqsbqi;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B25606A31D;
	Tue,  8 Dec 2026 09:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i7qqsbqi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A8D9E1A199E;
	Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 735AA60259;
	Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0B2F11EA0A2C;
	Tue, 08 Dec 2026 10:49:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796723394; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BbNOjGTrQuyR95sIB3gsJfao483ApkpU3VNPr02wp60=;
	b=i7qqsbqi1cCl1N6fZ0uZfXXeenJpiUNpt/eti1S3DdCNZxRIZqwsM3HEtMMzPDaNDqGScy
	4c2E7LaSQieg8c2SDvhEGTDfryylNsthK3Z4kHREb8QB7BGtfU2rem9jSZyI9j22ZV/Z8P
	Vd4spdvY9Agwk41wjNxXQT+XPgxF0Dik1F+O8W5GMkivy4psm66FNRrpYULyrHsSCcvEF7
	3jLC9vH48xxR6Oy6JGF1r1hbpRaLFX1+QsjSN5Vp6hppb5tlInRi1evLt57JOXInpYzu9k
	YbiOutr0Yrz+extHUheJ2CdtNwzjPB8o6Kc+AcSpKgScHtxBgny/YCb+vjEP6Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Cercueil <paul@crapouillou.net>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  linux-mips@vger.kernel.org,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 03/10] mtd: rawnand: ingenic: Bound byte offset in
 jz_nand_correct_data()
In-Reply-To: <20261207133948.3527519-4-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:56 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-4-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:49:51 +0100
Message-ID: <87fqw885kw.fsf@bootlin.com>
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

On 07/12/2026 at 13:38:56 GMT, Lee Jones <lee@kernel.org> wrote:

> jz4740_ecc_correct() compares the 9-bit Reed-Solomon symbol index
> against params->size before jz_nand_correct_data() converts the symbol
> index into a byte offset via index +=3D (index >> 3) and accesses both
> buf[index] and buf[index + 1].  For symbol indices 455..510, the scaled
> byte offset reaches or exceeds params->size and reads and writes past
> the end of buf.
>
> Pass params->size into jz_nand_correct_data() and validate both index
> and index + 1 after computing the byte offset.

But how is that possible? Isn't this one of the cases where AI is just
trying to cover 100% of the theoretical cases even though they just
cannot happen? I don't know the RS maths as well as the Hamming maths,
but with this other algorithm it's not possible, down here (inside the
correct hook), to derive a position that does not exist.

I guess it doesn't hurt, besides the decrease in readability.

Thanks,
Miqu=C3=A8l
