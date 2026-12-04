Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420114;
	b=G9N6XjjO6kAG/xdZDaM8Z43Q7N5nTtAxaC037JzRHJM8gI76ZAGx4Eeb6oPyVIrd5TX/
	 oe15TYxgyhb/KXg8Wa8zu+wbkeZKKaz0++eDsiNtdouOnqGXN4E9LAdWFeMjpSj7Ok78a
	 GvGrYYW8XnI+U4xlu6+4MUjPa5uEzwf8pBlUyhUecA3AMywAmOnpTJ6Pf3v8r1em71HZJ
	 UWvk+wKCk0RUbNaRMRepMTir9xk6FxjhHQi7KgJkpp4JlpvOO/ezWAtOuJZ7787R4Qb4q
	 a78/HHFVwESiOzNodlfgvoWglkVK6SmeTkWEy7IQOF6HmvkAeON0uETqKK1lYaOAqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P0hlY7xJ8jDXmAdRERssrW99dLzKVf8oHtaxvbah9CE=;
	b=Z5+eYQkzmUloJCrrlq219yKMvaGEQ6D5QHqKP5hQnNbqLLvioS03ZryYwdO3L0UeB2B5
	 AIdiZXQ/R1zG979uc+Lmv+vlEuMGvGETfctfWkHTAOgqS+wPucHp4Trm0cfPIpmSzsL60
	 1krMSraY9PVvCOTQRlJjfrbqS+c6vKnr2bmcJqfWVesXqtxjnsmE7JNZyUFQC3VV6YdBJ
	 qHH0MJklgLK2Q/zo/lvSuzrlyC99uWBA6DrHQnBzCpNPEpg5lE2PHhNRQdv56DsjPdFSu
	 leDc/obOXWg0cIW3XERI3KoiloO0/Rxft7GWsjhp56PcmPmX+wxcMZonsKHn5MvOsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nDzXFil/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB744606A322;
	Fri,  4 Dec 2026 21:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDzXFil/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCF51F00A10;
	Fri,  4 Dec 2026 21:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420114;
	bh=P0hlY7xJ8jDXmAdRERssrW99dLzKVf8oHtaxvbah9CE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nDzXFil/3gy0GBR9J1XTWpHhup2wHb3NJJwEC339czUCSVEAIiDf+gj76pK+yfThB
	 DjqicEDP2FRyL8FCFEiQ4cmPC8gJzreP6n5FFBTrg1WlmX98LnaOQXx663QT+q1kRg
	 1Cz1zO/6Kh7Fky4SlFV4/7dSpOJfqu+sPkWw+ST2d/gJNigqaI4X9wQyyLFeSkUpF+
	 e6C699SXSpOkYJzQ/NGflml1dOkgzmCGXCJymeLki72z9MAwHhR1Scc4CTkhv/PHlY
	 q36DLVpvc2R5opRZnGgfzWbMJV8cgZ1DMRmy3EJnxYdJa/i9PqxRczy84noKpmIF3u
	 qZ76ItcQ0v3fg==
Date: Fri, 4 Dec 2026 22:35:11 +0100
From: Thierry Reding <thierry.reding@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Lee Jones <lee@kernel.org>, Prashant Gaikwad <pgaikwad@nvidia.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Rosen Penev <rosenp@gmail.com>, linux-clk@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister on
 provider failure
Message-ID: <axMx__RDiBnn0QGB@orome>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-3-lee@kernel.org>
 <axK0ZvI1fnH-XuBL@orome>
 <179639463448.3916230.786064231456402771.b4-reply@b4>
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
	protocol="application/pgp-signature"; boundary="htpdod6ojt6umhhn"
Content-Disposition: inline
In-Reply-To: <179639463448.3916230.786064231456402771.b4-reply@b4>


--htpdod6ojt6umhhn
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 02/10] clk: tegra: bpmp: Drop manual clock unregister on
 provider failure
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 03:30:34PM +0100, Jerome Brunet wrote:
> On 2026-12-04 13:41 +0100, Thierry Reding wrote:
> > On Fri, Nov 27, 2026 at 07:25:26PM +0000, Lee Jones wrote:
> > > tegra_bpmp_clk_register() registers every clock with
> > > devm_clk_hw_register(), and tegra_bpmp_register_clocks_one() records
> > > ERR_PTR values in bpmp->clocks[i] whenever an individual clock fails =
to
> > > register.  If of_clk_add_hw_provider() fails,
> > > tegra_bpmp_unregister_clocks() unconditionally dereferences
> > > bpmp->clocks[i] and calls clk_hw_unregister(), crashing on any error
> > > pointer and double-unregistering clocks when devres subsequently unwi=
nds
> > > on probe failure.
> > >=20
> > > Remove tegra_bpmp_unregister_clocks() and rely on devres to unregister
> > > the clocks cleanly.
> > >=20
> > > Fixes: ca6f2796eef7 ("clk: tegra: Add BPMP clock driver")
> >=20
> > Not sure it's really worth porting this back to 10 years worth of stable
> > trees since there's not been a single report of this ever happening. But
> > it's also not a very big patch, so might as well leave it here.
> >=20
> > Brian, do you want me to take this via the Tegra tree? I already have
> > that "clk: tegra: bpmp: Do not cache the EMC clock rate" patch in that
> > tree, and while I don't think it's going to cause any conflicts, seems
> > reasonable to keep them all together.
>=20
> Hi Thierry,
>=20
> I already applied it. Send what you have. I'd deal with the conflict if
> there is one.

No problem, thanks.

Thierry

--htpdod6ojt6umhhn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEiOrDCAFJzPfAjcif3SOs138+s6EFAmsTMg0ACgkQ3SOs138+
s6EL9Q/+OcJFiuCU0nKEOBBrp43vX5rZc+jLo3tcutXk5830GTJGcKZU46B4t2Vb
zOV/F6+W/ioUtJ/wRPESwDdFaVvE9THObhDVdP0mxFtLRGVErLlu+rUus67ycHLg
Fno1Ak3U9bk5mmJN2e3kEaMbz/bLflXkIRfg/QgziqqAu5TJ/911kZhrATTBffQK
/fFxgxF7rq494QVZ9+taAwubsEAJaD5YIB3atSr8ncWV1mgChazLqmIaT27TJ+sM
Z//HSn2zRlyRjfmUCAVgQMZLZHFjEmM8COuaTB9nBDXY4T7Z0XsUWuZU4e1NU5Zx
hzOMUn+AaE1toptgb32yxPH+Q/M2PF3431MpchstII7KiTTv1MFkB+4t4GutWCWs
1l6GuHsg8FeztbfXWygFrH/ft9gczsZgKTgzWK3+ladSDGYRKBQoY51co7gJQWm4
0Gpc1XgYFIHT/s5sYo9IBIZ8aZ61XZKdhBKLfS5Mtmf9U4/PrUVJvfyJk6xIjLd4
gX4aj3bjoI9FYAwzOe3zkGgZEUYk0QZHoTFK3H6a5ynSOoBWmJ/EFOr+VqZSgrd8
r2TqVG/Dzv5mt+nHNUAqafKCsdKNz4MW+fBVtL1Wxck62NlbkCQQXy6veKs79ubg
0xSjGDMpEiWMDcLwWQPofMgED7G0aMOGcUIZzHBlAOU9E00gkx0=
=eC86
-----END PGP SIGNATURE-----

--htpdod6ojt6umhhn--
