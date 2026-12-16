Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419488;
	b=bwPA7bWQ79pPGwourMUEeOie5xAbfrH1nfQA6bBIcDYLBtzaFRT2l9oYYfIuBfbi08bF
	 MMYFjqkXFVkl4aWBQIaZm9MgcLVznBS9ssb4MEXwlFQr/4Bi6jfzEUWFkeeOaNVA8j6kv
	 uZ5oBWA7ItZQsOTWLC9BElbA0Xc2KLMV2aRbER3nZjRiXD4L5h1jXyb6G7KbXpIjy+ofs
	 mQbVZ5P0wGDvp+ZFttRz37AokejCaqjlZ3LN05wlwh0P7MKo3bLc7I3P0tgwmrnJfkBYz
	 l+bYglK/1ophVv9y5H5MJxvzKqVVSnK5wdHj7e/AldShQWp1mmT/OIffPPjE38JYepQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419488;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mmpuLkZT1ORS0BfkUBPEWQLO5Ko9jmW8J7mfz0N/zDc=;
	b=e+XrclNqBHsJbSvZ0qbhSgekG6vG26YZjlG+kjTDMlku9EO6WBlv9KM7VBL1iyfBWmaN
	 6SZCcR99UzGM8edp6LNwVPreX4kYx5yRgI9X6RsfIxUFdY6sppS+kab4hnyuEz5r/BhGM
	 YTo4FWEls/07sq50C5Z5/lF1pwOm0Y4N8Y/GfqzhasTsDHvc6lSfD6ieiwVNGEUk1z+Dx
	 9+O+7ArnQvX2sBz8a5YXdh/nYtdkLqmSq6K1YXwUEfN+9Qthgegpom6rRJXXppVwvoGCt
	 ekv5RuNu6VTpqcV0tvSzMOYuj7/59S7Vcb7pJcuDn4Dsp1NxP4tTUuw5OZHQqLg7Owg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLfM1OVN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41D5606A322;
	Wed, 16 Dec 2026 11:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLfM1OVN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8671F00936;
	Wed, 16 Dec 2026 11:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419488;
	bh=mmpuLkZT1ORS0BfkUBPEWQLO5Ko9jmW8J7mfz0N/zDc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KLfM1OVNAYugIXGZ7uM3icvfM0eG5fq+Za4bJB52qX/dfn6BghnR+QfyTwQIxGGNV
	 2BbqrCcUmqgAu/jTa2+reqgWnJ65fgdr5BPvbdi8HEnnXAIo66/EWDxkblpu1ciROE
	 rOpPEoX2Lq0nGz8yTQe8lEXwCMvvWy+Yz0HWoo0tt3CmIZuWhWj8+N2wxozfSnM7Cm
	 8aAcHhoueFBByVGqgnbPVukgiznsAGuUyk0Rg+fKMTmrUy/KBy60+VPSt4luXeC7PC
	 zjEw86O53/8dviImRLm3lfewRQ08w/OE1oip8n2jK9coB4wt+ojALNuhkke2m741GG
	 elKZftgp0RmXw==
Date: Wed, 16 Dec 2026 12:11:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Ghennadi Procopciuc <Ghennadi.Procopciuc@nxp.com>, 
	Daniel Lezcano <daniel.lezcano@linaro.org>, Xiubo Li <Li.Xiubo@freescale.com>, 
	Thierry Reding <thierry.reding@gmail.com>, "shenwei.wang@nxp.com" <shenwei.wang@nxp.com>, 
	linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 2/5] pwm: fsl-ftm: Enable ipg_clk around
 regcache_sync() during resume
Message-ID: <ayJvgr6hgLYQgng3@monoceros>
References: <20261210201114.3564859-1-lee@kernel.org>
 <20261210201114.3564859-3-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="hzsb4jxqefkg24e5"
Content-Disposition: inline
In-Reply-To: <20261210201114.3564859-3-lee@kernel.org>


--hzsb4jxqefkg24e5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RESEND v2 2/5] pwm: fsl-ftm: Enable ipg_clk around
 regcache_sync() during resume
MIME-Version: 1.0

Hello,

