Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239930;
	b=gOyAKNV5x4fOtsqgoIJjj8jde3NnFQXqcQRagiUjT+zV5t5gd/z9J/gNs2pJcnEjLNUW
	 YeQkRCiEPbQMr3m/xM8jrjUFp2CNuy8MBQlLNnN+AL1SeYhCzjNU9llYQ4hSIaUGQTgV/
	 zPPESRCXR7l6WT+okjUm36E7yIgS2v0Kb+C/lIJ3ke+sqZI1GMS3JmheXh9vNjjna6kfg
	 qavHMGEkBlJ/SxBEj27yF8ClBACXCa3/NzHk6PQWcWKQXoX3nxMMvcZvMI1LXoSkvrtSj
	 kWvEOznx36kgdLPhLaf8ZdAYmHx6ZiM1noPA/R4euNX2LnDPGRmhh+coYWl7Vbc9VKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239930;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=vwtRuLaB3+lZ47EkOsoMS3nrd/6Bf3Wro9H3sXjtzmY=;
	b=gO42fyO2/iZNPSTKDsHVhaopbCjwqx9hLW6tIKK8vZfas+Rr28oA6SK8QGbJTYm+inNl
	 3D0x0JvAztZfTFC7u5FsB69Tcvm/yuCzt6dXCQzU6/LOPeeIQrpAnYc69aiJCWan09P/m
	 q5yd9jJhlEd3xx+bLPpWPo4ZknGHkp2tM6P+hjfgkUQ8Xw+FCdmtC3QjEh9ne5TIFqQWs
	 A6DQrTbZNCr980GKsCZ0trrlOz5QXA0rUcwjwCp7DZkUFjS9ngDZSrJV2dnQp/Azx8mjJ
	 MeXdYRak0SLSR669/uqjIMWiwhpUIIFoNnlWB8Q9UfW7qkO505l3Gd0RpF/J0tK1m9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="e6X6/PKW";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D2D606D18B;
	Mon, 14 Dec 2026 09:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D2D606D18B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=e6X6/PKW
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 65ABFC59;
	Mon, 14 Dec 2026 10:15:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797239753;
	bh=fMn89/XusJfaa2lD4fISVD8lqF4Gb+/2uqbakvynauQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=e6X6/PKWoiuL3iWy5hrtEca5HW3zAC//x1zQ+NY7JczeQuKhTZ/O4ILFqVowEbp+R
	 72/6KgglgzjgJM6mzVR6NDNz1saBpKCGl7vUf+KYdiIf7Ur96epYfSKMcikSOA2zhf
	 kWtrryv8dH8aZNQ+QkNypM0buctuPRGUkaPLH2+4=
Message-ID: <d8fe4bc970be4d819fa6b7c06ed95049@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 dri-devel@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Michal Simek <michal.simek@amd.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm: xlnx: zynqmp_dpsub: fix the audio drvdata lookup
Date: Mon, 14 Dec 2026 18:18:24 +0900
In-Reply-To: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
References:  <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Mon, 14 Dec 2026 16:29:22 +0800, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn> wro=
te:
> snd_soc_register_card() overwrites the DP device's driver data with the
> snd_soc_card while it exposes the ALSA control and PCM devices, so the
> volume read/write callbacks and dp_dai_hw_params()/hw_free(), which
> fetch the zynqmp_dpsub pointer with dev_get_drvdata(), operate on the
> wrong object while the card is being registered.
>=20
> Store the dpsub backpointer in the card's private data and read it back
> from component->card and rtd->card in the callbacks instead.
>=20
> Fixes: 3ec5c1579305 ("drm: xlnx: zynqmp_dpsub: Add DP audio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>=20
> Compile-tested (default and W=3D1) with the patch on v7.3
> (c03c1a14507d), with the required ASoC and clock options enabled; no
> new warnings.  The patch applies to v7.4-rc6 (292ac9b693fa) and to the
> master snapshot b3b75d4f18c4.  Runtime testing was not possible: the
> shared test kernel cannot link the module, and reaching
> zynqmp_audio_init() needs a ZynqMP DP device with clocks, resets and
> DMA.  checkpatch --strict is clean.
>=20
>  drivers/gpu/drm/xlnx/zynqmp_dp_audio.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c b/drivers/gpu/drm/xlnx/=
zynqmp_dp_audio.c
> index 1a46a046103f..afc5c6801bf1 100644
> --- a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
> +++ b/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
> @@ -31,6 +31,7 @@
> =20
>  struct zynqmp_dpsub_audio {
>  	void __iomem *base;
> +	struct zynqmp_dpsub *dpsub;
> =20
>  	struct snd_soc_card card;
> =20
> @@ -102,9 +103,8 @@ static int dp_dai_hw_params(struct snd_pcm_substream *s=
ubstream,
>  			    struct snd_soc_dai *socdai)
>  {
>  	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> -	struct zynqmp_dpsub *dpsub =3D
> -		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D snd_soc_card_get_drvdata(rtd->card);
> +	struct zynqmp_dpsub *dpsub =3D audio->dpsub;
>  	int ret;
>  	u32 sample_rate;
>  	struct snd_aes_iec958 iec =3D { 0 };
> @@ -194,9 +194,8 @@ static int dp_dai_hw_free(struct snd_pcm_substream *sub=
stream,
>  			  struct snd_soc_dai *socdai)
>  {
>  	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
> -	struct zynqmp_dpsub *dpsub =3D
> -		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D snd_soc_card_get_drvdata(rtd->card);
> +	struct zynqmp_dpsub *dpsub =3D audio->dpsub;
> =20
>  	guard(mutex)(&audio->enable_lock);
> =20
> @@ -262,8 +261,8 @@ static const struct snd_kcontrol_new zynqmp_dp_snd_cont=
rols[] =3D {
>  static unsigned int zynqmp_dp_dai_read(struct snd_soc_component *component,
>  				       unsigned int reg)
>  {
> -	struct zynqmp_dpsub *dpsub =3D dev_get_drvdata(component->dev);
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D
> +		snd_soc_card_get_drvdata(component->card);
> =20
>  	return audio->volumes[reg];
>  }
> @@ -271,8 +270,8 @@ static unsigned int zynqmp_dp_dai_read(struct snd_soc_c=
omponent *component,
>  static int zynqmp_dp_dai_write(struct snd_soc_component *component,
>  			       unsigned int reg, unsigned int val)
>  {
> -	struct zynqmp_dpsub *dpsub =3D dev_get_drvdata(component->dev);
> -	struct zynqmp_dpsub_audio *audio =3D dpsub->audio;
> +	struct zynqmp_dpsub_audio *audio =3D
> +		snd_soc_card_get_drvdata(component->card);
> =20
>  	guard(mutex)(&audio->enable_lock);
> =20
> @@ -313,6 +312,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
>  		return -ENOMEM;
> =20
>  	dpsub->audio =3D audio;
> +	audio->dpsub =3D dpsub;
> =20
>  	mutex_init(&audio->enable_lock);
> =20
> @@ -414,6 +414,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
>  	 * HACK: devm_snd_soc_register_card() overwrites current drvdata
>  	 * so we need to hack it back.
>  	 */
> +	snd_soc_card_set_drvdata(card, audio);
>  	dev_data =3D dev_get_drvdata(dev);
>  	ret =3D devm_snd_soc_register_card(dev, card);
>  	dev_set_drvdata(dev, dev_data);
