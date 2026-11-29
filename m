Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984863;
	b=bmx3xKZVVTVu2GkKt3OJjOHs1vcby0Jr9aLhRN+d4PAQcrTmFagpBEVvhFz4ASQX5hpi
	 wLYPWlFYF7z3Po/wfnO2Rq9StA/rZaOG01LsDruur2jM5fRKatQaTDwyiazwN3CnJAmMT
	 Yo1pO28fiMlYIm6GeL180zyNxQ+gHAS0PW3MOuGACdZxU/weoK3XAomOPjzqpIaVxEejR
	 lAYOxZL8xq4Wu6X/5nFU8b/aiguYALOCcT6yktoxg2v08Ehia8FmdF4tccUmSCgdMCW8H
	 2OPjI+6OMHQkAjR4GaoG8n1yQq4Yzyi/2NbP04erZD3G/S6I92ZsYBUir9PXQo5Ev8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ygJ/EqXqf2cVSO+qCs/1dfp04wNL9ZDf+lmlfgoD8Po=;
	b=hNeb6nPpeBLRv7u119AXvAXqiGSWEn/AMbZGvqJjgCN6tPUlGL2rwXV2E9fOMGM5aBq2
	 pka7ohDgITFwrpcEEEZ5pmAUkeAe+4hn98WgrgpK82NDi3kyYd7anWhNj5xLg6HJ11dBA
	 zfj2qLR++oznNIuQR5RKXOQhpdvu+9lc1Pkq+CnLZaByyzzrsO6/aADt8Xx2AjnvE5Nw4
	 AEMTQ0y42VfaYO8QJpVNjEfrKh9Gbv8Q7ZrZkzIG2XMJ/CXjUg/W+X7gS+mhjss19ScJ6
	 nO8+lpB/zrGtPrSMzOGuyut38HRvMpit+xMm7O1SQB6oUEJOBBP+OOSF39xQ/ikDrhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/Dti7Df";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7C8606A325;
	Sun, 29 Nov 2026 20:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/Dti7Df
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA681F000C1;
	Sun, 29 Nov 2026 20:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795984862;
	bh=ygJ/EqXqf2cVSO+qCs/1dfp04wNL9ZDf+lmlfgoD8Po=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H/Dti7Df5+o2V9wj1AXqSArv/wMz5JbJTIjQSwA7wU0+Bw9vTwboHvqBufNXxppR3
	 uFXWbBm7egoMup5vGP7vp+JzHlwMBUuE75rUBcV2y4UOpli/74vbHXD727Qt7P+zE4
	 P6FZPshkZPnUpFxJG1619y93oHi69Zbbdt6R9zLJ8djt00uxdhyl6AmXg+bQGOHIL0
	 NczQJA+8aVZ0eEDm/FvQ56m2TzUXWmVpMes4mIzf0MxyAL439lqJG/dtqEZFuCoMKy
	 Mh90Y/KWpi7YH3nDyqbpCl576NRL0p7wdPisCfiTbSsLn2YBxKCYW7rWW8gOhQrcg2
	 Se26hrQPemwKA==
Date: Sun, 29 Nov 2026 21:41:00 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 18/20] wifi: mt76: mt7925: fix out-of-bounds
 read in mt7925_mac_add_txs
Message-ID: <awyN3CM_bCWpPHx3@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-18-nbd@nbd.name>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="giWHVx0nsHujinpS"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-18-nbd@nbd.name>

--giWHVx0nsHujinpS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7925_queue_rx_skb() walks the TXS entries up to skb->len. An skb from
> the USB scatter-gather RX path in mt76u_process_rx_entry() is not
> linear, so skb->data only covers skb_headlen(skb) bytes, and the loop
> reads past the head buffer of the skb.
>=20
> Bound the walk by skb_headlen(skb). For a linear skb both lengths are
> equal.
>=20
> Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for =
mt7925 chips")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7925/mac.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7925/mac.c
> index 09156e73df1a..6d5abedcd507 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
> @@ -1501,7 +1501,7 @@ void mt7925_queue_rx_skb(struct mt76_dev *mdev, enu=
m mt76_rxq_id q,
>  {
>  	struct mt792x_dev *dev =3D container_of(mdev, struct mt792x_dev, mt76);
>  	__le32 *rxd =3D (__le32 *)skb->data;
> -	__le32 *end =3D (__le32 *)&skb->data[skb->len];
> +	__le32 *end =3D (__le32 *)&skb->data[skb_headlen(skb)];
>  	enum rx_pkt_type type;
>  	u16 flag;
> =20
> --=20
> 2.47.3
>=20
>=20

--giWHVx0nsHujinpS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyN3AAKCRA6cBh0uS2t
rAFlAP4t/Dh8DcZKbLVmX0Myj6BAU7w7njZimP9HdXqh/5Y26AEAsL8bREKQZCEz
0F+1eXBnGmsQG9JJyDuG7F96oD7rSw4=
=Wl40
-----END PGP SIGNATURE-----

--giWHVx0nsHujinpS--
