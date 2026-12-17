Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524693;
	b=SE/S3bqJj3DGNdXjbfNivELdeFSXXTMdKa/hLCkGZRNbVVUEK9iDE+Zzxdn6TW/VNGtc
	 7L3b6QRGs864TJ5abQqlimJ6pdBOPDDKW+fQ41aQxl4TUAkfY8aSn7dbMxBC0Zm4DJ/RU
	 kJEG1elyjO6PIwSPjsioJ7wp3mJ3fIiR0vOjQ0Dquz5X55+pXb2dBK7cCFlBvPAiJZydd
	 JPNB1KmzuZnV+TSpPyfTs64/9qUpORvtG/XqHytc7xf/jCYWgxi8BGfgxJn9oOdgH5rOX
	 2F44OAfinmpMWFhjRbmiWYtEqYwXDBh3O766VGE/dOGpBPm+u1Pk9NXCnIcGe71FEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8t5T99lgdBPJJaGCPWwfO76e+l+OBbWhlZvyGxSCRP0=;
	b=sX+lGPGi9Zy7pgeXweqlxPCCi24Xkpuo+vPwJczHMKL0h8MnDAlh+GClbktvSvklXSeH
	 kQe29cmXJJo+SZo5vfvjlhTieIPSe0doU5hkutThQK2IkUQ0bEegzM6hENzlHtAiP3/Sh
	 eAbEu8ELoCm3fbkg0XhIQGSbQjk8Bhu7P8xPxfEuskfsTasrc/onTI48CKQWdZT+hTUS6
	 vgp1cADVoFGfHV+rqiX97fEfL2z0AIpBDEKKt7RM81z78XTAUPCn6Xb1QuLrupWbcX6rT
	 iyMyZY0S0G/Y+dqR4VEb0FjSRWNQFHiw9rnFGJwM0/PjxqMD7pkPs8/rWJiFeK/+xEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7X3rNiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3B7606A333;
	Thu, 17 Dec 2026 16:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7X3rNiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A06B1F000DB;
	Thu, 17 Dec 2026 16:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524693;
	bh=8t5T99lgdBPJJaGCPWwfO76e+l+OBbWhlZvyGxSCRP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S7X3rNiB3t28qg18Sv+WWn5odeBU7/fqs5IELM+ZvA9Wvf6Z0cgqAAnwI+lrmyM8s
	 qcofghG+fN8a6WCS9LUp2Bf6ShVu15+wPAiE3NHFoDxStAJfM7O/GDpauF8xLn0tzS
	 9geSoIEzFebeHJYxJIKbJ9jZiS2xjlG+u6y6pAOiGTIcxtqndpz8s4YD5Jznw8D3ex
	 jrLQzEzPM0GBKM9v+JKse5VXdnTZufHav6cAfGej59V350mmXrCmR5aOPW24jLEXxt
	 gqhrkBpJljtZZrHazpDkP1sWkTHNtamLMBqWSZZ6okDSo1qoh97NAFHlVYduN/MNR/
	 iG3/6+NeZaQbA==
Date: Thu, 17 Dec 2026 17:24:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, 
	Sai Masarapu <Sai.Masarapu@imgtec.com>, Andrew Bresticker <abrestic@chromium.org>, 
	Vladimir Zapolskiy <vladimir_zapolskiy@mentor.com>, Naidu Tellapati <naidu.tellapati@gmail.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3] pwm: img: Unregister PWM chip before disabling
 runtime PM and clocks
Message-ID: <ayQMOhT2nKDvH1Ob@monoceros>
References: <20261217131719.2704773-1-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="44z2nfs3fvh5wqjz"
Content-Disposition: inline
In-Reply-To: <20261217131719.2704773-1-lee@kernel.org>


--44z2nfs3fvh5wqjz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] pwm: img: Unregister PWM chip before disabling
 runtime PM and clocks
MIME-Version: 1.0

Hello Lee,

On Thu, Dec 17, 2026 at 01:17:08PM +0000, Lee Jones wrote:
> img_pwm_remove() disables runtime PM and gates the PWM clocks via
> img_pwm_runtime_suspend() before calling pwmchip_remove().  While the
> PWM chip is still registered, a concurrent consumer calling
> img_pwm_apply() can access the controller registers with clocks gated
> and runtime PM disabled.
>=20
> Call pwmchip_remove() first so all active consumers finish before
> disabling runtime PM and suspending the clocks.  Because the PWM chip
> and its driver data are allocated with devm_pwmchip_alloc(), they
> remain valid across pm_runtime_disable() and img_pwm_runtime_suspend()
> until devres cleanup runs after img_pwm_remove() returns.
>=20
> Fixes: 277bb6a29e00 ("pwm: Imagination Technologies PWM DAC driver")
> Closes: https://sashiko.dev/#/bug/linux-b06bab8d-dbf2-4ba2-9f5d-c5e141076=
abd
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied to
https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next
with Joshua's R-b.

Thanks for going through Sashiko's reports and address the issues. Very
welcome.

Will you attend FOSDEM? If yes, I'll bring some German chocolate cookies
to eat together.

Best regards
Uwe

--44z2nfs3fvh5wqjz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmskDM8ACgkQj4D7WH0S
/k6xcgf+MUmMr3OT0YW1Ih3uUzbsF2wW4ucOcklUGks9JcwWyjDzIWdTsYWrrP64
cDlNvtVWTI7PoA60zDHMHumT+9Ah3Rz0oTpsH1V1B5JRICfniCbT0Do85VVGUcAD
009lXByVsA+KwY8waGavh/RcFWM96zv42SmHNvv4iFhvuf9becZOqeSbdGZCG58F
/w94dMkSQCCHCbbdZ7fxp8n64A0tmW/brG4Can8F+6q9Y1E1GupnBQ7Zjzs9f1q1
v/DoN8R+uu7WZyDQR1WkLfXYnaT+zDYvYtmhjebIafFYy7NK2y9E8LTDyr1MdTvg
yQmJOClV3aWNk/1E+XWFlTHVuxU6rw==
=nOsi
-----END PGP SIGNATURE-----

--44z2nfs3fvh5wqjz--
