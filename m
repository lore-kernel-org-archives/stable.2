Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264883;
	b=FQ4HVBQic2jDzt6qrQqs2OM8lVjx3iUA51sCqNef9HbBYaaNpQmhg/TgClkrFqJGEbmQ
	 AqzT8eUA98XiVTiIsqmhNTO5jE//tFniIociK6TKUQ+llWIKO0bJITYuHerd+uS0yY/Oz
	 zQJeLtXXe0hi+q1LMCSwK8cPYJB+Zdsyg2TYpfbEeU1JsdTBTFRCIG2JRHdSXOC777SFS
	 jIcVSgSlpVP35noLcfdlGVfis1O0VwP5W3OMR9Xzz+O23ieCdNlFT7HTtRuL2I1286lio
	 +wVVJhuFsHF++Km1W9dpWCE4Sv1PThbjeoGGw+KRPnn7bPmCxuy3cI44dRL+oedBuqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264883;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=5B8tVnmo040x1Iu2UEIDVMxRJA89PgdZABqvip6P1Qk=;
	b=ZWWlvtL9OHQ3cZvHD1XwyQg3bO3keaZPenftzmyg/dHDfN+SZdwvJiHhzNwVdrcusQkH
	 34julYy79xxr9Jom1WRj5VV9DYxTjZpIk8ZAlwFLFTcXDUXy9YaF4cCqVBK7z69xfvDDd
	 SQJMbGcNdI2OCniqt+6EkiFunUN3ARvFGsMBQDCbsDdKVIqyasN7coTkLf6r7uORQbbuk
	 HrzVpUF8qnC6TVTjxjpk1LouIcZ5fSklEnRmYeBmkmTkJlwt2yX3+VGn/RxefXgNdkiM6
	 5I42IXDq87RmmTyKZZaqbIN4imBnQx8oliLq1aGuPqIKBA6uOFkHp6+TEqy/i7LHHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j34X9CK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB6606A327;
	Mon, 14 Dec 2026 16:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j34X9CK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A3D1F00936;
	Mon, 14 Dec 2026 16:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264883;
	bh=5B8tVnmo040x1Iu2UEIDVMxRJA89PgdZABqvip6P1Qk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j34X9CK9UHl/cvsYEjTvd8n/B/XT+gZbYR5MlnA2yo+1pn4l63LNqMdiu9BoBAeg3
	 CHedMEokXNQ5EWfS7WrnPHcfK9EiQz9IfThgNcxQykRnj/xL1FX1IyF8CY2e2vFVVP
	 iU/QqEoxOgVcz+fACjiJNmhs9Pr6RJZZE7bIm9uLNBK3D/7cq3WSYw2/s1KGKt+at+
	 MkxiMCIpDl3fh1kxuOMJ+cb/Orzhqeu1tWHf4xXzCAYAojVRG8LTnZaVPvZQZ5KYyD
	 84MaOrh1MQLnYtCjQwiuMJQ0wNK6eLx/M6RQTM+XBruVkSQs7ArWsuuIc+9f4z3wvp
	 J7q1TfGFiN7yw==
Date: Mon, 14 Dec 2026 16:14:38 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-ID: <44b5a299-2cd5-4e12-b703-00c7eff4f7fd@sirena.org.uk>
References: <20261213175227.3606620-1-lee@kernel.org>
 <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>
 <20261214152151.GK4353@kernel.org>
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
	protocol="application/pgp-signature"; boundary="7s1dLJNNg740X8r/"
Content-Disposition: inline
In-Reply-To: <20261214152151.GK4353@kernel.org>
X-Cookie: You buttered your bread, now lie in it.


--7s1dLJNNg740X8r/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 03:21:51PM +0000, Lee Jones wrote:
> On Mon, 14 Dec 2026, Mark Brown wrote:

> > None of these are v3, they're a set of new serieses that were split out
> > of another series.

> So you actually want me to resend all of these again for this minor
> infraction?  Despite requesting that they all get split out to avoid
> people receiving too much mail?  =;-)

> The version number doesn't even show-up once applied.

> I will of course re-submit if you insist; [PATCH] or [RESEND]?

What you've done here is confuse b4 even further, it has figured out
that everything except the multi-patch serieses with cover letters are
competing new versions of the "everything from Lee" series you're
splitting up and each individually superceed the whole thing meaning
it'll take even more time to manually babysit.

--7s1dLJNNg740X8r/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgFe4ACgkQJNaLcl1U
h9C5YAf+MlZQ7g+DBjweRqKk6KzOOU/1DkdxnhOTKK3o7HsxMzoU0RBhMtzzFFFI
FziUUNIOhRviaWOSD5AZipifK+3HPMyCv4L7F6kByWH2L3ESEteU8eXz4E6AXmFo
z3Wti9DrwWMF2nYNsZC832SrtavE3qxIh4sntCKml1at2A7r19K0pgpoOpUR2+el
wSSVr9R5mEr21LbIP8IrccEGEiOnJEnVBpxMOQgiwmuXoBemzBk4vJ0F1vGJbeyf
mgzyBw82B9a9THFvmGfx3Jm2qXy2d3Hp8KV72/UpT79XEsENNAJdYwiRDUTFumca
w2ARs1T9MGfh5PjMugCa7vpkmldWHQ==
=gCqR
-----END PGP SIGNATURE-----

--7s1dLJNNg740X8r/--
