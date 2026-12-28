Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469435;
	b=JXiKoi4BLT7r+pAZzH2Iq+pBZC1W0zxWGoKHLaCzLS6M7YhEpRZOl4uZkET0+sYg2JlO
	 +/XuP9Qdj8ALSFRO27yuxFZVxE0FnXkTziFXuEyzO3qnzAU1eA/+oUB6mLJophExV8XN4
	 1VmS9pEGG9ubxwCPyDsFZmri4ZCIbhygHQvRLBdQIGDVWcYfcl21T8VoNbVRvbUTJSH3J
	 qDd4Im6QWzB05jqlrpfAf0LVWaKKN7uF5LEdRYGh+rWU86cmuF9rs4nqNKqTorLrmyDCE
	 JCpEIcNL6ba9RoDNmouQxKkl/6VEWdZeBxResGe2EUVE6e9j6hK5qHd3OWT6zVOu81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469435;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=8rm6yJ9cYeSZnCldowaDMRw7W2B7ovrpQI2DKEJfwto=;
	b=FTijwXy8Z84KHUXJEnAj3KY1GkPNvbNgJVmdECMx7d7RYEqpTRTwoFrdFKJjMIYlPERT
	 ij/DzN1x2yshxJr5M/lcCXSAzOyWBS47EFZN7H0XmLtmLkC6UZBgt3+ungHGtkv1rKDXg
	 8t7mC8mVH1VO/oJNJeHPvMhFmPmZ0ttfnOw+f8rxVsmmhsFLbNV3o+3BBjFfeIfVnXWdx
	 UE7qj0eNQkE38KqbTjuBNVxcr1BLvuzOYFqfRa3YGCeCUlGp6Iii2En+uu82V5LqlUvap
	 SwzQHWe4zXZlTQMPm4vu+zijgvgGoGCYT0NHNVPiXI1tl71ZixJ1W+3n/hdoW7U5iZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hF/jzug2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CE7606A31F;
	Mon, 28 Dec 2026 14:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hF/jzug2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE981F000D9;
	Mon, 28 Dec 2026 14:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469434;
	bh=8rm6yJ9cYeSZnCldowaDMRw7W2B7ovrpQI2DKEJfwto=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hF/jzug2iZbMF+UUZrC25N/9a63Xx6HNG8gXmxCIRMYlacoZTFIN2UvQJLqlxi9Pw
	 8n5jtoMojMX6wr+pUPmp02H2pL/tu4jWIEmzmmFx8IKAKyWWVISD3CIscgH7D9AjCT
	 sVKsTklaZ+Ng2GgAqWuuBGIbA4lyfWm+sC/wKUYMyl4slqUrmLTEhFQiSJ/0hYi3XF
	 tlsEZ8JVqrHvxa1a51p3etCYRoO0LUur4v5amrlozCwLTi830+7T3MymPhI4jLbipt
	 YCYXf+MTF5LSkTkKw44Jvi1k4a9EtPRtULz5Wri3aF912aWblumnpD2qfjWwrMCwG4
	 7fAgirHBMyo0Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 30204427A8E0; Mon, 28 Dec 2026 14:50:28 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:50:28 +0000
From: Mark Brown <broonie@kernel.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, i@seaslug.moe,
	j@metarealtyinc.ca, gregkh@linuxfoundation.org, arpith99@gmail.com,
	hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <61ec3b3d-5c74-4920-b5f9-986c9b6ab77f@sirena.org.uk>
References: <03-audio-cover-20261228@163.com>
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
	protocol="application/pgp-signature"; boundary="A6agx2hINB3C9F8x"
Content-Disposition: inline
In-Reply-To: <03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.


--A6agx2hINB3C9F8x
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:29:38PM +0800, River Zhou wrote:
> This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
> (TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
> work rebased onto Linux 7.3.11; each patch is intended to be reviewed
> independently by the subsystem maintainers.

This doesn't apply against current code, please check and resend.

--A6agx2hINB3C9F8x
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ3MwAKCRAv73Ows9A4
iWe0AQCFeEBQrVtN0TykIIxnpJQiSY9Ighsmd5tcqXABFHyeWgEAtHRV+6Z+XFch
0MxU+i3Ieo97F6gI5E0o0ZwJLsYNhgA=
=jV53
-----END PGP SIGNATURE-----

--A6agx2hINB3C9F8x--
