Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820658;
	b=py94VshdxOlny+85hNjC01VstZjCxw5ltfNsQ2uliy+Wh7IlR8Mzz/TeyK+TtzXfLKzM
	 Nhwd4SiLqXyk+Vs3X2VJDVdM6zbkRpPpiIdiu3h3yrrGRmKxiDxvADSh1qsCWFHvdkkN8
	 9LCh0G7EEoI/Wq3/nAIfLd7ZlFmHz5PqghA/NGc0pRe6cTZYQlWvzICOpee0BMAOMyRS3
	 mGNJF9MPoQj1eMEsvlLlFRCEOOU/iAAQJ54PXyqpB4xHdfhwJI84jbc/981qQgAzcLyw2
	 H4QkBkB+r8dR+qqJMuc4eXydgaqipEL+kGIkaCJG//CLaEM/kKYJMANdWjGc4xNBVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820658;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=aSeHmLMKjOBJjGcGa+xSx1ekQs5ZpJ3ybvXJC0cIaUU=;
	b=plVrJi3MWTEBfDFaRebOFfK4y51EcQvZJ4gKvlNV+tjub2xh0vEs3tV4Zl1Atdy6CZOY
	 VyewbFqeMMhg0TGP4iU9qUhcm+jL3weUFkqymcDb8nlvZL4NsLstyZxF6UXSs9r90A8Mr
	 cNr9pd8cnnAI/LWXOVPRJndeuClwEFgH7NmSQycNMrIZ6XQJ6IUueoO/pqQyE9X+gg7lc
	 0KasBVK39kR2UE34e9Ly2sgNmsTeDY69XLaYKZjiSsHIZL++UC5JVzrxvDUVk5mcohWmu
	 4Ix39o9sx52ABG25BJvku3QiQzTT9C5Gm3yZtzwX2A3GridQ69TDqAFR3DvrCGjP5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=linosanfilippo@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XSdIgLcT;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19547606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19547606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=linosanfilippo@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XSdIgLcT
DKIM2-Signature:  i=1; m=1; t=1797820655;
 mf=PExpbm9TYW5maWxpcHBvQGdteC5kZT4=;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:QraapWWGRmzNer5LY4WtbgQr1Dpj
   PVpwO1gnXLNMaMeAbROGRk0eQ7CQXu/scSb9QcklD44OhISDWOFJHwXUASrWGuqirHPmFhgSsBc
   k0j2ZiYbtUkYPT/uRAdOpF3MNFovwsLJFYjqOB9gAWThtiTdDY1waNacYPGELtaQ3eECkWiBQtu
   WEdydpFDU5anCl0I+nJumk3LEEr92is0QrT3JjRqK1CksEcHt6qoSfiP1xWOV/5GLswOUk+wCC/
   4WHOQwmMIOEq10i/Zq+04P47DFa9PybOCbOypsLZerroE2Ed/CXJVovc5j/d6UKoYDwkVzOAMnp
   MmXsg+wpxd0qvw==;
Message-Instance:  m=1;
 h=sha256:
   IL7NafDNiFjiFKww1yO02YqQBZzVngamvIbKfXkYDRY=:
   UuWuyBxOg/hylQdfZ9WjlxAOey3HI8QiY3htFYkbMuQ=,
  sha512:
   trjWn482HdykuPgrou5+pdtxreYPho45HIU/Ptkna7qpyFLsYJCHBnouOR1SZ4C4xQ1h5SnmfCzc+UeKzvA+2g==:
   tR8xekFRU7+1x0WYLwEiLEryeTTtRVz5XmXbhY21+8OlTK+ppqZMh+TX+5HoyH8aW5h/QKTYUrE8EO+hJzRkDA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797820637; x=1798425437; i=linosanfilippo@gmx.de;
	bh=aSeHmLMKjOBJjGcGa+xSx1ekQs5ZpJ3ybvXJC0cIaUU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XSdIgLcTebfITeiIueAZVdc/CSX3SJkfi5QWOQs2zdYl0MmPXAe5fGeM+zdTVQwT
	 bocAx4foYRB715kCAYfFt9YjW1n7F8+QlQVIgk+dmy5vRwicRCVmbKFXcSFJ6HksL
	 Bq0LUItVcJPVa/OxvWT7+Mk+G4GWX9Hx94QpKDPC/8RCkgnp5zczqBpXFTxQtsEpW
	 HOZmEFoOLwBAgVTySNkN0yVquTvMxUR1hejbYQXroHV7PLpBt3xWp7xsV/qWlFb3P
	 yRFghKJrQY/4bXztpMfbM11IQBkweYs6OUZWISVnei6Q859sqgAVcDBa7pifoH1m1
	 FgZCCknsQzExhKNV4g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MGz1f-1xbuuN3xtD-005Vwn; Mon, 21
 Dec 2026 03:37:17 +0100
