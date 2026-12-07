Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670025;
	b=PiloxVdqlES+ZWa7bcHa6LzWfXOP0ZHPMW6LL7Q+tHUHi9CYWN8SH/Wm90vqMZnCue43
	 BikgOCDBasBXpr+xU9lgbSNEBIR1gT03ENENQ0PA6xpZ6wrQ9477grqvuFe9DCllrA/0s
	 watYyXc17k9QWhLkIAz4XkZiRO9JcJScREVp0+SRQPQIkFLgbQ9pkSxAipujfKi/oyG+U
	 pfUeucehygXeX2r9Bwx6BIGB02WpyBuuB3mmcdD7Ebe022YU4LDlrnB10kZvf1aHM6Ozs
	 9W2yExSGVCyyGJc3CL9z8uzqJsmpGY6FjYViyNKXoCThLjKT42YL6nqGgagtm7Ikxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670025;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=JCF4prfP0KhKCH3POGrJi1dWSMuNYn4M06nYwXbd3gA=;
	b=lZKS3VghvkXEI3qAItvRWkACpOv+pCgVZhljSfIEpwXGddiS/wI8MqXvPPUxQmWvika4
	 jFwfwgvxIMm5lTD9Cqvzu3ZYjGweDXS8p39FZMujTSy28cxyymSsYCRbLuOMn+VOKj9dG
	 XwzzHzRrk8i30B1p9oTuS29YxB2Ob4QTtZwwiV+ci13CRzxtg3nMZGGryyC08WaXlKTXo
	 94Niwd8Uuo1PQ2SYhyCTD05mvywn4Do6EEjqgkx9MkLC6OMiEmGO5wiYwWOlQfJAyaZ+2
	 8sDO9qGST6KbGwNXOzsre4TjoqKP2COLd1v9Ww3opyA5eb6/wIE+JXRBfiHpdP3qnZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n7AqpDdQ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EEA606A31D;
	Mon,  7 Dec 2026 19:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=n7AqpDdQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796670015;
	bh=duJnYpadt3ziD/wbyDYdduowJVeuwc7omTmKc4vQibY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=n7AqpDdQDuSP25rIUeZpK2HGoul6cQWfAuYa0P3DfwPrWoKYLiGyeZ0lMYcf1rbxO
	 aFf1xm/fpA+EfrN5Xd8CuIRGfPRMoR6cVDAax/fr8geU0bN2CiiqjIDbf6xFZytYTb
	 9w67CFon94e8N2roM4FSoER5ykitirZGgSPEafSJWnk4ta40/H1x1qSuvpx7KmMgV4
	 fJDcsRi5kxepZe3waFxhlcQ1kGTt7SqfgIQBfACJNq3NAr/aMvBgEyRE9/R0ESyEvH
	 mwzrfrOswU+sRUVm++OJX9vSsBqru3QvS0Hi4Mokh6GeXvIZkg8ddom2z9hEHY+bD9
	 R4zS2AO7LFJPQ==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AE69317E0B59;
	Mon, 07 Dec 2026 20:00:13 +0100 (CET)
Message-ID: <aef4b2b21ad99586b54af1349c411a96abd24261.camel@collabora.com>
Subject: Re: [PATCH 1/2] media: verisilicon: Match the VPU981 line stride
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: aiyengar1990@gmail.com, Benjamin Gaignard
 <benjamin.gaignard@collabora.com>,  Philipp Zabel <p.zabel@pengutronix.de>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner	
 <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 14:00:11 -0500
In-Reply-To: <20261204-av1-ref-stride-v1-1-5d86fb6d6858@gmail.com>
References: <20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com>
	 <20261204-av1-ref-stride-v1-1-5d86fb6d6858@gmail.com>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-sX0M1fuU+S3Os22wuhuK"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

