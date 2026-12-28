Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469671;
	b=wqXqgb7P/g9jIt+ARQHbDtj6ODKhFFkfx7qtDeWNUk+ghvbBpSC4PE719VmEvvxPPoJz
	 zHtcg0S69kmaV8q8fFlc1Oe0XuQC4glcRdSxN3hYFR18Z/D9xzjk5IeWsxaOc1fqo7Pko
	 gXPRueeheBwjFCMMn2EGJq2o+pf8cLqQ9NyTuHzALrFjZ/N7bEqxO9d30bpg5COg/YyaJ
	 9C+ifmQun8+rTN4PcixUNdxwijemQu8Gmn4NR33fv20WKZEdSbqSFB7P2NGRAbJvtQomp
	 Wb6CiGRRpPv4bwIxEbJ3KR6Dyg2gkMYt3O4Lc3D0RdwH+5ZWM9nsEp2S30MhTIEAsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469671;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=x3TijnQ4vdjEitICAtHkWBOUsayUM6uWKddUxvV5944=;
	b=Wd4ALk5Zf/xPe9N0DvSFs/JTmwYe/xAxSTX/UI2sCf50biIEDmTI8lZzyppNQSEt51go
	 lU7QGNEJ59lEy/P+qzb5M/Ko1+6JdQYY2OIY57jGEG3S/RezaL5tcqDT5jAmFfRMsIC64
	 fuUNBG9sTTqx+zS7OafhSaNacvkbDlrTvcLQVXImzNvUbWgZUpxpbhQFl2+MC92glxd5z
	 MNpiLt/iUa0Iws3xpsLp5dLwp3hpQQwjZWRwEgaaSfrhtA08XJP/JPKRozb1jlWVelT2o
	 5eqTYrsRImboyfFszuC3WkA/gz8NR4FuBHPRYaoXx352j9l8Ivof8emKXrhS9Il3USg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSYCZ9hW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C4B606A31F;
	Mon, 28 Dec 2026 14:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSYCZ9hW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE121F000D9;
	Mon, 28 Dec 2026 14:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469671;
	bh=x3TijnQ4vdjEitICAtHkWBOUsayUM6uWKddUxvV5944=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gSYCZ9hWNhLplGeyO6Q2yUC/oBj9U8ND1Hap8thj7IB2XSQ7tNd4ZH+USioA8Yt/t
	 iqt9sm39Vfnr96vJ9qm3R/JyTWcyWKGaaSMb3X3wIzCSRHjKgSeO/gnJs7fXKOp3mC
	 TUh+/9VVb0KXdKt3M6rFBsstfOz9xrnsMP0Cg/u5fnexzgcAoIbMYbzpBUATYhG3Hf
	 iDKkp9ZiHEmx/nA/0eoKC89H2QtQ2e0lKDmJftVYp7JGZokCXjQqvdIfRZewfBHlJH
	 PM26CstQbWJe3OWqXTBBbUePJCinKdD3aTqlP0Ir/K8E3cnk0tn3cduQDVYC9EU3Sv
	 PwAL5nrCyVPGQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 3FED14294092; Mon, 28 Dec 2026 14:54:28 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:54:28 +0000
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
Message-ID: <c77c2814-bff7-448e-b07c-c4d2cbbb5516@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="T7motQwovnfufnVv"
Content-Disposition: inline
In-Reply-To: <03-audio-cover-20261228@163.com>
X-Cookie: Phasers locked on target, Captain.


--T7motQwovnfufnVv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:29:38PM +0800, River Zhou wrote:
> This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
> (TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
> work rebased onto Linux 7.3.11; each patch is intended to be reviewed
> independently by the subsystem maintainers.

Also patches 10 and later appear to be missing.

--T7motQwovnfufnVv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ4JAAKCRAv73Ows9A4
ifFXAQC7WC0CbfutBVZ+OXEx0UZtc8HF87Sv5z3cVPa9ne2EsQEA8eQMA8OHVlY4
WxdFuR/ns7WshSfs1BBfpjI7cfT9aAU=
=bigu
-----END PGP SIGNATURE-----

--T7motQwovnfufnVv--
