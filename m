Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823669;
	b=NvaKZ93zz5Cz6V9uPevSgnoeGDCC6y9//bleQlYVK+IYN3DeJFOGjogHfvizlvMe/C4z
	 OzpIA+gTzrT3+MowjrmS5IdvxbqgHyUfIh0kSm2xwcjOhwYbG7nrR3378R+FDcnqAvGUW
	 CX9FJ6fm3dijq6OzDPkGLYOIemCcJWDq97yyLxMk7GwSfjFhi1TN5zbd+8ad8Oi+rYQGM
	 5GCb66qv6fLDYEa7/IIgkSP/OKtXOtYEwrmjOGeFgNDPUnqz6yJ1P9JSCyZg/8fxmIzfM
	 L9RYcTggXAfPWFoQfwqVDdZzE0S4ORFx0QuXBh2sAilqEFzUUwFaL9QnmlK4czrdjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823669;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=klqcWsm1M2kkovcERJuy1aQ+33btXwC4K/Byn+tovx8=;
	b=vVPsev+4PJS6AaK+D2mrljpwP+349mgMbfbcrjgdhW8Fi5p5JwMyaqtDURl15aHC+vMC
	 U1NJ6uxR8B8P8TTPaSewdYo34Bj85t1jLjnSUMJ7LkGbsQcS9d75npMurYX8zARFOHLH6
	 RG9XvyD2sB4iOCxifCeN2rywJGYNh+UOb3/lZVCfAnaoYuTnh9IlggK7tllNwciLsLJ4x
	 4/872gXsRjrudR2XeiXg3rS7BXymflaKBPZEXRy4XfcTXB8ZACA5uGeuDNEMdFkYgy6oE
	 x2zc4qMIGqNK3PPMKY0NfQFr0jucEatg/ew9dQqM+Dn6g1O1VWpQNwciEb0KM1fYoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=linosanfilippo@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EDP3A+Ci;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147B7606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=linosanfilippo@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=EDP3A+Ci
DKIM2-Signature:  i=1; m=1; t=1797823666;
 mf=PExpbm9TYW5maWxpcHBvQGdteC5kZT4=;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:CuKajZNjQPOklDxCceo+TlmRA3LR
   oiUmuSHBgMmErXghZFnTSTaRhdBD0ywT3jBI4QjfLwLVY+T4+QOZSocJBFNc0fs8HZ6jE5RixWN
   OwXJD23NAUiiaPi/cUghJxubvD0fmpTfoul7PgZF4t6VeGiMZUlkXQhmh33G0UJOyhG+FqqtzLi
   /EzAkYuf4q4IZFNuwkhK6qvE8+w9qTxRAUy5H/U1k04/2iTdq5SwFlyvXdaXRamW2SlyjBmBsXV
   0II7nYFkgER2OhzMJvwICHMdVgNZOjJb97HfMbpQnF8cg5Ged/mjSiS1K4hqV7bSoqSWZJif8Go
   J+gyiI/yhgQ51A==;
Message-Instance:  m=1;
 h=sha256:
   xBJa+MP/dAindNbtWeTIVaCyJBwwIlfZouhZXo29yBo=:
   wSujRIlvRU5Hco42FshHE2wFaX4IVsZyfChrCGkOIDc=,
  sha512:
   0kMWPGyEO74UlO5fDn+b/YF78he+VE96yBQNvkWZKp+dAf1kNJmPk11+Q3K2im2UWUOeaCAoopPhBMJaOGfUGA==:
   1WJZ8fhdftGGh9Fx2tcEgtvMs9uoXwlO5fAZIzmXT6/LrRSf35WEN5HO6x+10C9F8v8tZNU6HHLHHhHeItF8UA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797823643; x=1798428443; i=linosanfilippo@gmx.de;
	bh=klqcWsm1M2kkovcERJuy1aQ+33btXwC4K/Byn+tovx8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=EDP3A+CiwEMNK1+5OU0v7nnJBDDgAfXc+LrVz1aqVMdtLa1rzTyiEBU5Kvj+m519
	 uu6AmvNj2U3jgwIQnJtvXyXV73Vkt8hVtJJJuY5BFwOKnZm2WawTCTNtjSAs8XFra
	 WuahQKMNmJpxGBPiD5ZJ0I7VZBotfdrJlMATsLX8T08pLCESvkcn5nU2UPR8SySoZ
	 G4A02DYaCoPyJsv50NvFe1T53oU5rfM1n30ukZna8XevG58/m76zB0H/4J2lvmNR+
	 XRg5AKQpx2QBb29UNwntsymdOEwpuNL8wc//C9nYFegCvi3YdL2cEH8yC6VGq2Ur/
	 SVRl+P8H45BO5UXXlA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MpDJX-1y9sOa0wil-00nE5v; Mon, 21
 Dec 2026 04:27:23 +0100
