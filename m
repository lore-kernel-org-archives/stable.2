Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331450;
	b=lvGVQ0F97h3ZajsZK6cxqQhifqqKawF1Y8F+3wCyCsh/gVPglXqHORZxJtcgYUpvjtAc
	 EX5muuPD+YBQWt39rx6IoVvZKRpBN1jhlohFiPtaF758RNL70IYLSXQvyqPH5qrR8AqBN
	 C0xqm4cUjbnT0PZS04y+Sosnux0cADqd9ZpofmDn6cM6jV7d1ATcmulAmcpCQOgUmm2gQ
	 oAUVnEEnc8IHx5RZJHtbMEsrNvMf1QfwMH2+wy/GnQSzz/L2HEXZmaTEtWVL+cCzMSCQx
	 dcdJ8+1A6IuUt5wmgAuQ2YWr8LW5PW3FqUnSIOYXTgi/sOzj48FR/EFOQgK5G2JnP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331450;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5vO3blM05STpatjVpgMdDjTKgxE2szTfCptqkn/f4Ks=;
	b=O7L7n6lFfI1UaS/wdwSppShUTFNwx+o3+KxrA0lTCqAVNhNeJwQHqaZ4O+zPVr/eZA54
	 uBkG5GceyBRL2GncuhPFQ4sRF6KAM/uBO04J5eU2cqLnCKH/kt2dIzQ0yqsKI2xaPGB62
	 IRUr2ojgQcEKoY/yOAk6oTBzRCMl0+69w532ev18VUEVRFas8c7kfbOenvj83M0s2lcSU
	 /p1kE1d12WxuFLl5q1geZE85sFTwaprzKnHDBE/kjtcF/mhR3Urx0nk5INcDMi2cQ0zdi
	 EXyIOUUMbPLpG2hCkvG6PYLtyucfZRPgiW3DWKPngC4ORwb25oHXmJfSFzd92L6pv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wykk3dyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B25606A31A;
	Sun, 27 Dec 2026 00:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wykk3dyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E371F000DA;
	Sun, 27 Dec 2026 00:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798331449;
	bh=5vO3blM05STpatjVpgMdDjTKgxE2szTfCptqkn/f4Ks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wykk3dyINOjdv9/dfQEM9gcKKsKO49Wn7prFz6WvgSO/3NUB0baTRKAgVtETqSAWp
	 D5HYCxtClRWBBBZ1gc4922tiPnredB5jhokuFnRrTo3WLPT7YXyXwM2rww/aM9kCKB
	 65v2SEAC14OaIdwvrQL7PzGK+v4kUvX8MfZrzbXh2i3VaVhUvRfcDmE4VlYusMOObB
	 6t5RocMmyo+pnXdVKNGc7ohS9QhzgZTOfwQlIx9Q60R0GkKCykalxIJRBScOCV+bDz
	 NRHxJP+cCCVzOWRXkysuf2kvqVMdqKZYC9ejSUaV75NLr3ayJWM3zTfKjE0J/BAK+/
	 XX3/OUJ1QF+Ug==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 263683F5301E; Sun, 27 Dec 2026 00:30:47 +0000 (GMT)
Date: Sun, 27 Dec 2026 00:30:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
	Alexey Charkov <alchark@flipper.net>, linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
Message-ID: <cc3c128c-8e16-4eda-ad4c-2c45f2c70bce@sirena.org.uk>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <ay8B7eWYmNs_wHuF@saturn>
 <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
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
	protocol="application/pgp-signature"; boundary="jnEGB2yvlixi7liZ"
Content-Disposition: inline
In-Reply-To: <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
X-Cookie: Phasers locked on target, Captain.


--jnEGB2yvlixi7liZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 26, 2026 at 12:33:46PM +0800, Ruiqi Liu wrote:

> Mark, would you prefer a v2 dropping Cc: stable@vger.kernel.org (with
> Sebastian's Reviewed-by added), or would you rather drop the Cc: stable
> tag when applying?

Please send v2.

--jnEGB2yvlixi7liZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazBcNgAKCRAv73Ows9A4
iTDsAQDfNiwECqYredWAXAIRUw2P8JVtwVi2Rj2Fw/cvTzfeUgD+NSdmWuNaYC7o
DCDx2X82sjrgQJ5FkmFGvXjCl4GtQAc=
=/rBK
-----END PGP SIGNATURE-----

--jnEGB2yvlixi7liZ--
