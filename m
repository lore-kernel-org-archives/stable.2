Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729753;
	b=uhnwH+2JAPwExJ3UDivNN4gkQ1EdwqKL/TTz+a3ZRfWV1Cdr3OMj8nUXPJrShGnUQYzu
	 H7azd+QiCeITmpjyBwip1k9walXI60+vQR14xp8XikcU98nH3UH5Jvi0etbmJpQGoEGfs
	 QOGMlB1/INVpU5K4ATcmicWDZU4+juz72YQM+0iikarFyQUb6bZ9v21m7eOmQXZLRcmhb
	 1yu+sPx+y++sNkzZ8CdN5fYS/K/5HJVPCfOQZIfphVxuukfs2tevPP3hvbsRh/8R4l2md
	 AGuATmbwPyAxfDLju0odhYDHprl49syN2AWQojuY/rCEC3QSAhUv14nGE6kG/hjNHpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729753;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=aUBarLY8txYxlWFSunvX9l+Ypaq/IFJ/bu51cS/yU6Q=;
	b=yizL7WKU1HSn88SeQDlo1lXes0JVUrRcUwMEkIlXI+xINvzsqSgcgPIUplWASuYuR7fI
	 WV96pjYUp0bTl2VJqxgTawt5u9NcVUpVckxY67/iuFI3Fxyaga930mkOGXy6KViT+xGNM
	 7O23G2jYorKG0M4U6zPPckWgNGkGwmBLKfBDnraKYVl6gmKAiyMRP5Dss7Q1vyM+WU25L
	 AUI3gjStGqWE5QKrqBYKKmwLu8vpGxliZ1FwZVMuJnHmGBpTTyjgkpk/kcEb7dbQMHE8/
	 YmbETDg+KWHKC+zdnn7lTYC0K4du3qCYoawuQv+c1dNdfECmcS7E+xj8npVIO//iyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166BD606A336;
	Tue,  8 Dec 2026 11:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166BD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
 <richard@nod.at>, Vignesh Raghavendra	 <vigneshr@ti.com>,
 linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 12:35:37 +0100
In-Reply-To: <20261207133948.3527519-2-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
	 <20261207133948.3527519-2-lee@kernel.org>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lee,

Le lundi 07 d=C3=A9cembre 2026 =C3=A0 13:38 +0000, Lee Jones a =C3=A9crit=
=C2=A0:
> Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
> the even-iteration branch in jz4725b_correct() reads one register per
> two errors.=C2=A0 Using BCH_BHERR0 + (i * 4) advances by 8 bytes per
> register
> instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
> registers for i >=3D 2 and corrupting NAND data.
>=20
> Index the error register at BCH_BHERR0 + (i / 2) * 4.
>=20
> Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the
> JZ4725B")
> Closes:
> https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I just checked with the manual and that's a valid fix.

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
> =C2=A0drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> index f2e048efe91c..7e0e4c9c43b0 100644
> --- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> +++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> @@ -255,7 +255,7 @@ static int jz4725b_correct(struct ingenic_ecc
> *bch,
> =C2=A0=09=09if (i & 1) {
> =C2=A0=09=09=09bit =3D (reg & BCH_BHERR_INDEX1_MASK) >>
> BCH_BHERR_INDEX1_SHIFT;
> =C2=A0=09=09} else {
> -=09=09=09reg =3D readl(bch->base + BCH_BHERR0 + (i *
> 4));
> +=09=09=09reg =3D readl(bch->base + BCH_BHERR0 + (i / 2)
> * 4);
> =C2=A0=09=09=09bit =3D (reg & BCH_BHERR_INDEX0_MASK) >>
> BCH_BHERR_INDEX0_SHIFT;
> =C2=A0=09=09}
> =C2=A0
