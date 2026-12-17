Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506758;
	b=KtNZzKOG1iOFJrPzdaPBlY0/VeQK5pHd40Jqe5DIHmWnp6SoMAC6zDLO1KW4hdoKLDUh
	 leEhAbjOBqyRwBfSfFYou8gspQINxaNe145g0YWPMFo4ZwOk50ZVi2Np0hUlmLNrHHNZn
	 fV4ZSljL+oPwPCtJcK1+9KfUED5Uj8sKCSC63F8Vzrm06UJM1IxxCmshmVFlsXIsKLJnY
	 9Fjt6ksnibC1BPzeDK78R9uCIwVaG3n/8KmZMqeKSKAlER1/icUS2hBDz3QFUEGkOLRQ4
	 MCvBIAK0wlR5qRD1wrfao2VWNBgFCUDTAt+4HglIHEMh+SPjWSe77VFKKoqO/F4wWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506758;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+PajA1KYuqWWL9xk4LLzUcKJpMQEUp+YuvumBjf05+U=;
	b=rt/jcyh6gA5Tb7MxQTkpaylARMlU4/yhDzwmYs680Iq3kMPVWVqbKFMvC5sBZ9yWfbgu
	 oBcP1Zh6iTiL00/rNrWY+vjjPMqdDl0xJjnywNliFqh2N6O+70PAKK1f2kqfRDY9iGZPm
	 iwEmhauBia4eDIJc4kpNwlh+oZjv+K0JpHFgWbyMrp+vUmXjv7zkGorwUUjl4xlhEyFuR
	 ZgYXgmLnaJ1TqDJ6N/uQxsGQEWu/0hBqNiSMu8NuDlG/8tqMe7I4pjnnDm2q/kDUBlYOX
	 aAid4CtjCt8erXt8aLSq5hGYpysj5lYHhjE+b7L+7xvVeaytvdnXPeAnobPK67wbALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H4MABXfT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F99A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F99A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H4MABXfT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 14D374E4198B;
	Thu, 17 Dec 2026 11:25:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC97D604ED;
	Thu, 17 Dec 2026 11:25:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 652EC103C1F92;
	Thu, 17 Dec 2026 12:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+PajA1KYuqWWL9xk4LLzUcKJpMQEUp+YuvumBjf05+U=;
	b=H4MABXfT0ijTOEPFZBJE5oUnH1JGYQ/dfPswaHEqPjK590vM70sxqomGKttqrM+Tkg4vBs
	CUCUMDuLcc/+3wQ08+eAHBC/vVPZZCM5jENkh/pswnqizohN4pXCv0mcq4oqsF6WvNqF+5
	VcV3GaVjkPANVIQo510pg5rdOalrReGAip0YL4ZQ1xQ9v8jiJQiyHB1+RA+X9/HT8/oVbf
	jvsjjH1pToQ/rWZpD9UDmgbPe9vx+mleolBZ/OYgg4feKkYIuG6V/btyZnNtbJKgrjVDYq
	3hWQPkQEDzrDzsMicZfiQ9oiMlF9md0uIIyAM0vgV8Ul7LjfS22VQ3C0mBBH2A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Yuansheng Yang <0xbeac@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214083424.3846701-1-0xbeac@gmail.com>
References: <20261214083424.3846701-1-0xbeac@gmail.com>
Subject: Re: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine
 configuration
Message-Id: <179750675128.120437.13881658186275744766.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:51 +0100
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

On Mon, 14 Dec 2026 16:34:24 +0800, Yuansheng Yang wrote:
> nand_ecc_sw_bch_init_ctx() assigns engine_conf to nand->ecc.ctx.priv and
> frees engine_conf along with its internal buffers on subsequent failures
> (such as nand_ecc_sw_bch_init() failure or OOB ECC layout mismatch),
> leaving nand->ecc.ctx.priv pointing to freed memory.
> 
> Callers such as raw NAND drivers that invoke nand_ecc_sw_bch_cleanup_ctx()
> on their error path then see a non-NULL nand->ecc.ctx.priv and trigger a
> use-after-free and double-free across engine_conf, bch, req_ctx, and the
> scratch buffers:
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine configuration
      commit: 0937f4b6d151899b71139facbc0cb0c3f447cc1f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

