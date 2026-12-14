Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271083;
	b=TsPirxD8kp4dhot11Xbx6Wt+IX5TvuQs+o0ACM/nA00Gcc7d8SndmLOh7P/ImMkEc0wh
	 e2UUU9in2T8Df+FDWaGVwVpvWkWoay+KcXbYat0N7gChBA7I4lxIBKnKG938JNW5G/6my
	 XzLwY6rB/RX8HploYX20HTPM7tWtw4nVlU93DonxWr0DeWGgBZXnuRHbrh2y4reXR9F/K
	 rCnI4qSz5R8bziFtlmQMZC/qvD4YxEd0rUpfv2YMKnIwBHpK+0/8J/UimJ7zGUQZui+6h
	 jQTcGx1unoiNILbcf+ypCkAGYiZMlsQYksZf/DXUS34E57pgYV9rMyD/UnW4D/6FPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=7LbPXbN25w/6NQXmEns2Dn53DzWHTG49siwLaDQ9XdY=;
	b=e4gN5hNLrn1+UE2ADkB2oGyaq9z41aqd2byDoEXxdiHe9q3R1PN/hLB3qiG9REu5YV6w
	 Bj2X/e3TUVm4P/eOX58hve1fCCRbfl2mqtetRPxkbl2wg2hfm3RXkhqn5cU/QaTBSc8r0
	 rrECA30evwKS7TJ/9tP78jL5LeFVTgzR03q9HSU1OdNwQmRVbLL407LPt07OkNOB06KLI
	 ahlW6UZgoeaV5tuFVsW7NoRKRcq/JzG/yojboF+2fYtwf03jl6nFQtJoCLIEZTsOuUijp
	 rSpb0GhCGiz4QumOHjALh0yWKFKMisatixQeg/SBg4UhIdEoWVg4W5pp6IXnb/hkZow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blMnDTPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E899606A31D;
	Mon, 14 Dec 2026 17:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blMnDTPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ECB91F01564;
	Mon, 14 Dec 2026 17:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271082;
	bh=7LbPXbN25w/6NQXmEns2Dn53DzWHTG49siwLaDQ9XdY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=blMnDTPpM33EMXJA+O0MxpTeeHOajSiJA2ACXnm0ANwF9O1gPd/mig+YdXNHQDvdd
	 rcW2rZ5Kkjfz+xTJ/vL3KWt+3BUFbFN2/AJkQmFYuLdxSlyUwiGe71oGDMEjGbCj7y
	 Lfe2GPdcpLyrdBNeTCdttMlSn+mRdEgRb6qjfce1WYSDyH70NGILjwUHGeYYByFMl/
	 qwy1ahVVJF81Vx5WwDGgY97ORUg5A/xTxzLTs2KgFH6ClXGmtE7s3q2KJrJrjm+LgU
	 b/WvCppAjJILMewC6Gqe0aHhc3Ls8D8t9HY8AN4dS7Kxu/CQbbEy6hIDD0inawBGkC
	 rTJ9tZBWEgBng==
Date: Mon, 14 Dec 2026 17:57:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-ID: <ace4c009-fbe0-48b3-a846-c3f1af42c70b@sirena.org.uk>
References: <20261213175227.3606620-1-lee@kernel.org>
 <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>
 <20261214152151.GK4353@kernel.org>
 <44b5a299-2cd5-4e12-b703-00c7eff4f7fd@sirena.org.uk>
 <20261214172404.GM4353@kernel.org>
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
	protocol="application/pgp-signature"; boundary="7tVYXnL08xHTCBn/"
Content-Disposition: inline
In-Reply-To: <20261214172404.GM4353@kernel.org>
X-Cookie: You buttered your bread, now lie in it.


--7tVYXnL08xHTCBn/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 05:24:04PM +0000, Lee Jones wrote:
> On Mon, 14 Dec 2026, Mark Brown wrote:

> > What you've done here is confuse b4 even further, it has figured out
> > that everything except the multi-patch serieses with cover letters are
> > competing new versions of the "everything from Lee" series you're
> > splitting up and each individually superceed the whole thing meaning
> > it'll take even more time to manually babysit.

> It shouldn't have been split-up in the first place.  Each patch had
> several things in common and could have easily been treated as a
> coherent set.

No, they were connected by you having looked at Sashiko - there were a
bunch of different styles of issue in different drivers.  The first
three patches I glance at are NULL checks on return values, bounds
checking on data from DT parse and copying a static table on each device
instantiation all of which are in different files.  Your cover letter
for the series pretty much said this.

> I don't know enough of the internal workings of b4 to take this into
> consideration, but wouldn't it have confused b4 anyway?  They all have
> identical subject lines as when they were curated as part of a set.

> All that aside, how would you like me to take this forward?

We're in the last week before the merge window and this is behind a huge
pile of other trivial AI stuff which I'm probably not going to get
through anyway so I imagine some of them are going to get dropped on the
floor for this release anyway, resend anything that I don't get round to
after the merge window.

--7tVYXnL08xHTCBn/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgLiUACgkQJNaLcl1U
h9C4uQf+KfptV26yVPXrqo8liwfYbr3xJYRxZ2xQsEx6ZjALI1ae/JP2wBOi1xJm
Xyzn9eu29sYHzAe7OjLieIbRXPlh6GIbpoqCaZ9X98ISR6LFuNf/tR3ji39YB8J7
5+H1S8cUU5f6odx9CQMP7738AJ6PLdyIeva8lxgC/p9mPAgL73sHxpCgsGfqBFQc
FCcOuW8hbJfxV9cUDNClyXNlfafuzYs3KVRDtGwIlN5oAfqme16trobOTuJTTJ1a
9EgpgLehKOcvi/b8EILQ+KpriJ2eA7ffjdUZWKqHbmX9xItkZ96b0E1I1TPfu6MP
lB3etDVU+H4eZZeZE0Na2IR+6dU6jQ==
=oQTB
-----END PGP SIGNATURE-----

--7tVYXnL08xHTCBn/--
