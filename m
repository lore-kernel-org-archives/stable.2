Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798124298;
	b=JpVwy6Q5i3DodFNESk48l4EDXZfSXFDB1CSTB3q26/FV8fXkRSvFKawye+epg7BKLDQc
	 6J1iH4+3DkL0Z8kniZDC2eTgaixx4pOo1t0tiVmVV+Qq0VcQPplYI23S52BGvrc8XgQfs
	 o8wIGHamWTdf034IJhanlRwGOdB60THNP6xQWN5SAy84k6XLFwGRKMgwyFYovyzTcf55Y
	 LkD80TDzOiYFDAwuPFqky/FJykq1lmsuQI1r04YN3jjhFOuNm4dzT+V+8jsk0RduppUZJ
	 KfEyjQAs6hYx4bsoeV9uhY+gDk5RZI0UZ/KlYyUGcXQwmRusfmOjK+JGBv1aQu3/z5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124298;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OeDZ3boTW8FbK5zxRWq073p68MFILG/jZ5ZNaisDegI=;
	b=DfaXC0YrpVofFc8v4uH0j5N9AQ+04euknk6EydyFlS/1WVkgsaZGZeHosmCcSXQ1C81j
	 CaSGsuOpyNghXMNum/qQRdVDkaXxn7m5iMZ6AGznS612KvCoBx0TWxsJpZ46XNXz+PaAc
	 SQdHmu+visrhtD4HegQh0EncEWkwsB5iUBLHuh+1Xa6jfwehFsknh0czGYvWVm/0gu9s+
	 LsapZWz3/6MdIdJJE8dwJk2DFhlZpF5o8tw0o7atJIObBx2tt5+M9qRH6BP2QsFKVUlkT
	 Pa2eRgZvIPbeX6iwiZy1jLUJVusQ1vy+6+k6KIi77pyzx1Wfm258DO890CwtZ1lLw6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=buMrJuFi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AEA606A31A;
	Thu, 24 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=buMrJuFi
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 23EDA200D7B;
	Thu, 24 Dec 2026 15:58:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798124294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OeDZ3boTW8FbK5zxRWq073p68MFILG/jZ5ZNaisDegI=;
	b=buMrJuFiVd69NQLkbJyDGrau+8/uojnsPLLPLNYN99JRG9SBg5/ktQPU6yIbRoASY+kBZr
	DIbFFC8l0YUPNk/PDbiUhjgnWLCjSv0zQSrM3hlZ/KWPokU8yeTuLTFuYAtoX9AIrLtxPD
	GcvNFQPcPVds2qNXPtUypxh5x18vKgJNF/kVQ/+dNfKQhBhzoxD3UezTe2XaN8L5QhqPu7
	D3Kk/QP2yDla163G5qOohXFkOw3rehICxyZRcNsPhuwXy9T+cGlSwTRQMNpaj+zfp/jlwL
	ZeGPKAht5z7KoA0l8/CvzJHgpEi052SM24oOlek2kyqza1wfz0H9Ez+PGGDGig==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798124294; a=rsa-sha256;
	cv=none;
	b=K7jObkKsUjESnCRjeIctRCA9LCOdlXBBaNMxrdkLRmGye6nNchsqQ1S4GcyvITEQfICINu
	oqpGpXpMYrnUvDHxh4FRC4XY0GKiI4Yh5PR53dQ9ntq/qdWHYpeCMTd8EDQUwzfM0u3e0+
	64r2Oryo8Sbiu3mrCTmb+dBdUpKS5DnmV6F/s5E4h8EQrGWVny2c3kYwQaX+GmaFPeO/eU
	g2EhRoucpl2k//GsSx24j40KHjCDK/7Ec17XPUomWJ1N16eOM/zj5X9gL6lAVfazoxg1uX
	D832I9XNRSfyfqShd8nziFB2yyUgqOWUTbsM011duCqwE147cXlj4FnKFBxgfg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798124294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OeDZ3boTW8FbK5zxRWq073p68MFILG/jZ5ZNaisDegI=;
	b=K42MyYGmGK6LqyzgjgosL5lwe8Me2WybDnBtgTrfyCsbtLq3xTZdGaT/tL18gB+foGgmmy
	eETWrU5BwrpHeaybs97cKay7myDZamk6QuklyEpNoxIgb0yuA57EdQGo0hhbYa7CehEQJv
	3t7ECN7OGHkztM07gget5a2A0mD7gM7Svlhs5dXDZKWkb1n5peu50df5u4lTc+AQ0vfUeo
	V7MK+2ZZsr3kBJU8FADok0DzM8e371M/y7c50IMu7xj/r6zqgPphHf7HLeBDaz81ZWAOaW
	KAy5qor3mGtMx7mF0wwaCdRqYeb/OuO8uPC1bMTcAnITgj/+RC9oQ1TTLSfyJA==
Date: Thu, 24 Dec 2026 15:58:13 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Noriaki Nakagawa <n.nakagawa@rt-net.jp>
Cc: mailhol@kernel.org, linux-can@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] can: gs_usb: add VID/PID for the RT Corporation
 RT-candleLightFD
Message-ID: <20261224-stereotyped-capybara-of-stamina-d06118-mkl@pengutronix.de>
References: <20261224104413.11444-1-n.nakagawa@rt-net.jp>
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
	protocol="application/pgp-signature"; boundary="dcyrpjj5pkb2x32m"
Content-Disposition: inline
In-Reply-To: <20261224104413.11444-1-n.nakagawa@rt-net.jp>


--dcyrpjj5pkb2x32m
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] can: gs_usb: add VID/PID for the RT Corporation
 RT-candleLightFD
MIME-Version: 1.0

On 24.12.2026 19:44:04, Noriaki Nakagawa wrote:
> Add the USB VID/PID of the RT Corporation RT-candleLightFD, a USB to
> CAN FD adapter based on the STM32G0B1 which runs a derivative of the
> candleLight firmware.

Interesting. Is this product available to buy? Is the firmware open
source?

> Tested by applying the same change to the v6.18.34 driver: the adapter
> is now probed without registering the ID via new_id, and only the CAN
> interface is bound, not the DFU interface. On the current development
> tree the change has been compile-tested only.
>
> The patch, this changelog and the test script were prepared with the
> help of an AI coding assistant (Claude, claude-opus-5-6).
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Noriaki Nakagawa <n.nakagawa@rt-net.jp>

Applied to linux-can.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--dcyrpjj5pkb2x32m
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCay0zAwAKCRDMOmT6rpmt
0hfRAQCR4V2p7fKpR/WjFErOu84eWhxHAAHlMpeH1IiZUtCHdAEA3ALz+4taAq68
T2schdfcIuBJZP6u9Da3SYio8eYBoQs=
=DXqD
-----END PGP SIGNATURE-----

--dcyrpjj5pkb2x32m--
