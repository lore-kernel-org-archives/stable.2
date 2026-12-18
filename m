Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602414;
	b=4fCO3eIu5gyFeOlQJ9cbOmqrnS8qtAR2umKGED7krSS7iJRfgGBLNJC3Zg/fNuXVNw5e
	 FCidnruRhM3EQfYrOHuf5ELEChbW6viaavA8T64B/DW5W5YtGCMsQPLyVYbDYE8Dh3z3M
	 sShAs5j1UVCrxTBAS+9Dtelggd7He0x1pXMdNBXJLpwGWJnpJpSHSjHLrNpkBE3RSj819
	 RhHPhadd94Lr24B+b8cr2PlCJNOH0a7KNR3XYDCbtFczBqu0xdemt+y9XK9glD+eoXL0C
	 sBhgRp+4xn1095fs6ab/qqkjM7Fao+P4lqV4MxAm0qJfHOOdLd4F/xFB2e8P5BFtDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602414;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:In-Reply-To:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-CMS-MailID:X-Msg-Generator:X-RootMTR:
	 X-EPHeader:X-CMS-RootMailID:References;
	bh=LxyHwJxHINk7wi+d9R5pH9RS4bBLLqGDPtRVEtJ9jlc=;
	b=qy4Tc0M3Rh/9Z/oSVkSB4AO53pIeRi+a++uNAjEfF/Yy3XUi6DdwIJr/UfYb7i/3WDtD
	 5RNZ6YUDYuD4qg0m4ARMqjtZQyvQYdsJa9SUv6IENsn8bcNjNxv+ZlnoKZpK//T+Nz4Zy
	 tdt7+v4PdEOPIp6tqSjjdH1b2Hue5dvVmavSwoy51e7NK5wKf9J8A3MclX/b6bCSw+T9b
	 IBTSXt6QwGCvI7E2QoZSuAFxOPw4dJ7bCOyLd98d386yfW9DWSm5euBNnDw/7D7kPT+8Y
	 MIsJmGiHMjJD7YyJSVs8NesQCherB6++aNb85SEX3yDcFzJqkIwlmBC2u6G9X46Knzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=gIq0cyQE;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEF4606A331;
	Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEF4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=gIq0cyQE
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261218140005euoutp0291e03576198bbd6833af478a6dc36bd9~yXd02oHmo2905229052euoutp02U;
	Fri, 18 Dec 2026 14:00:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261218140005euoutp0291e03576198bbd6833af478a6dc36bd9~yXd02oHmo2905229052euoutp02U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797602406;
	bh=LxyHwJxHINk7wi+d9R5pH9RS4bBLLqGDPtRVEtJ9jlc=;
	h=From:To:Cc:Subject:In-Reply-To:Date:References:From;
	b=gIq0cyQEFQvnChuAljeDyrhHZAelj5YmK7YHaw99ZRjue36OaQ0Bs2Z0HcUqtDTfg
	 ecoB9wUjXPstsy6XfXkGKdzRXv24RF/TP76mtCm+I95zqDw5fhZ7RVwgAqgqroBYKo
	 fLWFH1/v2aIovGFOAruMTQPgjS5qJ4A2TC9PsUVE=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218140005eucas1p1092b9fbfc32711dcc86befd14c5399e7~yXd0nCBeF0745507455eucas1p1I;
	Fri, 18 Dec 2026 14:00:05 +0000 (GMT)
Received: from localhost (unknown [106.120.51.111]) by eusmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261218140005eusmtip1e5512e5d8a1671600fd6e774095710f8~yXd0gDzb20524305243eusmtip1U;
	Fri, 18 Dec 2026 14:00:05 +0000 (GMT)
From: Lukasz Stelmach <l.stelmach@samsung.com>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,  "David S. Miller"
	<davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,  Jakub Kicinski
	<kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: ax88796c: validate the packet length from the
 RX header
In-Reply-To: <20261218022406.136649-1-guozh23@xiaopeng.com> (Guo Zihao's
	message of "Fri, 18 Dec 2026 10:24:06 +0800")
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Fri, 18 Dec 2026 15:00:05 +0100
Message-ID: <oypijd1p7e8za2.fsf%l.stelmach@samsung.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-="; micalg="pgp-sha256";
	protocol="application/pgp-signature"
X-CMS-MailID: 20261218140005eucas1p1092b9fbfc32711dcc86befd14c5399e7
X-Msg-Generator: CA
X-RootMTR: 20261218140005eucas1p1092b9fbfc32711dcc86befd14c5399e7
X-EPHeader: CA
X-CMS-RootMailID: 20261218140005eucas1p1092b9fbfc32711dcc86befd14c5399e7
References: <20261218022406.136649-1-guozh23@xiaopeng.com>
	<CGME20261218140005eucas1p1092b9fbfc32711dcc86befd14c5399e7@eucas1p1.samsung.com>

