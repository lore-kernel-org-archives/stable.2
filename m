Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985040;
	b=4nA/90MgTBUqnYyI9n7rP7vJVz6W1Sds4nGrLFFdYYDq9f6fAwsJRb52UZ0s03XQqNga
	 1eotNozfIrnFfCMqJyBDyP0YsjqqLNLJ7j7Bt0aJc70M0+zySTHgkEwTaoxLjWkSbL+SV
	 6uJHM+aKOVZE0qv716YZFO+UhdvnE2BdON0KtBLskBEo0Ne/wg0+agIgxh9rSt7GX2huE
	 y0gb7d1TDM5O3dlFwR/oCvEJkv/hC0/9Tb8ue/wXqJLP5KUPWEm61c78a5xOhuErzA2Bs
	 Gj9uxHaluokvs4dr35rMUehn14G4j9MFj+iiNFYw8Wjptpq6M3snK2sLlO8Tl7BrvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985040;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mcg55PkS/xKHsxeqEBC+hORDT8aBMXuW726LMbYxnUw=;
	b=A1PP2Q/4N5TIfEzIh7yuaRNR2Ti50/K/tOLINesen34Z6R6OxiHPlFT125p2v2VcIX6/
	 XW92KLHPRxfb6knpFV7PFZW/Io5IRiC41JbG0glgItZROWycX7I+bvXjWzTnllWVE2RyO
	 taZBdcgdyXa1m5ZUTTfgUyIW5VINn6anyPwYiwb1AGM4x6v4ANHtfBc/PbsaLhT2u1A4u
	 3p5ZfJXDFHklT12a/DRMLYP+4P7YvpAKY4gycITYuvpa/4XAlvmK5XnXO2rbroq9OhnGt
	 ZlQ3OdUlGFXe1L/FpeOxMpmos6nvynQIDMPho+P65wzoEsFxzzbbitvi2E8JsjcqjoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrPdA6vK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3999606A31C;
	Sun, 29 Nov 2026 20:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrPdA6vK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22D11F00897;
	Sun, 29 Nov 2026 20:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985040;
	bh=mcg55PkS/xKHsxeqEBC+hORDT8aBMXuW726LMbYxnUw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lrPdA6vK2CX9RezFrIBmjUe0v02V45BQSmg+c1GvCxOa0sOi2i/65Kpl64HQSDer9
	 +dZj0wyHBK12lmYoKapi+/ZzOnhymh+PGo6cADcZYpokkogG/zyzqaaQ+M5CYED/Xl
	 3cR1I6GcYNfFm+/ufKa2PJin0Fz2NPbgkU4zoS8XKSEneO8uiga2Fp0whlY82ql76T
	 0LPaqAz4K/EV0vJQ+zXrDSbwanghl4IV5gm4MA052dp0OtatGMBMRZCwyPfZQcd3n6
	 aCL4pSlvC/Rl6Kul2bv4vPygdMgxB6jJ1FKg5OLkKn5Q9+5GI2c/i3L/oeMg2d2xnX
	 +3n+S01RRM4jQ==
Date: Sun, 29 Nov 2026 21:43:58 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 11/20] wifi: mt76: mt7615: drop RX frame with a
 header gap past its end
Message-ID: <awyOjrdwIQtX6UMN@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-11-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="TfUqC/Fxhwu7sO40"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-11-nbd@nbd.name>

--TfUqC/Fxhwu7sO40
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 29, Felix Fietkau wrote:
> mt7615_mac_fill_rx() does not check hdr_gap against the linear data of
> the skb. A frame of several DMA buffers is not linear, and the hardware
> sets the length of the first buffer. If hdr_gap is too large, skb_pull()
> hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
> __skb_push() in mt76_insert_ccmp_hdr() writes before skb->head. For a
> first fragment, mt7615_reverse_frag0_hdr_trans() reads an Ethernet
> header after hdr_gap, and a frame too short for it makes the skb_push()
> of the LLC header hit skb_under_panic().
>=20
> Drop the frame if hdr_gap is not within the linear data, or if a first
> fragment holds no full Ethernet header there.
>=20
> Fixes: 04b8e65922f6 ("mt76: add mac80211 driver for MT7615 PCIe-based chi=
psets")
> Fixes: dc5399a50b45 ("mt76: reverse the first fragmented frame to 802.11")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/mac.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7615/mac.c
> index ff9c16977858..52c65c50bb60 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
> @@ -257,6 +257,9 @@ static int mt7615_reverse_frag0_hdr_trans(struct sk_b=
uff *skb, u16 hdr_gap)
>  	struct ieee80211_hdr hdr;
>  	u16 frame_control;
> =20
> +	if (skb_headlen(skb) < hdr_gap + sizeof(*eth_hdr))
> +		return -EINVAL;
> +
>  	if (le32_get_bits(rxd[1], MT_RXD1_NORMAL_ADDR_TYPE) !=3D
>  	    MT_RXD1_NORMAL_U2M)
>  		return -EINVAL;
> @@ -594,6 +597,9 @@ static int mt7615_mac_fill_rx(struct mt7615_dev *dev,=
 struct sk_buff *skb)
>  	}
> =20
>  	hdr_gap =3D (u8 *)rxd - skb->data + 2 * remove_pad;
> +	if (hdr_gap >=3D skb_headlen(skb))
> +		return -EINVAL;
> +
>  	if (hdr_trans && ieee80211_has_morefrags(fc)) {
>  		if (mt7615_reverse_frag0_hdr_trans(skb, hdr_gap))
>  			return -EINVAL;
> --=20
> 2.47.3
>=20
>=20

--TfUqC/Fxhwu7sO40
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyOjgAKCRA6cBh0uS2t
rM3oAQCAsc21/2BcrFikdylrEySpsd4Js6zPEdjbzEGO/HpkWQD8D/DVxTiKA+uu
KcXk8vlddOpYRQhdIHbPXw5zm7TypwM=
=3knv
-----END PGP SIGNATURE-----

--TfUqC/Fxhwu7sO40--
