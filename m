Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984997;
	b=u52l+KfI0vtBBCxePmAn381rSJOLD/2WhhxSUV8Ufm801pxWPm/E+25o6ILj2WztYZEc
	 E6IqHpc+pMI0pyBrFmTbzDBiORyfBK/E0rDatKPQI0z1nZ/1GpRA0vvh7lv8AKMaEcL27
	 ZWnDtR2kcMAVW9T9pc76z2B3f3hEv2ZmjX0fyrpIMka88ZVYKuDXTAEFf1XkMN4zXmFRx
	 E9FBSDZnEQJuZQvlMCpELoRxTYG7KwprY3IqGO/l1f94xMF0X51a+CjFT2n/4yGMybtWC
	 9zPkZ4ne5YSsH8/GAIwtWV/W/IONS/T5A5dXcjXmXsWx+rMMPGdD7ek8tbYudgXA+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984997;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wObj7NM7Nn7YT36IPCUY5Xg8vx2dzlR8N839cb/x6VY=;
	b=eeQaQO9JdxbC9CWDLPEJ0TphsMuVQQpA9Iwef99wkaD1ScDD3NebOF4UvytoqlNDhLyu
	 8lJUe9Zb8/MJifPKC+e7L/ihV7vg1zowPoaqaoWhKptyc0N+EUYr7ZmPnjdqO1227oPLk
	 yC8BU4X0YBpUnNut2N+BRgPUsd+v4P/MT9CLh3BToemqkjGEQwHYqNy5CESEMnFMGsQkH
	 lVxwSKqQK48dngRmQzENtYSzwlHLfPvoWRXdwUvxyAHlAd34vykEwIq48+CFUsVYUl7+y
	 ubJB7Cuc01FquTE4Do8MmVm0+OiL4mNJnOXHPY986HgoeARF/UigmcQResCt3p2JfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9Qxaxyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37359606A31C;
	Sun, 29 Nov 2026 20:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9Qxaxyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EB01F000C1;
	Sun, 29 Nov 2026 20:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795984996;
	bh=wObj7NM7Nn7YT36IPCUY5Xg8vx2dzlR8N839cb/x6VY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L9QxaxywYpbe2B2sMR4VAw+v3J0wAi2ngvoyjUloMZBbmURa9bSxFHjx0S+E+yVn4
	 GJWTq0enGh7gSDxVZTt4BZKd9+YfGnydiVORcsASZ53eOBkNgib+IIYDAqmzA13N9C
	 MPZoih98TyF+oRQ3Jl8kvGoCm36A5mWcAgSgodVje+PYJMqZlWxqRnt/si33RPBlt1
	 4mrfQIp8Il/R1ljz0h4xi9f79LJnTLKt98/9Qn91xxLiFvkmWFrKe+Ts1kZRKlR+Su
	 TXQI6qIHYaxjZGk+VmyNOMf9/KwUOOVX0UeXsmkiZSAwrrmYW7wzDpD2yrqsx9nEK+
	 g2LPWyVKdGgGA==
Date: Sun, 29 Nov 2026 21:43:14 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 12/20] wifi: mt76: connac: drop a first
 fragment without an Ethernet header
Message-ID: <awyOYvKF2EwuCAY5@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-12-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="JhV3e3R7m1ZmGfJV"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-12-nbd@nbd.name>

--JhV3e3R7m1ZmGfJV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt76_connac2_reverse_frag0_hdr_trans() reads an Ethernet header after
> hdr_offset, but does not check that the linear data of the skb holds
> one. A frame of several DMA buffers is not linear, and the hardware sets
> the length of the first buffer. For a shorter first buffer, skb_pull()
> hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
> skb_push() of the LLC header hits skb_under_panic().
>=20
> Drop a first fragment whose linear data holds no full Ethernet header
> after the header gap.
>=20
> Fixes: dc5399a50b45 ("mt76: reverse the first fragmented frame to 802.11")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drive=
rs/net/wireless/mediatek/mt76/mt76_connac_mac.c
> index 6c2caade62d6..653d5162358e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> @@ -976,6 +976,9 @@ int mt76_connac2_reverse_frag0_hdr_trans(struct ieee8=
0211_vif *vif,
>  	struct ieee80211_hdr hdr;
>  	u16 frame_control;
> =20
> +	if (skb_headlen(skb) < hdr_offset + sizeof(*eth_hdr))
> +		return -EINVAL;
> +
>  	if (le32_get_bits(rxd[3], MT_RXD3_NORMAL_ADDR_TYPE) !=3D
>  	    MT_RXD3_NORMAL_U2M)
>  		return -EINVAL;
> --=20
> 2.47.3
>=20
>=20

--JhV3e3R7m1ZmGfJV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyOYgAKCRA6cBh0uS2t
rJ24AP9C3MVyXDe2YmG/1xB/NfOn5HAylUJT4y6oQ1AJQLaMXQEAthcU3/ZgeZma
U0agEW0Cwr65yecZJPkbtM7pMVc9xQ8=
=frJ5
-----END PGP SIGNATURE-----

--JhV3e3R7m1ZmGfJV--