Message-ID: <678053da-bddd-4334-b2b4-16ac5ece6d90@gmx.de>
Date: Mon, 21 Dec 2026 04:27:21 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: slicoss: reject transmit completions that name
 an invalid buffer
To: Guo Zihao <guozh23@xiaopeng.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261217072118.2322030-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Lino Sanfilippo <LinoSanfilippo@gmx.de>
In-Reply-To: <20261217072118.2322030-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FIfeYL9/pId2aMbhGmpH3df4QxXssiK3IQgfl/UZYZpRG/Gp1Z9
 r7b38TcCyTSLrAOFfqIDxmAHwgavWQ4kPjshv3UlXobh5Wyc2ePFbMHtaLqshQiHfaB9bkd
 E4FTggwu9dAyU3GqbtNT3W7NGID6KF1YqFMlcADoqZGecUjNEBInUaolX/IzeZ18kkUdUns
 0c+KEe/PK1+IuJv/d9g3g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Evx/0Gt95NI=;DGB23cMsaiz1JadKkgAjtI8usKE
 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


Hi Guo,

Am 17.12.26 um 08:21 schrieb Guo Zihao:
> slic_next_compl_idx() derives the transmit buffer index from the status
> descriptor the device writes:
>=20
> 	idx =3D (le32_to_cpu(stat->hnd) & 0xffff) - 1;
>=20
> The value is only compared against SLIC_INVALID_STAT_DESC_IDX, so only a
> low field of zero is rejected.  Every other result up to 65534 is return=
ed
> as an index into txq->txbuffs[], which holds SLIC_NUM_TX_DESCS entries, =
and
> slic_xmit_complete() then unmaps the DMA address stored there and frees =
the
> skb pointer stored there.
>=20
> Treat an index that does not describe a ring entry as an invalid
> completion, the same way as the empty descriptor above.
>=20
> A userspace copy of slic_xmit_complete(), given a status descriptor with
> hnd =3D 0x101, indexes txbuffs[256] and is reported by AddressSanitizer:
>=20
>   ERROR: AddressSanitizer: heap-buffer-overflow
>   READ of size 8
>   0 bytes to the right of 10240-byte region
>=20
> Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethern=
et driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/net/ethernet/alacritech/slicoss.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/eth=
ernet/alacritech/slicoss.c
> index c1949ca060ca..15e4e7a1bc3f 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c
> @@ -90,6 +90,8 @@ static unsigned int slic_next_compl_idx(struct slic_de=
vice *sdev)
>  		return SLIC_INVALID_STAT_DESC_IDX;
> =20
>  	idx =3D (le32_to_cpu(stat->hnd) & 0xffff) - 1;
> +	if (idx >=3D SLIC_NUM_TX_DESCS)
> +		idx =3D SLIC_INVALID_STAT_DESC_IDX;
>  	/* reset desc */
>  	stat->hnd =3D 0;
>  	stat->status =3D 0;

Reviewed-by: Lino Sanfilippo <LinoSanfilippo@gmx.de>

BR,
Lino