[extended the audience to include Ghennadi Procopciuc and Daniel Lezcano
who touched that driver last]

On Thu, Dec 10, 2026 at 08:10:44PM +0000, Lee Jones wrote:
> On SoCs with a dedicated IP interface clock (ipg_clk), register accesses
> require ipg_clk to be enabled in addition to the ftm_sys clock managed
> by regmap_mmio.  In fsl_pwm_resume(), ipg_clk is only enabled inside the
> channel loop for channels with PWMF_REQUESTED set, so if no channels are
> currently requested, regcache_sync() writes to the hardware registers
> while ipg_clk is disabled.
>=20
> Enable ipg_clk around regcache_sync() in fsl_pwm_resume(), matching
> fsl_pwm_init().
>=20
> Fixes: 82a9c55a2bb0 ("pwm: fsl-ftm: Added a dedicated IP interface clock")
> Closes: https://sashiko.dev/#/bug/linux-858851cf-55a9-4776-883c-69c05f396=
1f2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/pwm/pwm-fsl-ftm.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/drivers/pwm/pwm-fsl-ftm.c b/drivers/pwm/pwm-fsl-ftm.c
> index 35406b2e1925..a73cea34dd82 100644
> --- a/drivers/pwm/pwm-fsl-ftm.c
> +++ b/drivers/pwm/pwm-fsl-ftm.c
> @@ -501,6 +501,7 @@ static int fsl_pwm_resume(struct device *dev)
>  {
>  	struct pwm_chip *chip =3D dev_get_drvdata(dev);
>  	struct fsl_pwm_chip *fpc =3D to_fsl_chip(chip);
> +	int ret;
>  	int i;
> =20
>  	for (i =3D 0; i < chip->npwm; i++) {
> @@ -518,10 +519,21 @@ static int fsl_pwm_resume(struct device *dev)
>  		clk_prepare_enable(fpc->clk[FSL_PWM_CLK_CNTEN]);
>  	}
> =20
> +	/*
> +	 * regmap_mmio only manages ftm_sys, whereas register accesses on SoCs
> +	 * with a dedicated IP interface clock also require ipg_clk.  Enable
> +	 * ipg_clk around regcache_sync() in case no channels are requested.
> +	 */
> +	ret =3D clk_prepare_enable(fpc->ipg_clk);
> +	if (ret)
> +		return ret;
> +
>  	/* restore all registers from cache */
>  	regcache_cache_only(fpc->regmap, false);
>  	regcache_sync(fpc->regmap);
> =20
> +	clk_disable_unprepare(fpc->ipg_clk);
> +
>  	return 0;
>  }
>  #endif

Given that the patch was developped on an AI claim and I assume
"register accesses require ipg_clk to be enabled" wasn't checked against
the reference manual or verified on a running machine if ipg_clk off can
happen at all, I'd like to get some feedback from someone with the
hardware to judge the urgency of this patch. Given that the fixed commit
is from 2018 I consider dropping the stable tag.

To still get the fix in, I'll apply without the stable tag, will readd
it if feedback suggests it's relevant.

Thanks and best regards
Uwe

--hzsb4jxqefkg24e5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsicdsACgkQj4D7WH0S
/k4vSgf/U0wDqOWqNu12nxJvKACOSZ5tTlrdsPWnTEAwGsF8BLQwvvxjpvmvUhDS
Ezw03/2f8RcaHPUZWVhRZLjuu7MKT2o1tXqat8fpECH+EsAsZ6KoGXZxZXblcIaZ
90G76HkQfLzAes+ea6j7lYUIQkQFbnNYQVubikuAsEqB2aKUXy1MGfihDH527nfu
GcwWbbOTaXDH5UWspRMnj1Suh1KQajDUOhY5/CcEGwaWzHR+wNswS93TjGaMpfLj
T3o2weFaeki6ZytfC/bBkdeVBPx43FHTD7VTmUSMP1xUQXiasXG2Oxt8m+Le2oEg
cUk2m1LveJL+PY0hU9xuvnsD63avZg==
=mzMO
-----END PGP SIGNATURE-----

--hzsb4jxqefkg24e5--
