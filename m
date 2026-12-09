Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857380;
	b=bK+fkVYce5VnSwPdrIUM3wZmbnrw5rXkKFQnOJ31n37HFxVvrQRs7JwskSjSDFf16rdC
	 W2cG0Pu3AqZCdkuOi4eFXzVLpCdi3a1sP6CHtvaMLm1fDfe0pM5QHDH8Pt/po6Y10DfS/
	 zr9OMHSKxqkmwD8BOELaHx7RX2KsxQPDIiuzy3QPamRzMjHDY8QERNlKeh/dHk22pI+cg
	 p87RbgYJ3+6NSpZE7/rxCvtOrRubP9oM9u5XenhAT30aebxju/8IZY6y6soddaFkDDbvl
	 kXQhQ/G6ZlxYu98Pd5K5VZSkuLCP8bhphENHQdv44nPNVKFlWK4+Otaj1fnqsMvg5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857380;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=;
	b=bJULFmIiNys2LOV99zK2aXl7FVRoUxDbpESBWxuorj+tkHFEbRPfb9pG5cLLFFJHSD1A
	 DNn5YA1F6q3NimvSVDiiFqFdTs3kO7Fv9paBc9Iy4jcN2MocHX+pPD1qM/kbePtN3UjU3
	 F4LU6WJt5VMnvXAwra6pq1vig2vyNFCP/10f0ERiOKZu3aqxd69DxohldzsgNi1xD+PYO
	 Hum5+62c+sBumQTmH0Lkz4meJY1Sz9lMgSZHk0O/bYd/FvycH4TVt4bwaL46ocaaoRPOx
	 37tdeJ6dAj6eGoW9l6kXHMehnF2fiXU2MZ1AYH6Us452ZlEio3dLuKJxekULvoA/K/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD00606A31D;
	Wed,  9 Dec 2026 23:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=hfy9q5Lo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796857376;
	bh=+vYoDezEqFdwMQJ3JgOnpPm9zfjrFSPRUS5ilabWrg0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hfy9q5Lod5bnon0Wfgo0wxrE7zBYUJdE34MX0TZJQp760Vd8/vE1mcIyM5LDZJWZg
	 Le+xiAWuLoovxuFhPw+h35OnMxUFOiXNZ9sqE8tSSrAt++F8oSQhsdIMvXiAMBMJBD
	 5+gCNlhuoLjm937HTOxeNE4XbY7NEoHQHh3CG1VVBjhzNGG23RofqPILPlWcE0pAJf
	 bK/LNhDiQaYtiFwt0tzx5BqCDs1CC3NErbclpM6971QVudRfjOKD/9e9/8JcSkTagn
	 +rhF5dxKNzkBIvFCyDyJX4Thz9SVXRvXVQLqXYQxkn37jgGJ2xMY1pEhTXl9BVCeo/
	 q7ul0OleQa2aQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id EC0F06017F;
	Thu, 10 Dec 2026 07:02:53 +0800 (AWST)
Message-ID: <8a7594228415300dae98b6cbedd7f748a5c10d8c.camel@codeconstruct.com.au>
Subject: Re: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Jacky Huang
	 <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, Avi Fishman
	 <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, Tali Perry
	 <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, Nancy Yuen
	 <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Steam Lin
	 <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
	openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 09:32:53 +1030
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
References: 
	<20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 14:55 +0100, Miquel Raynal wrote:
> I am in possession of an MA35D1 NuMaker board. The SPI controller has
> been contributed, but:
> 1- it lacks a DT description
> 2- it does not work with current clock driver
> =C2=A0=C2=A0 [fixed]
> 3- it can be improved
> =C2=A0=C2=A0 [done]
>=20
> This series is addressing #1.
>=20
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
> Changes in v3:
> - No change, just resending the DT bits alone since the clock bits have
> =C2=A0 been applied.
> - Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dt=
s-v2-0-30ce255a401f@bootlin.com
>=20
> Changes in v2:
> - Edit the binding file to mention the new compatible.
> - Add a model and a compatible for that board.
> - Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dt=
s-v1-0-bb237fd7c3c2@bootlin.com
>=20
> ---
> Miquel Raynal (5):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dt-bindings: nuvoton: Add NuMaker compatib=
le
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add QSPI0 node
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: Add NuMaker board
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Drop HXT cloc=
k output name
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 arm64: dts: nuvoton: ma35d1: Add LXT cryst=
al and clock-names

I've applied patches 1-3 to bmc/linux nuvoton/arm64/dt as Jacky had
already provided tags for them. I've conservatively not applied 4 and 5
for the moment, pending Jacky's review, though I have no concern with
them myself.

Thanks,

Andrew
