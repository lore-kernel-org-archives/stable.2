Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985511;
	b=P2ISXWgSp+5lsb3YACudgVeb5s7nw9JhfoYLXJlahHSxtT9LAR2JXiyALHa3/idPxVY3
	 LYf1VKOmveqEYqlGWDUFy+4MQnWxREf59XocqZ6/0GfKqftaMILhd00jp4kLvTvk76dwm
	 FpQ6HbYIrwMn6UUpg2O1zMQ1CsrZJ5FJsI/nO8XrqrEYF4Ow9t0uYydLIN1sd5Its5Od9
	 OvaV9kEvALoJ27B9RbsmZuW6nZ5Z/15gWYHEZ8ZDu13Z9cmPG0mfGo5evaoxRZ75FqQmR
	 krD2tMG72du9NTbR1oih1mSE3TLChmNledRTY3aK7YGxrulXA4YwXkCYjq8ZFxNeYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985511;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ldsGYXd9RIaSplDQ6pvC/vJRDZNU//xd//RU+52qNoc=;
	b=cC/gxa39aqLbr6b/+tjpC1OMSf8Laf6fp4gux7D/l1YrHwD4/nQVL4XMCMktuHzEhJs1
	 f8B6Rx0oBBbQkupi0vhyxs54RaZHBQmQssq9qPD7VjpuR5JvcoOLdeprZwBflhlF2jjRs
	 ziFmjbfZWN/UYzUtDUmmuCaUtalBGeE7xGUa0KJtDT1WRTu9hVYUvbYF8814LTIquxH4t
	 cFmo2vhMUQZ3ZVv2XS373yRNrjwT5NtkaM+SwLkcuilZJqbKEFwYdAJ44UUPoFPyMf7wS
	 A6Dzwk0lM1JOtCvJUIX7G6uP91O2MYc2/SltmqNiUeFLF35jrSnyrhSBdq0pj4FyzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcLFnUle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D878606A31C;
	Sun, 29 Nov 2026 20:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcLFnUle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23E61F00897;
	Sun, 29 Nov 2026 20:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985511;
	bh=ldsGYXd9RIaSplDQ6pvC/vJRDZNU//xd//RU+52qNoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LcLFnUleD8Q8z0CbY0cC7lSWSB7jRn7UWG/YK2ofYS4jGzb6pQA2UciOvAf9jmZs0
	 NhKRUua3ywcaVHY3NpRhO3U1OZGDWjB2ogv52jqY2iHNIqPI1bSPCqwNu1T/qpCmiy
	 67viRoBUZl7pigNdJwVl40y/efpz35ooQ03wYGjyjAElykKrnqf/q1kNJg7gs7rZy4
	 vT8HnKXeTbm/W2vm18svEbk8ecaz0z9NeRRRnsFUAQA5d/6Cb+CiiS4RBOSzoM1hz8
	 fjYBzYQbgxN3jkmbWG5ifhsfNJ+YLE/ItEWhjcKnr0LuRDF1EldHYUbwFctTNePciZ
	 CCc9pcTfjoA/w==
Date: Sun, 29 Nov 2026 21:51:49 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 15/20] wifi: mt76: mt7996: drop RX frame with a
 header gap past its end
Message-ID: <awyQZaCWWEYFAd72@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-15-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="ukPk39DacO202Ydx"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-15-nbd@nbd.name>

--ukPk39DacO202Ydx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7996_mac_fill_rx() does not check hdr_gap against the linear data of
> the skb. A frame of several DMA buffers is not linear, and the hardware
> sets the length of the first buffer. If hdr_gap is too large, skb_pull()
> hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
> __skb_push() in mt76_insert_ccmp_hdr() writes before skb->head. For a
> first fragment, mt7996_reverse_frag0_hdr_trans() reads an Ethernet
> header after hdr_gap, and a frame too short for it makes the skb_push()
> of the LLC header hit skb_under_panic().
>=20
> Drop the frame if hdr_gap is not within the linear data, or if a first
> fragment holds no full Ethernet header there.
>=20
> Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7=
 (802.11be) devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/mac.c
> index b2e871b679dd..dfce362a0cc9 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -203,6 +203,9 @@ static int mt7996_reverse_frag0_hdr_trans(struct sk_b=
uff *skb, u16 hdr_gap)
>  	struct mt7996_sta *msta;
>  	u16 frame_control;
> =20
> +	if (skb_headlen(skb) < hdr_gap + sizeof(*eth_hdr))
> +		return -EINVAL;
> +
>  	if (le32_get_bits(rxd[3], MT_RXD3_NORMAL_ADDR_TYPE) !=3D
>  	    MT_RXD3_NORMAL_U2M)
>  		return -EINVAL;
> @@ -642,6 +645,9 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_=
rxq_id q,
>  		return -EINVAL;
> =20
>  	hdr_gap =3D (u8 *)rxd - skb->data + 2 * remove_pad;
> +	if (hdr_gap >=3D skb_headlen(skb))
> +		return -EINVAL;
> +
>  	if (hdr_trans && ieee80211_has_morefrags(fc)) {
>  		if (mt7996_reverse_frag0_hdr_trans(skb, hdr_gap))
>  			return -EINVAL;
> --=20
> 2.47.3
>=20
>=20

--ukPk39DacO202Ydx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyQZQAKCRA6cBh0uS2t
rK3cAP9cBOW2rku7wTX/3CE+wch3Nor7y7+ZfTlCZeLG94MwbgD8DCMafgUTLhRp
HfPlQHf2GXyIhL+bUX+tSOUnLMJl+ws=
=SPaR
-----END PGP SIGNATURE-----

--ukPk39DacO202Ydx--
