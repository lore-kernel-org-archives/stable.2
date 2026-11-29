Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795985227;
	b=zhAgdbqdhQIANbj06p+QdnvcsUojanBBx2zDd0p+Sc2lx8T3M08VW7ATpkZYE/TEgSDm
	 OYoDlcmqppS6tl3OGILEQVD/MApq3PnoswhH0xYpbx6HLSEgHWu4iUYnyqHwS1CZ5EZ+b
	 cxlXrwKrqLYMWierVHtKPmWPI5uHctJssTj6MpxF5tz8+tekgvuVZ2AXtKn9xyJQruXMk
	 Xa45/gjnmxBGuTAeH731BVl8VqQnfDzyNde6x5N8/cjkFKyJeLmgFQynq3QnHmSATCGv0
	 YofDC/AhW/AnSVtjhpH6MIa8AvPkRgTh9Km8SUZzrBw5jBwoCEqEn94hfIW/lDKlI8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795985227;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EDZBWePUDiFL5bV2ZmoVpXW/8M3Dw9E7F547s6YdHbM=;
	b=PPNaC59JMH97ogXXhXpTIxm3kvnIQRSWfy44cX37P5rAGKBSZqcczDa2/JhvBeZ+wLSI
	 He18S3gTZFZRZ9gBVJiy4cKU/fHdhvnriKEYyjdzGwAM2Qub8OFklUvMvIqdxLtDNzVI3
	 hurJUnzEXBVMAwHroRbYeZk+NIrS2OLC6PfW36fuP+Hl6GBrBh54xcYre2uqgkYYHkmUE
	 j72uAuWYCKhJZuf1TTzWLIuEfGJhnEi4varwdlyH7ch9xNUAehfhvp15OD16uJJYjbequ
	 2qNFFuKBcOWBBKNUt7YqkVCQub5Ao5IBLjgnImIiqVjNopfnoslVmKjt0ztYqnUBM3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhFph0+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25AA606A31C;
	Sun, 29 Nov 2026 20:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhFph0+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E101F00897;
	Sun, 29 Nov 2026 20:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795985226;
	bh=EDZBWePUDiFL5bV2ZmoVpXW/8M3Dw9E7F547s6YdHbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NhFph0+4BMrwFRZ5O1wCLYjNxBwhl7+Cwl5nBNMAYSI8nL83n9kubJA5SQH7C/9qT
	 qU2nGiyNtOcK6Z+kqaAr7u5RGnWoQeOJPVwXniEYGJ26KbU18cJA7Q6/k8EwJe0aDG
	 vOmt4ILemskqua0XsfMu4gzynv2EZ+GNFspTD4prHlnVdsTWMs4yQGdBE+m0pZ+dIl
	 7j5GSCz4MBbc11aDbX88lz8Sl5YuzTALTu7fWLog07ipl5nqVAtsNne64VxGY8GcHj
	 viyuwZI2TbgyzOORvvjogg6EbXerTkYzL9Bs0bYV63fNRxo2bidw9Xs4JyG6LhjeCH
	 ILXpDJhlnA5Gg==
Date: Sun, 29 Nov 2026 21:47:04 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Felix Fietkau <nbd@nbd.name>
Cc: linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH mt76-next 13/20] wifi: mt76: mt7915: drop RX frame with a
 header gap past its end
Message-ID: <awyPSHixnYbuzhNl@lore-desk>
References: <20261129193131.3367661-1-nbd@nbd.name>
 <20261129193131.3367661-13-nbd@nbd.name>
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
	protocol="application/pgp-signature"; boundary="+AwOiF6r/acWmw7X"
Content-Disposition: inline
In-Reply-To: <20261129193131.3367661-13-nbd@nbd.name>

--+AwOiF6r/acWmw7X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7915_mac_fill_rx() does not check hdr_gap against the linear data of
> the skb. A frame of several DMA buffers is not linear, and the hardware
> sets the length of the first buffer. If hdr_gap is too large, skb_pull()
> hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
> __skb_push() in mt76_insert_ccmp_hdr() writes before skb->head.
>=20
> Drop the frame if hdr_gap is not within the linear data.
>=20
> Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chi=
psets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Felix Fietkau <nbd@nbd.name>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7915/mac.c
> index dc23b8fcd216..334af60f543e 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> @@ -471,6 +471,9 @@ mt7915_mac_fill_rx(struct mt7915_dev *dev, struct sk_=
buff *skb,
>  	}
> =20
>  	hdr_gap =3D (u8 *)rxd - skb->data + 2 * remove_pad;
> +	if (hdr_gap >=3D skb_headlen(skb))
> +		return -EINVAL;
> +
>  	if (hdr_trans && ieee80211_has_morefrags(fc)) {
>  		struct ieee80211_vif *vif;
>  		int err;
> --=20
> 2.47.3
>=20
>=20

--+AwOiF6r/acWmw7X
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCawyPSAAKCRA6cBh0uS2t
rDvoAP9eaY3cb5b59YICgAsHTCVHphnGLJ81coh4zfbEm9rf2wD/X1B0SPRfZ2V2
KRXY1KP/tCzZTWzH8tQG24Tnc5Pv/w4=
=qxVM
-----END PGP SIGNATURE-----

--+AwOiF6r/acWmw7X--