--=-=-=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

It was 2026-12-18 pi=C4=85 10:24, when Guo Zihao wrote:
> ax88796c_rx_fixup() takes the packet length from the RX header and trusts
> it: the only check is that it is the complement of the value in the next
> header word, so a frame whose two fields agree with each other passes no
> matter how large the length is.  The buffer, on the other hand, is sized
> from the word count the bridge reported in P0_RCPHR, and may be much
> shorter than RX_HDR1_PKT_LEN allows.
>
> With netif_msg_pktdata() enabled, the length is then passed straight to
> print_hex_dump(), which reads that many bytes out of the skb -- past the
> end of the allocation when the two lengths disagree.  A malformed frame
> is enough to read roughly 2 KiB of adjacent heap into the kernel log.
>
> Reject the frame when the header length does not fit into what was
> received.  Such a frame is corrupt in any case, and this also keeps the
> length used by skb_pull() and pskb_trim() inside the buffer.
>
> A userspace copy of ax88796c_rx_fixup(), given a 64-byte buffer from
> P0_RCPHR and a header whose length and complement say 2047 bytes, is
> reported by AddressSanitizer:
>
>   ERROR: AddressSanitizer: heap-buffer-overflow
>   READ of size 1
>   0 bytes to the right of 64-byte region
>
> Fixes: a97c69ba4f30 ("net: ax88796c: ASIX AX88796C SPI Ethernet Adapter D=
river")
> Cc: stable@vger.kernel.org
> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/net/ethernet/asix/ax88796c_main.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/drivers/net/ethernet/asix/ax88796c_main.c b/drivers/net/ethe=
rnet/asix/ax88796c_main.c
> index 11e8996b33d7..5f7c1902152a 100644
> --- a/drivers/net/ethernet/asix/ax88796c_main.c
> +++ b/drivers/net/ethernet/asix/ax88796c_main.c
> @@ -469,6 +469,14 @@ ax88796c_rx_fixup(struct ax88796c_device *ax_local, =
struct sk_buff *rx_skb)
>  	}
>=20=20
>  	len =3D rxhdr->flags_len & RX_HDR1_PKT_LEN;
> +	if (unlikely(len + sizeof(*rxhdr) > rx_skb->len)) {

This is never going to happen because the rx_skb->len as calculated on
line 514[1] is large enough to accomodate struct rx_header.

512        pkt_len =3D AX_READ(&ax_local->ax_spi, P0_RCPHR) & 0x7FF;
513=20
514        w_count =3D round_up(pkt_len + 6, 4) >> 1; // <--- 6 is the size=
 of struct rx_header
515=20
516        skb =3D netdev_alloc_skb(ndev, w_count * 2);


> +		netif_err(ax_local, rx_err, ndev,
> +			  "Invalid packet length %d\n", len);
> +		this_cpu_inc(ax_local->stats->rx_frame_errors);
> +		kfree_skb(rx_skb);
> +		return;
> +	}
> +
>  	if (netif_msg_pktdata(ax_local)) {
>  		char pfx[IFNAMSIZ + 7];

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree=
/drivers/net/ethernet/asix/ax88796c_main.c?h=3Dv7.3#n512
=2D-=20
=C5=81ukasz Stelmach
Samsung R&D Institute Poland
Samsung Electronics

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXpuyqjq9kGEVr9UQsK4enJilgBAFAmslPGUACgkQsK4enJil
gBCuBAgArsM2InyJA28bkHxGWlwj9u5LPP4keXT7qgvzE6mSAEwNvliJ3t+/ypwB
H0yve26NpdtHcnpaVllNzVzzdWOQ/He97QNlPG9bkrBmhdqsxwwCUYue4pyeXCUy
PdsSUdUUkZwFr89UZ2Zhq60VDFkBhxTeU26IrNffn58AoQjyaWLI7fSJ7py8t/V4
gCjUSwetOBsfwat94AC/oPdG0vSqOxgEEus3u7q7xMO3eoi11URgWCTF7n1BNb+j
yrB/ly60hIT9gBUHM2ZfVij9j15yF31+9hiKn6I+5BsF1sQXwCo6i34ZFdpmNaWF
bApMoq8EoxTH4DEb+idaxzJGxBQ0FQ==
=W6Xh
-----END PGP SIGNATURE-----
--=-=-=--
