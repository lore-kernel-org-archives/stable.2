Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730027;
	b=GlmyLJ64Ijl0b8uakQ5eyWFdIr460OeFtAZ+4bCXz5Lax1CzjoTeKqmBcMrWn9gWRvxp
	 SexdYFm2D3Tq59Ar9g1u3/Mu5oCr1LGKwLzVTQ+eKZNB4nbUkMUmMC1dbaaCrUfpitRvm
	 5MkBJbFGHCTlkawbYhYxlHQZOb23z2f2UJ2qwtIUmRvngbmptkGvpSYAf2bfsOvQjIWGS
	 gedYYYUcZT2Fcl/mD5LeWy//NDsFIXJUwm1zxKhiDrGEpBdCYo9VxIMKPAZ8GSvcNsjSg
	 nT0edJ4mQOW3qxA6CWrAWWvh9VYoA6FPQs81QH1ETQu08D7rhRG+gbsX976LtSW1Nug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730027;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=nsBkI0C/wW4Raa6tv0vFNKX87ecwv416Lo5hXwdkXF0=;
	b=NMgRfwilevgom5XhLazXWJksTzG8YOesJUYwFpR+8u1ZmMFY+YMYOxCIyVUvKvN9XS3u
	 xUbwIMnvzO5Q4L5FqZ42Ym2Kps1RiuVd4VSurFL5bKNwXcgEVM/Y/3Avx0szzdRzlUqWc
	 LqhPmhZgR4VeSifNSYXoBvd7e5RsrCmQf1BHRadnb+AJ1lIXt4dlQqcviL9c9FO8dnhFc
	 RsuqehyOr5GcLQ4qfipgQ2deG4jycKtqhQw903VJ4Mcjzhb9lgLCRdSu32tF9MbTpFcN7
	 PAvn24XKQMitIs8kKFnxl7MGqgm3EHRAXMfDCzTA8+MgspxP6r3gpnDOt/73rnWu5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23DE606A31D;
	Tue,  8 Dec 2026 11:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <27551aa48fc3118921d91a1ca00cf552f1b521c6.camel@crapouillou.net>
Subject: Re: [PATCH 02/10] mtd: rawnand: ingenic: Return corrected bitflip
 count in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
 <richard@nod.at>, Vignesh Raghavendra	 <vigneshr@ti.com>,
 linux-mips@vger.kernel.org, linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 12:40:20 +0100
In-Reply-To: <20261207133948.3527519-3-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
	 <20261207133948.3527519-3-lee@kernel.org>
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
> After correcting bitflips in jz4725b_correct(), ret still holds the 0
> returned by jz4725b_bch_wait_complete(), so the function always
> returns
> 0 instead of the number of corrected bitflips.=C2=A0 This prevents the MT=
D
> core and UBI from tracking corrected bitflips and scrubbing degrading
> blocks.
>=20
> Assign ret =3D errors after completing the correction loop, matching
> jz4780_correct().
>=20
> Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the
> JZ4725B")
> Closes:
> https://sashiko.dev/#/bug/linux-5dc2808f-fde8-49c6-bb9d-c4a5661ec11e
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
> =C2=A0drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 ++
> =C2=A01 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> index 7e0e4c9c43b0..d8a1305426e2 100644
> --- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> +++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
> @@ -266,6 +266,8 @@ static int jz4725b_correct(struct ingenic_ecc
> *bch,
> =C2=A0=09=09buf[(bit >> 3)] ^=3D BIT(bit & 0x7);
> =C2=A0=09}
> =C2=A0
> +=09ret =3D errors;
> +
> =C2=A0out:
> =C2=A0=09jz4725b_bch_disable(bch);
> =C2=A0=09mutex_unlock(&bch->lock);
