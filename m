Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158623;
	b=aF/8vezzOO9bB6OhXThHCMsRXyzGFqyu/IuXxbx8HbXL+b7tXN1OuDd4gfjhBgA9+zcp
	 NUZkdSwrdnXkoLM7N0VeQTnSHi7OLT16NsBfudtWbhWbnQKZs5o9RhvCo9DQk+8vu2W5G
	 j+8F3+XEQGkL7zA2J2fyKEnGAbkEArqtoBRRNpD1AW0vxjJyaNHX1WtiS73yqEJ8XWhpT
	 b2h1sobL1bZIxu3McDql3YnwfIIUrjIU0lADNjBCZyMc6dcUPPEz0z2M1mwGerYG39foD
	 vCq+nBz4BnzZ5tf4iQfD9P4Gv65IcDR3aF+4uxH1x/jyAgOo54gPB2or813ynG6JX9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158623;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BjFxO1TRutGm0PzYowkyuPEKdM+RoO7Yv+YpVhl3Fd0=;
	b=zwmCUV5J3J9zM6mIv0F3QIQ6h0FPHqFXTgYsEKNplfUKsERynYIgQfQ8ABRBvsI24Je5
	 h/oA8c2DuJ4L0sXpYpgH8LIfnL8GRczY4ne1iSGqBXtJKeUDTcouS5rHypgTJYFyzXGrt
	 bZfnzOqJi/hmGr0gWmFjSQ+cLO99KKhGPxQJZlP88PtoJunQhFXnxdHKf3569Q8utuJAt
	 AqUMeAKD0bcUS2oD3YAn7VpDyKquHoCCg1wdEP+MlIHPEo1I9xJodttH96LzbUKOCEojY
	 zTydovONCUgLkhTHBs9CzCLMjF7LPFYMtCiNn5sKdEpz7g7vtDgGJX6C3Q+WVbVg4ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M4YBmo1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA06606A31A;
	Tue,  1 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=M4YBmo1W
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 94C5120200B;
	Tue, 01 Dec 2026 21:56:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796158613;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BjFxO1TRutGm0PzYowkyuPEKdM+RoO7Yv+YpVhl3Fd0=;
	b=M4YBmo1W18aEk77wEsCu9DimdPct2jBojuJss3gTqHTaJ/I0spLTe8LkzT1IDA0DwgLaBH
	7p+fHJOCYbZVcKa78xvwGi2XsiiajF87sEJesHKTZdfgENQsXh/rr6dFRjQhEzdDZilfNc
	p4lXBWXlcSeym5W/dqZIexCLXNCGe9XIU+iMj55NVAqnVGSLG1Fz6JXSP2k1aO3x2P/EHp
	wyF9NZiPejmldbtOZNHTz78EMFaMVT1FCZdLUsH22KphxqUl9FN7NBReIWfyAcH6XiDDig
	bOOU3azTKphInLikTLArwXCnGnoeeTseeeaWbTs7c1eWkHn7n5WZBPKUtenPsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796158613;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BjFxO1TRutGm0PzYowkyuPEKdM+RoO7Yv+YpVhl3Fd0=;
	b=cuA8uGlBBTOlKVx0lnyr1BFzCOQpe3bpITnD1QKMK+Fa4vDpAwKOyfKKwNbOFZEauuTERX
	Nlbk5MgpCSTDHSotADlxihea0DHqp83wHEsvR1XMXd9ybFTdw8mkdk5/kGq1IDoguCJRu1
	HxgjtnwxlEitpD6IkW5AxhbpNoq4tL25vkPdsDiMI5REfc/rCWBPNaTmrCAxmnty6xzRxn
	1rhVfAN5+VfPDspPc35rtnAoK69zb1H3iXcL8oqdbUipypdKvdWvyyHgdXUq7rhvwATZu6
	Xfxqy3JabuGffVZV6gzAPxSKtroQ4VIMcAdccCYUtFV1EjyE/r/2t0ditHZ3oA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796158613; a=rsa-sha256;
	cv=none;
	b=AZXoVVNCl1f/aFil1Dr1dvf29Oz6WKc5tVJJvaadpeYU3LB29/SsONsh7xP3oYXDDP6w5W
	aEdZo3pkXuWpEvSDNHh/VP4wx+O/RA070wgdh6+VA9GUsZcxOCsQlY3BesIdw52ecQxGeX
	DvI5NXhHmAdp+1H0ExaGH1hLuSKYuPfU7iIMLs4smrXp7nC2ScogqJVsopR63uRHQMxgmc
	K9LT1eFdlwmDYhZTKzjZO4vlhwEq6YDdR+qfARsMNfOhvWWYNoHXFeRp7BSn58GDi+UnDI
	/yu7rNUvkYQ93l87fZ4fBfGn7G/M9T4ChY8RZ8Sz+aSsu7EnMbbunG4LT4EvCA==
Date: Tue, 1 Dec 2026 21:56:53 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, pfink@christ-es.de, eric@evenchick.com, 
	max@schneidersoft.net, wg@grandegger.com, kernel@pengutronix.de, 
	linux-can@vger.kernel.org, stable@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH can-next v11 2/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
Message-ID: <20261201-amazing-likable-avocet-3f4cd5-mkl@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-2-3f052bb620d4@pengutronix.de>
 <179615840300.3142.4259286558647803230@kernel.org>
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
	protocol="application/pgp-signature"; boundary="75pcvoln6h6askor"
Content-Disposition: inline
In-Reply-To: <179615840300.3142.4259286558647803230@kernel.org>


--75pcvoln6h6askor
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v11 2/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
MIME-Version: 1.0

On 01.12.2026 20:53:23, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] In drivers/net/can/usb/gs_usb.c, this patch moves the
>   gs_update_state() call in gs_usb_receive_bulk_callback() ahead of=E2=80=
=A6

will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--75pcvoln6h6askor
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw80kwAKCRDMOmT6rpmt
0qnbAQDCFu0PM6TdysrgOnbfbTXvdqcyQEjNtOn4s3T0qORmWQD/SZ3dltSor4uj
p9VG7EyEUuKjDfCcTjX6p0XUYKncaQc=
=cdGH
-----END PGP SIGNATURE-----

--75pcvoln6h6askor--
