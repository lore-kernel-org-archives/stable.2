Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388108;
	b=zKmjtxViVtsySKtid4V5lwUbrP+L0VDWfFfpWRcU025nngzWJ79mxmAR0NOIglAnbO0a
	 AOvD78UQW429rkEX8Xp+d2BPcrawrq+qvAiwdtCnDuBCYNv56gL/zFwRsTqe0sYaPvZCJ
	 C8NAZ47WFpdyUa3KWaoIVZa8VB9Q3LeFTbLtVfTDAihqJV4HRNSXStmLjisTM5MpqqPV9
	 JSAlkjEkrHl3mydwvQYVhvpUDrBq1nqIE7P7yw4PuOyGFNu82yYTEHUoQp0apJURZYu5Q
	 9JZ5yhDmGdrqFo9z7+wGSJaQtwH5iG1wD9lm86C3g3UAavhsZfnNjHeEOcCpGFrB9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h8hvPj34rQwVSAH2TieJ1/EkqkqOKq1JqHnD9T7jLsI=;
	b=fKL2uDAv5d7iGp5O52xIdxI1bnYRbr5JsPFJRs1ZsD76ENgdYwiXaZtYlQsT6GkeOCv0
	 BVEBMF8nVjrchKcfJ/lXm2XWT2yEtQzF48q09pw2H2NOh/l5o+42dklE7xf3rshvvIxEi
	 RFSqkLiD3jT8teXjR8E09XM7T4iunC49bewa5yKg3q2urKHk5nJ944O6vXTqKRWLlEA1D
	 23dATeqKlLwhlPvE6TKJtDU5Q0HLf4s9zGsVgaDO95mHWygcua5A0VIY7QFZgFoiVwMr8
	 rnFiujHZOEt99JXNf4J1dLAOggyOD6rldi/MDV7RQ0eSgPlpxgUMVrdchTogrOUoNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdhTE+KS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C23606A322;
	Fri,  4 Dec 2026 12:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdhTE+KS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21BC41F000C2;
	Fri,  4 Dec 2026 12:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388107;
	bh=h8hvPj34rQwVSAH2TieJ1/EkqkqOKq1JqHnD9T7jLsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PdhTE+KSmXKwuuJ0iSk6CQOTA692vDMK6dNc+flCf7jPuNzumizGr91CZbWSNRQpd
	 A4WQQ+5yUw7vrA03aw1JNuDmQqeqr9KZYEpVnTsmfsO9YhGuabpPGCr7XSFkVHE9kE
	 /mlzAFjO8/HEUFOJ0MHCpX3UA0ZBGkIEQDedEEdsnXzoQy/GCQfhUcV3GUMzEZ1hC+
	 duQf7DSoX9QlHCIOIAGoDdxFkzvTl6zK+04nnGaJdQGJUgHq6cj7gbRK+/yfkztfBB
	 hQmRRDqF56nwmL+sCg3BC+Bhj7/9K0UbIDC1jy4pmTshdx9ZKOHS6yIPbyt5Vk9CeN
	 QVphtHwFViNpw==
Date: Fri, 4 Dec 2026 13:41:45 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Prashant Gaikwad <pgaikwad@nvidia.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rosen Penev <rosenp@gmail.com>, linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister on
 provider failure
Message-ID: <axK0ZvI1fnH-XuBL@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="tq5txyq53vylukww"
Content-Disposition: inline
In-Reply-To: <20261127192620.3443537-3-lee@kernel.org>


--tq5txyq53vylukww
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister on
 provider failure
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> tegra_bpmp_clk_register() registers every clock with
> devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails to
> register.  If of_clk_add_hw_provider() fails,
> tegra_bpmp_unregister_clocks() unconditionally dereferences
> bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> pointer and double-unregistering clocks when devres subsequently unwinds
> on probe failure.
>=20
> Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> the clocks cleanly.
>=20
> Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")

Not sure it's really worth porting this back to 10 years worth of stable
trees since there's not been a single report of this ever happening. But
it's also not a very big patch, so might as well leave it here.

Brian, do you want me to take this via the Tegra tree? I already have
that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
tree, and while I don't think it's going to cause any conflicts, seems
reasonable to keep them all together.

Thierry

--tq5txyq53vylukww
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsStQYACgkQ3SOs138+
s6Gi4RAAtBBpntiyVZ6FVA12ENm4DpCGrvWWhMTDVYVAFO6Gwz0GbX/zP4OjJ0Ue
VB934jbqLvy+32n9J2LDve5xI6S/nTQrE4XpdCJhURMxaOqAEYmBvPhaC4t/MVpm
DAHpgmKZGMGzahhisKFB7kzK5T7J5nLi/GHNimP2l/5Nhw/A29fscgF+iV+ypE9K
QF5VKgSrOQJG+Z1CC9p20ZzWJKDcZpwky6slu42OsA1Lo2aCaVE+rEnPz0O4l3F+
MW829TtdJfuCdRtV9ps2lqe0JLd3LEY9ZnogaEo3U8WeSA22P2SRb1QGyChit55c
lwW9SCEKiXx8zjtP9SG2wmF1UEvOX47UquQ9N1wOO5D5pMsY5mbzEsgoqBI/+hLP
bZbDYv/NAVBhImfne/hYwZqYETdH3sGWcULfalwuktqvpXlKJvuNoZN+Tlt5JAfT
JkSLBW0//V59qJPcvbPof1/77JnHWwYJwfJxSeYx+OjD8HEHYhfcdfXXSoP8lJek
mYLx302ynS3NxZwotV2Dzu7/gD1WCCU2ROep29ZWXX31H3YBg+KNEUKlOCzIFldE
UqLZjQFhP8HmGS247iS1y+2pqQ2IBeqiASyHTSx6/E0WMWmPA8H7Oy7AxKuxCff2
iwjWbq3W5mZMsOiClYUoEX0TJI3Ypgsg4h8156t3yJfc80EjtX0=
=EJQH
-----END PGP SIGNATURE-----

--tq5txyq53vylukww--
