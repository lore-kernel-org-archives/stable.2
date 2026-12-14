Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253079;
	b=QE1Db9zsObB6mm54jutf03m06sOD23X9VqKXV1LkE7RDE+3zXrcvc02rIcRtRBHDCR2b
	 LAhAYRvkDpMI9WvbpKs5Tcgpn+JGhIOc31gZ8f6qNa0/c0kRjsvFGDuGLhMaLZLsYlVZy
	 IulWbGFOeYvPbchOOVHSr2V0foOQS4/JEYANxurza/Th7FJ3AaX+oifTTPAeRL31/iCTq
	 unm+hlZw7TopTK3yzRg8JGFITBCfqIvUveUGHJzg8cpgTuvnysBYmXr6sYjIAem+/FF/K
	 kYfAuvOiwKptt8hAXLjUKhAt2ckaUW7q1js2D1YEZqVDXUIVabCRjFNqdu42Dpa1NtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253079;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ot3Q9OWoNf7Lp9d3ScKKVxcQh6euJXhXSGic1uIsHbE=;
	b=QKfZV7RlEUSw43UAeed1SS4BLFlFDXEAQApNCPgmqR0yq0Lww7SxFEuuoH6Sj/jDnlZg
	 6zfY3TW+iiY+LDLh6ZtKYKGrbM3PJHap7ZjzIg3S3lyA8DIGQgIw0ITKi8BwTDLQa/Blj
	 qgrYM/vcfVpi7gFxoLMJ4FJ7M/bsrQfDF8okbQfFGaWs5jI8eQTC9oKhAA6lNFosXw05N
	 9VEbwAePxEBhIbriN3cf/IYYO0MMZ699P9GNdb2sKVLyDZB45ENEFrAIys9KUSOFaeGmf
	 Z13g7yg0vHuW9KOaUpIluADlQuGOa2PTu2aXne7VUVAcj7qMZ+wrXo+lpnsHTJVbc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flslUZUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AB6606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flslUZUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7D91F01563;
	Mon, 14 Dec 2026 12:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253079;
	bh=ot3Q9OWoNf7Lp9d3ScKKVxcQh6euJXhXSGic1uIsHbE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=flslUZUkLPV/0DAVtM3k38Oe2D0iyAmZQKLjv4ZOn12UkzRtOnkwibpZqU3fbbjIc
	 VIJQD5dfpn7D7GoTYmmkNRTja1UMitU8R9pxCnRBtl/RZAX7CPYmgpWOql4E6lJP9b
	 pfcEkpkJpNs71bCTq5WSGhfc6MlKCGxxXnymm5Kc5ccdHSm9+8J7IS0pGYOo80uQoQ
	 fTm7pLhUxQXPMq/o2cdhQmVyq3tDrVVcEqrEqooQ21bgbzOlnS29q7vcdzEpyaEro/
	 Lt8SkVtkLBliHMkaEBH9VELCOOyTfXiCPchCt0EUKp1Im7oeL6qmbrmJRfOn3K7CkM
	 gI6kG3ECVEdBw==
From: Michael Walle <mwalle@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Paul Cercueil <paul.cercueil@bootlin.com>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 linux-mtd@lists.infradead.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
 thomas.richard@bootlin.com, Cheng Ming Lin <linchengming884@gmail.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Message-Id: <179725307602.416080.14257915741221486773.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:57:56 +0100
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
X-Mailer: b4 0.16.0


On Thu, 10 Dec 2026 11:22:50 +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.

Applied, thanks!

[1/1] mtd: spi-nor: Ignore octal PP bits on < JESD216C
      commit: d5cc31c0bd01091cb4cb75b7951138086a35fbfc

Best regards,
-- 
Michael Walle <mwalle@kernel.org>

