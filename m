Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420048;
	b=OJTVEDPZRS477NgarvIetxrCDsQSt4MUP9xFk/CwWcy8/3BVUEgiqRYncmgvZKiDiklV
	 POVg0eP1KXScdlTwOzaUVDZCjZYSvfvnctpJlKOeVUZsm3f1Z3jyXEB4ms8ERLEMwiddD
	 2H3yuUtxvnN/tFa0yx1sj9FEyD8Xu6Ii3XvaeCNKxkymVP7B10vtbhXZajD/G0D1fV34/
	 Cvze0QLb53YYdDfU9Q+saRP3Hy9fxlsZWuJtdJgOu6sXcKkwrhDbpAmUpdhZ3cB0hUtwE
	 CMqNtMVsmz2K7/Ye0ImQtH/7yxxSmaCqn+vsJ04eN/IoY+uVlL3dg7IXMr9V8SdOBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420048;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=LA40KJvIhNGZS7H8PPlVr16inDxCtT5GXTkQCNfK0u0=;
	b=x7hR4sRg/j9ULnkK18hmaGhpQXIif16DB0/Rex2dP+1rXRrRWZry8htD91+NFwAfajw4
	 rzGtz4gtVKoz61LvK/nmMLFzlK126/Rq02irIIeqgqfllUVzK3lcG9UQ0a2Ky57nZdquC
	 kUA6vPv3CezLq8nSRPFqe+EqBLBL3LjsBMs1pIxabg9zqZQmtzmuRIDGyk18IJWTeC39S
	 rb4pql37Jx4bs+pN93xteh5i2BAuhg13HYXtLQhqtvmaUMNyX/hOw9hP4/16emlLpRSOW
	 qkxkyKOTgW9tkgxlf/iVcXmlq9uPIur0fYHNxVazLeNNzaEbfMeGc120t7QrRAsIhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tGRUo4as;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50140606A330;
	Fri,  4 Dec 2026 21:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50140606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tGRUo4as
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 228761A1957;
	Fri,  4 Dec 2026 21:34:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E4D44603C4;
	Fri,  4 Dec 2026 21:34:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07A3711EA1870;
	Fri, 04 Dec 2026 22:34:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420045; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LA40KJvIhNGZS7H8PPlVr16inDxCtT5GXTkQCNfK0u0=;
	b=tGRUo4asa4/ywyNgT4B0zGckqRmjnJM6mNrM3vcbZ3TBYP42z+wQv3mfw9+bEaJcN0RNHl
	EyYdjikm8fDks+JKFMW8CGzCgIM7qz5NOKKb3nyC3hvQBbzZkFF++VqE+Hbvh+L747Zgce
	qY8gyFxcND2+twm9jSu+8AhO37P8RlcpPvorg6oPNdJdElPKbt6fO82z+GyjHbJGqhmylu
	kGAHrhm/UONqWzyuNICuSiXUabDutGfETSV7ZdkvdCyTDufBgj2paA+qORUHdNVJ/MvgH9
	0sKAF9da1K425qOFUt3Sf6mGQpGjIZykC5CjwpKDtzNvgDO6OHw/2pk0fLXdLg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
References: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: tegra: drain the IRQ before disabling
 the clock
Message-Id: <179642004367.1379194.3960243015518093180.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:03 +0100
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

On Sun, 29 Nov 2026 00:56:38 -0700, James Hilliard wrote:
> On unbind or a late probe failure, the NAND clock is disabled before
> devres releases the IRQ. The handler signals command and DMA completion
> before its final write to the interrupt-status register, so it can still
> access the controller after the clock has stopped.
> 
> Register the runtime PM cleanup before requesting the IRQ. Devres then
> frees the exclusive IRQ and waits for any running handler before dropping
> the PM reference, on both removal and probe failure.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: tegra: drain the IRQ before disabling the clock
      commit: d12bef3b9649bfe73cbd250c3a7a3764835abe8f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

