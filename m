Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797790694;
	b=mQ1Q9h0PvxFhxxova8YX421hIdaMpIOA8rlM8vCY8tQ3V0QHDtflCNYpS7z1nJY7mTr+
	 HinNcz3m1Cqe2Qm/oGS2HXvhcJ2iT5RJfnydSTRPV+Zkd0r87ooaqQ/5gLbLIP2E7ihmA
	 ma1snZy2Wb4W/bBdcgNlrSI0GPFEF7uYv8bjwLX7ntrfIWOsllH7DZgSo2ixrjlBzfoQd
	 HwcldEMXmSYtvALwkb3faE+tlXDRJl/M395+a8wHgWRzhklY+S0WzqahL4GpTzb4PL8R8
	 JkhD7hSgClRjhhkui5Nz1k76zSg5EDnv/jaTaBADEFeifeGw0xq5qFftwooL/30//Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790694;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IAppWsbNyxjHOWt/S0kqyF9BLiJ3MUg6RUBvnpHe/8A=;
	b=YDEUvLN9MSAmUQUIPCmBxRRT+2soCSAc+GH650ZPxlxjWLCX5P6fFpOivIrn4aMiqxW9
	 iymnXU9Sf/1rIiyfEa/ZD8hVDtwZY6yXQ7om044JqPyST2OYanymxunQktfOWVaU2mqUD
	 JJPUJ7f3IRvlXssoc2wJSYu+loHHxcvhYsq3j5AEyzVEZXQCQAnrwz1aIuYUGYjQZNBLJ
	 Vjq/QDNPp/LGdAuebILTjwIlL0A/IsHcLwQCLY/dT1sBXqa2GXqGxxCp8qPnAk/ZUuPt9
	 znk9iz/Wamqud040R5UzOo/DP/AMUKLO+V74RDQEsTvtgUVA9Fh2/AaWYBT8DBWQsIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e1XEFkRH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C56E606A31A;
	Sun, 20 Dec 2026 18:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C56E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e1XEFkRH
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8ED80200194;
	Sun, 20 Dec 2026 19:18:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797790684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IAppWsbNyxjHOWt/S0kqyF9BLiJ3MUg6RUBvnpHe/8A=;
	b=e1XEFkRHpRrb35XwqBEyNu/HbP/j3DI6hhISiPdnZD03zXbO4ecFmoRg1jUYm0SfFwPLKj
	OWW1cGFyAxRNXP9VJAaLnf9YKIWSoe0AGi+uSqqTW+knrib5u55sh//31/WWAKsVwpehFV
	vf2hHHnBROk/KsVj6WBWNI660FSECuKbKgCy0F9emEOL7lN2mN75iet7fINOK5anW6IQZj
	6bDdvkeLtyRhUyUAgbaOfVHPmZygSbvm2a4oAfb+rjRL4uc6HVD05DSQdvFTXBmUIc545Z
	2YaPn31PWEyr3keiRxW9ouXN4XS1x58sW/jqNj5z2O1u1mM0LobFKaKnCWMuTg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797790684; a=rsa-sha256;
	cv=none;
	b=EIXrOMJil/YciYFNUaR/kmWBvCKXpVNBrLUd9NNK1Ne1LxLHUZW0yAuf8S5zslbioKtWeK
	GYtWNT6FhlvNPrvhRX0rvptQLkcknO2XHcekxS3/JsaOmi9i6BcoykZNL2bK91nYWlZct8
	Mt6QusAYj65fHi3p5XBzvxBHPwMXj7jKWCC4JWKtV3v564UTfncklZn6qQUxTWnfB1QgMa
	hmwoSW3BjaMIWVSvqCn+mgZPkYagYeFBLutQx+4kVDKyOf/FojnGsAoAmf3eXksW5gaPBD
	G20cawtQ6sNwp7Mv2TGfMvFun/TvDo4gXIfYvEtC53cEEMl4YFW9GX5hpwLhEg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797790684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IAppWsbNyxjHOWt/S0kqyF9BLiJ3MUg6RUBvnpHe/8A=;
	b=FSRATxnlPBzmUo8WhuuIOeOx83e5/G5F2g7EPdHe96obMPQxijHPo4So+IYjDFDeUgKfnx
	KmLZDjjjEiiXaJGI29GU+5na0ndiA8Ceq7yvG9TT0k8mNe58YU6u1qWLdtEYtHYA7cj1ew
	o8GRK+wNwuiIzvspxilUVb6zuNvyxqEvW0f+05PvETy5i809A+QOObIDxCzsAi0tqcs0wF
	1s4HARLXfcyXHji3uv6eHjVyad7WEf+GWQXD1zK5JQifKN1G8s3YYnwHXZ+Yralb6MSkjh
	Q2tN/8b1etWkrq8DZQOgNO9mYvDFPa6Y7ReCW7A7kQTbONGLkENbz52wHni9Uw==
Date: Sun, 20 Dec 2026 19:18:03 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, 
	byu@xidian.edu.cn, wencheng@xidian.edu.cn
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
Message-ID: <20261220-evasive-objective-quokka-5b8ad8-mkl@pengutronix.de>
References: <20261218111320.787409-6-mkl@pengutronix.de>
 <179774743753.3144.10212929456430284196@kernel.org>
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
	protocol="application/pgp-signature"; boundary="yuhemxetmg3vg3cv"
Content-Disposition: inline
In-Reply-To: <179774743753.3144.10212929456430284196@kernel.org>


--yuhemxetmg3vg3cv
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
MIME-Version: 1.0

On 20.12.2026 06:17:17, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In net/can/isotp.c, isotp_getsockopt() now calls
>   `copy_to_iter(val, len, &opt->iter_out)`, but `val` is a local on-=E2=
=80=A6

Correct finding. Already fixed in follow up PR.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--yuhemxetmg3vg3cv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaygb2QAKCRDMOmT6rpmt
0pFFAP9W7+5de92fXY7iQwHOsbwLPDnyX2lq1TpwruwLnjR4CwD/TRnPbfETxNzZ
66g/E4fABxJQT7GqTXFdVgLOeRYmxAs=
=F8C8
-----END PGP SIGNATURE-----

--yuhemxetmg3vg3cv--