--=-sX0M1fuU+S3Os22wuhuK
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Le vendredi 04 d=C3=A9cembre 2026 =C3=A0 07:12 +0000, Arun Iyengar via B4 R=
elay a
=C3=A9crit=C2=A0:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The VPU981 writes its 4x4 tile rows with a line stride of
> ALIGN(ALIGN(width, 8) * depth, 128) / 8 bytes. The driver took the
> stride from the width rounded up to 16 pixels, without alignment:
>=20
> - 10-bit widths that are not a multiple of 64 got a shorter stride, so
>   the luma overran the chroma and the chroma the motion vectors.
>   av1-1-b10-23-film_grain-50 (352x288) decodes wrong from its second
>   frame.
> - 10-bit widths that are not a multiple of 16 can get a longer one:
>   NV15_4L4 at 328x288 has bytesperline 420, the decoder uses 416.
>=20
> Align the 4L4 strides to 16 bytes and round the AV1 and 4L4 widths up to
> 8 pixels. The post-processed formats keep their 16 pixel step, so check
> the frame size against the reference format, which can now be narrower.
>=20
> Fixes: 003afda97c65 ("media: verisilicon: Enable AV1 decoder on rk3588")
> Cc: stable@vger.kernel.org # 7.2+
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> For stable: hantro_av1.c and its size check are not in 7.4 or older;
> drop that hunk there.
> ---
>  drivers/media/platform/verisilicon/hantro.h          |  2 ++
>  drivers/media/platform/verisilicon/hantro_av1.c      |  8 ++++----
>  drivers/media/platform/verisilicon/hantro_v4l2.c     | 10 ++++++----
>  drivers/media/platform/verisilicon/rockchip_vpu_hw.c |  8 +++++---
>  4 files changed, 17 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/=
platform/verisilicon/hantro.h
> index 1efa032506e1..8597a8611d8d 100644
> --- a/drivers/media/platform/verisilicon/hantro.h
> +++ b/drivers/media/platform/verisilicon/hantro.h
> @@ -285,6 +285,7 @@ struct hantro_ctx {
>   * @frmsize:=09Supported range of frame sizes (only for bitstream format=
s).
>   * @postprocessed: Indicates if this format needs the post-processor.
>   * @match_depth: Indicates if format bit depth must match video bit dept=
h
> + * @stride_align: Byte alignment of the line stride written by the decod=
er
>   */
>  struct hantro_fmt {
>  =09char *name;
> @@ -296,6 +297,7 @@ struct hantro_fmt {
>  =09struct v4l2_frmsize_stepwise frmsize;
>  =09bool postprocessed;
>  =09bool match_depth;
> +=09u8 stride_align;
>  };
> =20
>  struct hantro_reg {
> diff --git a/drivers/media/platform/verisilicon/hantro_av1.c b/drivers/me=
dia/platform/verisilicon/hantro_av1.c
> index 2e79de145f48..d83a182f8a28 100644
> --- a/drivers/media/platform/verisilicon/hantro_av1.c
> +++ b/drivers/media/platform/verisilicon/hantro_av1.c
> @@ -413,13 +413,13 @@ int hantro_av1_prepare_run(struct hantro_ctx *ctx)
>  =09/*
>  =09 * The frame size comes from userspace. The decoder writes a frame of
>  =09 * that size, upscaled to upscaled_width, into buffers that are made
> -=09 * for the CAPTURE format, so the frame has to fit in that format. As
> +=09 * for the reference format, so the frame has to fit in that format. =
As
>  =09 * the format is within the limits of the decoder, this also keeps th=
e
>  =09 * frame height in the range the tile column buffers can be sized for=
.
>  =09 */
> -=09if (ctrls->frame->frame_width_minus_1 >=3D ctx->dst_fmt.width ||
> -=09    ctrls->frame->frame_height_minus_1 >=3D ctx->dst_fmt.height ||
> -=09    ctrls->frame->upscaled_width > ctx->dst_fmt.width)
> +=09if (ctrls->frame->frame_width_minus_1 >=3D ctx->ref_fmt.width ||
> +=09    ctrls->frame->frame_height_minus_1 >=3D ctx->ref_fmt.height ||
> +=09    ctrls->frame->upscaled_width > ctx->ref_fmt.width)
>  =09=09return -EINVAL;
> =20
>  =09ctrls->film_grain =3D
> diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/m=
edia/platform/verisilicon/hantro_v4l2.c
> index 8d9545423c65..d6e5834e39ab 100644
> --- a/drivers/media/platform/verisilicon/hantro_v4l2.c
> +++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
> @@ -141,8 +141,9 @@ hantro_set_reference_frames_format(struct hantro_ctx =
*ctx)
>  =09ctx->ref_fmt.height =3D ctx->src_fmt.height;
> =20
>  =09v4l2_apply_frmsize_constraints(&ctx->ref_fmt.width, &ctx->ref_fmt.hei=
ght, &fmt->frmsize);
> -=09return v4l2_fill_pixfmt_mp(&ctx->ref_fmt, fmt->fourcc,
> -=09=09=09=09   ctx->ref_fmt.width, ctx->ref_fmt.height);
> +=09return v4l2_fill_pixfmt_mp_aligned(&ctx->ref_fmt, fmt->fourcc,
> +=09=09=09=09=09   ctx->ref_fmt.width, ctx->ref_fmt.height,
> +=09=09=09=09=09   fmt->stride_align ?: 1);

Can't you default stride_align to 1 instead of repeating that?

>  }
> =20
>  const struct hantro_fmt *
> @@ -364,8 +365,9 @@ static int hantro_try_fmt(const struct hantro_ctx *ct=
x,
> =20
>  =09if (!coded) {
>  =09=09/* Fill remaining fields */
> -=09=09v4l2_fill_pixfmt_mp(pix_mp, fmt->fourcc, pix_mp->width,
> -=09=09=09=09    pix_mp->height);
> +=09=09v4l2_fill_pixfmt_mp_aligned(pix_mp, fmt->fourcc, pix_mp->width,
> +=09=09=09=09=09    pix_mp->height,
> +=09=09=09=09=09    fmt->stride_align ?: 1);
>  =09=09if (ctx->vpu_src_fmt->fourcc =3D=3D V4L2_PIX_FMT_H264_SLICE &&
>  =09=09    !hantro_needs_postproc(ctx, fmt))
>  =09=09=09pix_mp->plane_fmt[0].sizeimage +=3D
> diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drive=
rs/media/platform/verisilicon/rockchip_vpu_hw.c
> index 614d54e3a8ef..1248f9086ff1 100644
> --- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
> +++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
> @@ -330,10 +330,11 @@ static const struct hantro_fmt rockchip_vpu981_dec_=
fmts[] =3D {
>  =09=09.fourcc =3D V4L2_PIX_FMT_NV12_4L4,
>  =09=09.codec_mode =3D HANTRO_MODE_NONE,
>  =09=09.match_depth =3D true,
> +=09=09.stride_align =3D 16,
>  =09=09.frmsize =3D {
>  =09=09=09.min_width =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_width =3D FMT_4K_WIDTH,
> -=09=09=09.step_width =3D MB_DIM,
> +=09=09=09.step_width =3D 8,

the macro was to give it a meaning, can you de-hadcode it?

>  =09=09=09.min_height =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_height =3D FMT_4K_HEIGHT,
>  =09=09=09.step_height =3D MB_DIM,
> @@ -343,10 +344,11 @@ static const struct hantro_fmt rockchip_vpu981_dec_=
fmts[] =3D {
>  =09=09.fourcc =3D V4L2_PIX_FMT_NV15_4L4,
>  =09=09.codec_mode =3D HANTRO_MODE_NONE,
>  =09=09.match_depth =3D true,
> +=09=09.stride_align =3D 16,
>  =09=09.frmsize =3D {
>  =09=09=09.min_width =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_width =3D FMT_4K_WIDTH,
> -=09=09=09.step_width =3D MB_DIM,
> +=09=09=09.step_width =3D 8,

You did not explain why you moved from 16 to 8, and no something like 4.
Its also hardcoded.

Nicolas

>  =09=09=09.min_height =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_height =3D FMT_4K_HEIGHT,
>  =09=09=09.step_height =3D MB_DIM,
> @@ -359,7 +361,7 @@ static const struct hantro_fmt rockchip_vpu981_dec_fm=
ts[] =3D {
>  =09=09.frmsize =3D {
>  =09=09=09.min_width =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_width =3D FMT_4K_WIDTH,
> -=09=09=09.step_width =3D MB_DIM,
> +=09=09=09.step_width =3D 8,
>  =09=09=09.min_height =3D ROCKCHIP_VPU981_MIN_SIZE,
>  =09=09=09.max_height =3D FMT_4K_HEIGHT,
>  =09=09=09.step_height =3D MB_DIM,

--=-sX0M1fuU+S3Os22wuhuK
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxcCOwAKCRDZQZRRKWBy
9MbgAQDCUJ4pvoDyfO/5Il8N71SuZxGnN0Lkz+E+iw/AXcCssQD/fkRtWolzsC04
DNDSf55UTf6zFYZ2zbXFT8lXkjcT3gE=
=VeBD
-----END PGP SIGNATURE-----

--=-sX0M1fuU+S3Os22wuhuK--