Message-ID: <75e07724-43ef-47a8-9c7e-76a5f7f7ea66@gmx.de>
Date: Mon, 21 Dec 2026 03:37:12 +0100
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
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
To: Guo Zihao <guozh23@xiaopeng.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Lino Sanfilippo <LinoSanfilippo@gmx.de>
In-Reply-To: <20261218022405.136461-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:K4DgDHH5t4OuzbXjhxIXSOfoQVfLfIpoP6gXTwUTfDUSJ0vS6+i
 1Gy2Q1sE1xV0skhiuK52vLYtA5unzxAUOoH4QN6HUehUD/AZTELddRvAyfbT71yzuD2hOL6
 g39cx7U1C6evWTCGCJK3j1msLrJfqiOSmI6SQmVyegWecRp1PoHfEjUhq2pibWGSiuIuQ3k
 QqtF1JipXlbNKIFKwVkSQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:b6NLjBLm4vM=;4+tf0WYdsFv9Cf1LdqFubhvrsVm
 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


Hi Guo,

Am 18.12.26 um 03:24 schrieb Guo Zihao:
> Both firmware loaders read more bytes than the size check they perform
> allows.
>=20
> slic_load_rcvseq_firmware() reads one 4-byte instruction word and one
> instruction data byte per sequencer instruction, that is five bytes per
> iteration, after having read the instruction count itself:
>=20
>         4 + 5 * codelen
>=20
> but it only rejects firmware whose size is smaller than codelen + 4.
>=20
> slic_load_firmware() sums the section headers and the contents into
> datalen, while the code area it reads is longer than that: one instructi=
on
> word is read before the first pass, and the second pass reads an
> instruction word before each section, in addition to the section content=
s
> again, so it reads
>=20
>         datalen + 4 * numsects
>=20
> bytes.  The sum in datalen is also 32 bit wide, so section sizes taken
> from the image can wrap it and pass the check.
>=20
> Compare the required bytes against the image size without wrapping, and
> leave room for the extra instruction words.
>=20
> A userspace copy of the two loaders, given a 64-byte sequencer image wit=
h
> codelen =3D 60 (the loader reads 304 bytes), a 68-byte main image with o=
ne
> 56-byte section (the loader reads 72 bytes) and an 80-byte image with
> three 16-byte sections (the loader reads 88 bytes), is reported by
> AddressSanitizer:
>=20
>   ERROR: AddressSanitizer: heap-buffer-overflow
>   READ of size 4
>   0 bytes to the right of 64-byte region
>=20
> Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethern=
et driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/net/ethernet/alacritech/slicoss.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/eth=
ernet/alacritech/slicoss.c
> index c1949ca060ca..238d839c0b84 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c
> @@ -1070,7 +1070,7 @@ static int slic_load_rcvseq_firmware(struct slic_d=
evice *sdev)
>  	codelen =3D slic_read_dword_from_firmware(fw, &idx);
> =20
>  	/* do another sanity check against firmware size */
> -	if ((codelen + 4) > fw->size) {
> +	if (codelen > (fw->size - 4) / 5) {
>  		dev_err(&sdev->pdev->dev,
>  			"invalid rcv-sequencer firmware size %zu\n", fw->size);
>  		err =3D -EINVAL;
> @@ -1111,7 +1111,7 @@ static int slic_load_firmware(struct slic_device *=
sdev)
>  	u32 sectstart[SLIC_FIRMWARE_MAX_SECTIONS];
>  	u32 sectsize[SLIC_FIRMWARE_MAX_SECTIONS];
>  	const struct firmware *fw;
> -	unsigned int datalen;
> +	size_t datalen;
>  	const char *file;
>  	int code_start;
>  	unsigned int i;
> @@ -1156,10 +1156,11 @@ static int slic_load_firmware(struct slic_device=
 *sdev)
>  	}
> =20
>  	/* do another sanity check against firmware size */
> -	if (datalen > fw->size) {
> +	if (datalen > fw->size ||
> +	    fw->size - datalen < 4 * numsects) {
>  		dev_err(&sdev->pdev->dev,
> -			"invalid firmware size %zu (expected >=3D %u)\n",
> -			fw->size, datalen);
> +			"invalid firmware size %zu (expected >=3D %zu)\n",
> +			fw->size, datalen + 4 * numsects);
>  		err =3D -EINVAL;
>  		goto release;
>  	}


The fix for slic_load_rcvseq_firmware() looks good, however the change in
slic_load_firmware() breaks driver initialization on real Alacritech hardw=
are.
The reason is that the firmware images do not contain any trailing padding=
 bytes:

  slicoss 0000:05:06.0: invalid firmware size 81940 (expected >=3D 81948)
  slicoss 0000:05:06.0: error -EINVAL: failed to load firmware
  slicoss 0000:05:06.0: failed to initialize driver

The firmware size is exactly datalen (4 + 2 * 8 + 81920 =3D 81940 bytes fo=
r
2 sections). Requiring `datalen + 4 * numsects` rejects valid firmware fil=
es.

Instead of increasing the required firmware size the loops should IMHO sto=
p
pre-fetching an extra dword past the end of each section/firmware (and pro=
perly
advance `idx` by `sectsize[sect]` when skipping sections with `base < 0x80=
00`
in the second pass).

For example, reading the low and high dwords directly inside the inner loo=
ps
avoids any out-of-bounds read while keeping the `datalen > fw->size` check
intact (with `datalen` changed to `size_t` to prevent the 32-bit wrap-arou=
nd).

Regards,
Lino







