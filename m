Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895620;
	b=ztoEN/e4QcMDMM4GihdU+lHNTtVyeeG8R9fFSrbqcGcsoDH9DVHhvzjXPZ6yoCgLOrgp
	 0YjuOkBrTtisjyP72ihadBrDcNRM1pmaP9yskUt9lK2N53ybqIBsfV9mYHFp5m22cgI8w
	 y1iSzg/ECdQllKBtudKLn/bIKIHN+7sxCOUgIEzG7HDdKbG5NwSqV7jkoNDzdmbYYnypb
	 fJWnDVzL83IyfHC24WvtBxqimTPRUm804Y6Jx2i5xM0lgBG9ELTeP4kQ+baStrLHafjFM
	 aNIAJp2BpAZ3Grp7VpIFJz0aCeUBXrF04RaXKgt+2AIJqfvmFKKZ0dW5pOW04tzYtKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895620;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=n2w4Gi7PHLb2I5woPLIS+4TNieuVjYSEeURmffo5oELL6QAYypvdS0hSTk+fg9MCsFv9
	 jUiUopVQHJh+ckWMcLlB85fqjODoGqIAWdYzYp8JMNJTdnQ3OO8K9mZ9YnFtvp0kkjyYt
	 IUuFvpBUJFXu0fB7PD9Qa8EZx5QDQ+qg+4/ANqZMhmSuouBLSVbl8jjeJcXbp4SR3iACM
	 FRVgryqB3QWG8ZjiRVInwUrjhwqJbbv4kESuIIpBq5k9xryjBCPzf3C51wBV5LNGEQo7l
	 SXnUtl/LTmhnQ16t5rW5Po8XG69jMNbpSgS9FYcvNVwv/O+q20nICN12UlsDfGDgogw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B51606A31A;
	Thu, 10 Dec 2026 09:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LY7IcNTC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB22C4E418EB;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A7BE604ED;
	Thu, 10 Dec 2026 09:40:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AEAE711ED161C;
	Thu, 10 Dec 2026 10:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796895616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aFCrw5rWVyguF5chJn5xts/0IDxPYSO7aLdeJyeDWiM=;
	b=LY7IcNTCor/rNWZevuxtkiWK/ruYyJLDGvEn/4qW+d9xznKifJe/XVEZHxGDC0kN36PTpZ
	wdVsU78QRVyOcCLWrcnysD7ZxF7ZY8GznaU3Vu5x+/mHvbpVDjPUQy4MIelVB+rR4XLC8j
	gvfyGbbtNVj4FJCHGohIn1IHgKcyf+Q28O1tkc1w0iQ3xW9fZLFAf4tAS3uaU29vl+85h2
	6OM9MKWSLGYFS7Yrsr5MsxRd6aORXLKXQy0syAzc//V14CmoF3Gm2OWO6Own4MiwJkv3jJ
	1My9IBVTH45sPJRh6X2+8Lw+SEQvzYfiPx6jpwTMYQZM1CCYfISZYAaHxMXa8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang570808@gmail.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,  Jacky Huang
 <ychuang3@nuvoton.com>,  Shan-Chun Hung <schung@nuvoton.com>,  Avi Fishman
 <avifishman70@gmail.com>,  Tomer Maimon <tmaimon77@gmail.com>,  Tali Perry
 <tali.perry1@gmail.com>,  Patrick Venture <venture@google.com>,  Nancy
 Yuen <yuenn@google.com>,  Benjamin Fair <benjaminfair@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Arnd Bergmann <arnd@arndb.de>,
  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,  Steam Lin
 <STLin2@winbond.com>,  linux-arm-kernel@lists.infradead.org,
  openbmc@lists.ozlabs.org,  devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org,  Krzysztof Kozlowski <krzk@kernel.org>,
  Conor Dooley <conor.dooley@microchip.com>,  stable@vger.kernel.org
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
In-Reply-To: <ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com> (Jacky Huang's
	message of "Thu, 10 Dec 2026 13:47:56 +0800")
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
	<8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
	<ae2ac3ff-d009-4855-bfad-182d279f3cb6@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 10:40:04 +0100
Message-ID: <87ecbp1nkb.fsf@bootlin.com>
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

Hello,

> I noticed one issue with the ordering of patches 4 and 5. With the
> updated clock driver
> in clk-nuvoton (4154c8b3d3bc), hxt_gate falls back to the registered
> clock name
> "clk_hxt" when the DT has no named "hxt" input. Patch 4 removes that
> output name
> before patch 5 adds clock-names, so hxt_gate can be left without a
> parent at the
> intermediate commit.

That's actually right, thanks for pointing that.

> I'd suggest dropping patch 4 and applying patch 5 while keeping
> clock-output-names =3D "clk_hxt".
> The controller can still find the crystal through its named "hxt" input;
> the output name doesn't
> need to change.

I'd still like to remove the output name, since it becomes redundant
once the input is named. So rather than dropping patch 4, I'll invert 4
and 5. Since the patches touch the same context it's going to conflict,
so I'll respin the 2 last patches.

Thanks,
Miqu=C3=A8l
