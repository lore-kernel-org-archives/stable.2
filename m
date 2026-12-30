Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631989;
	b=NUKzLBE9iuC8XiliQk3SF+n9lBoOUSF+TO+iu8gTXuNqUG72Zlh6moXhoSbP5k8dCYbw
	 Rynzpyv9nB2ezJRgY9VIvtASOT93FK5O+qlVYEBo+kviM+9emt2VOr+utJk4m5UV07HFG
	 vP6RdvtwCEv/dLFvR/OZmn6GvaiIv3KFFZSAHPPSPvadUCxPQO0uHZtVcOTlr6cBONWUr
	 PNvUD7DgK1S0UWy9cV2x53IYk2mlzxFFyHYOEjrjRGpBiX0u90XyhyQg+i8epsmY7cpeo
	 obwtyHoaWw+8JJUJNb3kv3dgi48NRPFHEAeF6j85Csj/sAoV384cK/YWX5jzFT04r+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631989;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=A0Gg1BQ9zcm9/oDwK5nw+56OyzzlBR06W2A4E2uc29w=;
	b=vA1FJJVe8iIG86q2su/qcHPrE936s93+vyHl+lGSgFJ698Mv0rJ3dU2fGxh7exPRKtkx
	 XhosnL29Qx9VAOmwgWgQ03ObbMtzRIdX9aMKGI3rGqUwHx+fy+W4ieqLRcITd8YJj/CZF
	 rjL9jkxtiQ1b7tYFsFHuDUzHVCwXub8dqiN+agFafoWhkJ1goilSDIBgysmhmXnTTG2yk
	 Tfl5hzOqiAp89nuAkJZNlDNhrXfGqx4K/He39qr79KhkIgh2VBmQQCElzdbnFZBOlzZSq
	 IDC3U8RsVF3hYMzZRs6VO3N7S7eRj4p+RirPlyUrhIw96fANo2XjVMqQ3D2qU0NSMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwFw2EZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92E9606A31F;
	Wed, 30 Dec 2026 11:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwFw2EZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211A31F000DA;
	Wed, 30 Dec 2026 11:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631989;
	bh=A0Gg1BQ9zcm9/oDwK5nw+56OyzzlBR06W2A4E2uc29w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FwFw2EZ6XAMBhiubwUHKrtYINmtYbT67/q8yBieUzjAS2SW35L2vmAjvnmCCcRtxq
	 2pDrvLc29qSFySjAhRl/qnfVCRly0XD+d2nDawzh+YLqBCvycfX+5ry3uIqxqzKo9V
	 p4Z3/Fce/ZgbTuRxPDkuXEKhZ8hxgG4ZRnD5OUwxeSevh4ZEusyfrm/PazU0MkcOXw
	 CfFTwYy0rqcAOG2w2QbsrVrln4DgunGIrkbmcELHPOEbXC4Sw+Z02NzTk6i9dG2qyM
	 50l0ELlpMDhx0M1JQzfb1sWQS32FRIiYFuMq8euImUC1QQuxvRva2aawxsk8Ta8yt0
	 cmaTmO/Kx58Eg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id CEAC84383F0E; Wed, 30 Dec 2026 11:59:46 +0000 (GMT)
Date: Wed, 30 Dec 2026 11:59:46 +0000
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
Subject: Re: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Message-ID: <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
References: <179861959953.8848.1038507440272515679@163.com>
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
	protocol="application/pgp-signature"; boundary="CH8skK85LSegnGmv"
Content-Disposition: inline
In-Reply-To: <179861959953.8848.1038507440272515679@163.com>
X-Cookie: Phasers locked on target, Captain.


--CH8skK85LSegnGmv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 04:33:19PM +0800, River Zhou wrote:
> This is v4 of the qcom-only audio series. The v3 2/2 patch that capped
> SM8250 playback to 48 kHz in sm8250_snd_startup() is withdrawn: review
> found that it affects every sm8250 machine driver board and backend link,
> uses the DPCM backend startup layer incorrectly, adds an unintended
> 44.1 kHz floor, and races with hw_constraints. That Y700-specific limit
> needs a board-specific or CS35L45-level design.

Please don't send cover letters for single patches, if there is anything
that needs saying put it in the changelog of the patch or after the ---
if it's administrative stuff.  This reduces mail volume and ensures that=20
any important information is recorded in the changelog rather than being
lost.=20

--CH8skK85LSegnGmv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazTyMgAKCRAv73Ows9A4
iQ3CAP49qBU2D1I6+M01ORPEqIEYyEvjnBN6duWVpOZfj8v1kgD/aQh0f3kXT7Ds
QZyuTXIypUcIyss2uHL++mw1rXIkJgU=
=b4bk
-----END PGP SIGNATURE-----

--CH8skK85LSegnGmv--
