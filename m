Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253828;
	b=bAhMTGd3aPfVwxQHGZoK6RuMKJRGZQ+Flq10BlT/tsLVyxZJDlsGAyodN1pD20u3c6Wt
	 FZYBFPzvhArU31ZBhtN+3B65hgStv4ak8iBv9V/nPU0h5v/YFempI00spYit80QuiBHgb
	 NBjSj6KwInhEdLahiPR1Ze/YPmjoj7UM4tmyNcfocz/ZaXsqCF8Nx+U0tBvAYa0lzk5dm
	 Be3BzKdDV64D+JGwRTvX4zzFBjzB8QjQo/NGE2AnjZ0nbGT68FUn4ckQbiMzfym7jwOX5
	 PcR4NgowUXXvijsjc5d8EfaFE0nCn7xL3Ux4HBIwfLNefCP9E36O6ZHJyL126T/pWxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Eyo04ciubWkTER7Jqry/eNs2Bi3uN5criUDvlSKnepA=;
	b=Uus2oLETVT5775V0wvneQWlu0wUNxjcbktY6g1dHwfKg0tsBPgCTTysqtfpGG4ls30JG
	 aYsK7DI9P6Apbz4thrrP24VuFpGSi4q4K+hn0fu4czFiMTyzU1qaDCmWLnIupg1x3rG95
	 gMdmX4kjxLpTo3oiHnIv/On3UlUG0zQ1UPT/ZpfAHDpGxfNew4pZPHczvuZGsOEJAFPWm
	 GYHW7pm6CEjeRExdSACCSBUPDvpXgUdAyVVzZeK9FmQZAx+3Pe3lJVIEwyzezzlF/2GWq
	 atr/W3Kb8I/IaDNFOAaatXdIa96dTe3Xz6a4u7f/PSzTkw8bs7MrT3mPrBOWR0cVnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwEVQtLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EFF606A31D;
	Mon, 14 Dec 2026 13:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwEVQtLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B90B1F00936;
	Mon, 14 Dec 2026 13:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253828;
	bh=Eyo04ciubWkTER7Jqry/eNs2Bi3uN5criUDvlSKnepA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dwEVQtLHYX/RmcQNgtjAyOk8I+InUQfdg7JqZIKK7HbHgx6KgMmCm8igcmcbT8NCY
	 +WZ7MlMWEHv0xmfCx3pNVRr5CcHxIQ1VbvzsYI+mvQ77EuLP4yFUCDc0ApbHipId5L
	 Rl7/aFhsFqtVtg/8YszASp78h8hm547lAaSg4Njdf0QoiTITlElg1MxY2nCjwD98mO
	 iLi0QIq17Nj3+NDQKp4Rw2+CjPLf35ZQQ1dvj0u01/nSOjtFsv/d11UvstEvUsqCAt
	 3DrhH7fQhVZ5wHYHjMYVqcQ/vj37Ne8VZuf07I413rxWKyAsXUQlXWr+eD1rhflC37
	 06UbUlG56ROIw==
Date: Mon, 14 Dec 2026 13:10:23 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-ID: <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>
References: <20261213175227.3606620-1-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="c8rrHGxbcomfui3m"
Content-Disposition: inline
In-Reply-To: <20261213175227.3606620-1-lee@kernel.org>
X-Cookie: You buttered your bread, now lie in it.


--c8rrHGxbcomfui3m
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 05:52:16PM +0000, Lee Jones wrote:
> aat2870_get_regulator() returns a pointer into the static global
> aat2870_regulators array and mutates its fields in place, after which
> aat2870_regulator_probe() stores the parent MFD pointer into that shared
> entry.  Probing a second AAT2870 device overwrites the first device's
> state and leads to misrouted operations or use-after-free on removal.

None of these are v3, they're a set of new serieses that were split out
of another series.

--c8rrHGxbcomfui3m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf6r8ACgkQJNaLcl1U
h9AjIgf8C4ztA8mpR4sYhohvNXGwj0mimigZPHwupwL6Bk+rZwYSt1EitPDq1GPL
rIzF2Sp6aPUIE3k8pBWM50QRkCUZxHtJ3TMcCYIjYaCvtpwG2/Ys3Y5YNFQn+jCc
d1qddnlbPgRM1bsURMgthyy1+bNHddN+j62E6yEUecyY3e1Uiefg+o2+qUaCDnE1
ZOCJ2aD1/O8dEOnob81svJuT1Sw50NQeH0QJGxkZ59cfjpLd6sXesnvI6XqSfWW3
wjb1I2mlDKaMwyFaYMA7omHPStYodDucZ1eBznr6AYj82s3eBIlOT2Pqc2Ca05zn
Jy9E/ayozCOdECgnoaJ3gmniiUGTGw==
=uQgk
-----END PGP SIGNATURE-----

--c8rrHGxbcomfui3m--
