Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984946;
	b=BT/xP4SZn0sPKxaDxaPGYQj6gkAjrhVIfUKtXvouXJgnXZ+KQJeDb85sr/J7ceKPHJy8
	 IPlw/4G1plU75nQ9HjoR1GS7MkgPUPoxC9klUCJip3MB5toWNpnU3khTp14z2I7hYq5dU
	 WNGzzE01Pg1jeldpaOJqsxRUhtc8Fe6mg05BwCTuDWngFkcDJ/be8q/PD/GMi36aCwoBk
	 3SJmygnttn4OUUZmAoG6zC4StjCQ0BxgIx1cALZ8SEzpYrLvEEERWXx28AM9Xj+VEJ1SY
	 Z1jRN3BfAtb7+6fqsbb3uVIgRP+ntyZIW+lYhWwOn9eaMw0LFqh7MI9iKZOYrHJOFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984946;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3W9gxyL+Jfvq+x4DDi+nKGvFFifL7eZyJjQxXjUrehc=;
	b=QdziI5q9euS/+2zqw3irS9GJMZoNmlpOrbp2Ze8eTof3mGv35Wt6MnVITwD9JA6rF1/3
	 d8evQ6AnXE6XWVrDzgscyLCjx1hEygg9N69mvyOZn0Zbg7Fd6ik+RVtu3/Dx/YJx4ox+k
	 IplbOk0rcfpZZe4ZXrG+Ei/ckNuqcvWYgHSLnKzOSBAHbLpRc8ekiv+Tmu7WiVL8rEl0h
	 KUdRJnhlg4af/P8oCiiUKj//zANsMUPuwU+uhLpxFtI4pc4XxGDHy/lOYYePQiG2h4YMA
	 JOSnsFbDxFczy9tbUhxGX4TRywYWP5V8uMYbtl0No021i91UsYBZvMbY2SCUnWBw0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idNomsKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAED606A31C;
	Sun, 29 Nov 2026 20:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idNomsKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 691971F000C1;
	Sun, 29 Nov 2026 20:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795984946;
	bh=3W9gxyL+Jfvq+x4DDi+nKGvFFifL7eZyJjQxXjUrehc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=idNomsKQW9lP3NmiMsrEcHp7qlvKAuGLEib41dsOlbjNktWgOJF9TSpf4pk/EA1Q+
	 DUCvWEdh9pmZypqkrjHlFN5QNKyeqqrisYEtov12W5ymKN01YHRtNn1si++vxyz1KC
	 M8l32PGYG6B36xU+0QYJEVCZ4EEAUy2Es3YVx0rrje5eshgSih3tqgtr7sS/stLBOE
	 x6aHUE5eeLJXKAgdiE3S2iV0AWUqcDh8lCQcBBu62RnO5LOWZk/Yo8Rz+FMtAgRIsg
	 mHAVYHWnokr6WBWWHkqIZdFmtY4KMqhQRpg3vNBFjacBsSuAM6IRZ/XL2gdfPkeWVg
	 xTyA2gndcMAAQ==
Date: Sun, 29 Nov 2026 21:42:23 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 17/20] wifi: mt76: mt7921: fix out-of-bounds
 read in mt7921_mac_add_txs
Message-ID: <awyOL9Oj6jbWYqCt@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-17-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="JhrHbKnOhyvaU9mC"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-17-nbd@nbd.name>

--JhrHbKnOhyvaU9mC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 29, Felix Fietkau wrote:
> mt7921_queue_rx_skb() walks the TXS entries up to skb->len. An skb from
> the USB scatter-gather RX path in mt76u_process_rx_entry() is not
> linear, so skb->data only covers skb_headlen(skb) bytes, and the loop
> reads past the head buffer of the skb.
>=20
> Bound the walk by skb_headlen(skb). For a linear skb both lengths are
> equal.
>=20
> Fixes: 0d2afe09fad5 ("mt76: mt7921: add mt7921u driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7921/mac.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7921/mac.c
> index 23bc0d946c56..1eb33d75c35d 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
> @@ -588,7 +588,7 @@ void mt7921_queue_rx_skb(struct mt76_dev *mdev, enum =
mt76_rxq_id q,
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

--JhrHbKnOhyvaU9mC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyOLwAKCRA6cBh0uS2t
rPBpAQDU0elCpAZHyWr3bhOB3JnqpwNb6ICGvK0fbsK+sVk2LgEA5c0FCep4M/td
ENoPvcQNkPC6egbI0YRfG1+GwW2BUg8=
=npQI
-----END PGP SIGNATURE-----

--JhrHbKnOhyvaU9mC--
