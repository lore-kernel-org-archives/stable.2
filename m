Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422562;
	b=YTqbitXLy6vrEywFkNxXzEOk7SNz/jQdEU654jzlg9ZF1qDTqPRqFO4QVy/ZJFtBoP8G
	 vrfrdTNsoF6OCry/BvQ+B+UsV7vmq/VRNwPkfS+iNJndgLeNlrX6Y0jN8OhNnkD9VkpuW
	 cZdVYp8qHkE3WKCssFPRQIZwJqUwUQt/RNKdW6uDCvKObLex5BztPrk6uWwXbyB/m9FyA
	 2JC42ITAXz2ncUoIi/m/BpbRa6+TjZFOVQWXgsRPqrLfWl93v8BOz3SLYIi0cYaefQMCU
	 aiB3WoK/smbqqLpY8iVndYu55bWRtJT3Vt0xetLOlAd715Epme0dAoM5qKtKdmtI/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UG7qHwINWhdP+4gv4lbZ26xWl1hTOYFzJUSKBog7Ftk=;
	b=y3OkObPzxGS6VdmIa4rcC3gjwJTYFp1SfTXv/mpH1EyYeanQvsmfNZ4oGfMdrbkYkUdy
	 y9VN4tZ+raxQCGuztv1NKICr09VkjKo8rcK12yRnbr7/jhW5J4Orv8D/jK5qI2uxKYrPC
	 bJe3XqkPXteFlhm0w7T1SVlXKDUmIs1oczyEG/fVfj5j5aSZEV7DIhQbOXFnt/vGnCLsa
	 9DMd1hGHX+UO0E7nvCWfZ50+cxm2980qK+vmkBkhfLoC4rpgruEY2sYqYpj/87VtSVBun
	 sf3N/oBM8ASsZrM/k0V65VLTyhCcqPQcG4hHS+AHDJZeQ7Y5c3LvTkKO97o+0efbR3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDP9GkkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B840E606A33E;
	Wed, 16 Dec 2026 12:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDP9GkkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4BA1F01565;
	Wed, 16 Dec 2026 12:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422562;
	bh=UG7qHwINWhdP+4gv4lbZ26xWl1hTOYFzJUSKBog7Ftk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XDP9GkkQgH/7BTFHicv8WjtyqItzEobWWmgybrzzysawZx6wTwoXFaYlj7WbTxtpv
	 9EQ8/mpcGLk8op4KsAoF3OObDbSuV8FXyrLtwbA3FUACvEg3YblnIN9fW/Ihz44cBG
	 nj1W8fdVAtbym9aHxu6xjQZmZpFlBFlsxQbsXkGrRGrOIKH6wfF2qdQa0yJ6Nwv5TB
	 6gvexXlGI5Bmoh6bFt5xuRNN0ktyFHmuNNczyial0aIrP49/lBoitj3lZWDu+5gzVZ
	 vVgBk1Imfr4ncssZoc3nXBKicH1Z3RK56kgdI7CyvvBs4OuDN2pE685JP4i8MJvZDC
	 krwC3w8ArH4CA==
Date: Wed, 16 Dec 2026 13:02:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, Andrew Davis <afd@ti.com>
Subject: Re: [RESEND v2 4/5] pwm: tiehrpwm: Enable runtime PM before
 registering PWM chip
Message-ID: <ayJ4FkY6oqOwBPBX@monoceros>
References: <20261210201114.3564859-1-lee@kernel.org>
 <20261210201114.3564859-5-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="cjaox5splugy5yfs"
Content-Disposition: inline
In-Reply-To: <20261210201114.3564859-5-lee@kernel.org>


--cjaox5splugy5yfs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RESEND v2 4/5] pwm: tiehrpwm: Enable runtime PM before
 registering PWM chip
MIME-Version: 1.0

Hello,

[fixing email address for Thierry, drop two @ti.com ones that bounced in
the past]

On Thu, Dec 10, 2026 at 08:10:46PM +0000, Lee Jones wrote:
> ehrpwm_pwm_probe() calls pwmchip_add() before setting driver data and

driver data isn't critical as it's only used in .remove(), .suspend()
and .resume() which are not called before .probe() completes IIUC.

> enabling runtime PM.  Because pwmchip_add() immediately exposes the PWM
> channels to consumers while runtime PM is still disabled on the
> initially RPM_SUSPENDED device, a consumer invoking ehrpwm_pwm_apply()
> before pm_runtime_enable() runs causes guard(pm_runtime_active) to fail
> with -EACCES without resuming the device and accesses unclocked MMIO
> registers.

Hitting the guard(pm_runtime_active) before pm_runtime_enable() results
in a call to pm_runtime_get_sync(). Is that really an issue?

> Set driver data and enable runtime PM before calling pwmchip_add(),
> disable runtime PM on the error path, and disable runtime PM before
> unpreparing tbclk in ehrpwm_pwm_remove() to match.
>=20
> Fixes: 19891b20e7c2 ("pwm: pwm-tiehrpwm: PWM driver support for EHRPWM")
> Closes: https://sashiko.dev/#/bug/linux-28b36a80-e4a9-4bb6-97bc-7ca028955=
70a
> Cc: stable@vger.kernel.org
> Reviewed-by: Andrew Davis <afd@ti.com>
> Signed-off-by: Lee Jones <lee@kernel.org>

I'm going to apply this patch without the stable tag.
If I'm missing something (and someone calls that out), I will readd that
later.

Best regards
Uwe

--cjaox5splugy5yfs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsifd0ACgkQj4D7WH0S
/k7s5ggAotGt8VteyfDi33WT7UsVdvni2993VUpdj/0bdsGbd1iWxeRzGPnbid9Q
xdq4Ig09N+qeyGTQKwyju5uAa1Z/jCdMnRPgephf5h8B6tvisSDjJFoQYLZLtkAO
UgfFYPNNTWGTbqWyRJaKr894mIZz3dy9w9urjqZB4DWvVNaq3gLqLthOicVSdSki
LEzwDEX1B6hyP+CvwW/Cknf0Gou7uqfFR6UX1FJd66l4yIgHaTQHfHe9HB8SyCuM
qb7JB4VOvIcJ3NgNgnNf1qnhSQn3C/1lSmDfKJJ9mR66fo52GovZwXMrHiCkt/V5
yF3fLTfs5tdV8nokAgGIkItL9aE04w==
=1KO4
-----END PGP SIGNATURE-----

--cjaox5splugy5yfs--
