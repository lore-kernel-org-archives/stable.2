Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126760;
	b=Udyp2i1bRaUijf/eXo3JglOLuexEJrHP4ksR//j/VA71aXlVRTz6OgtHysb82simgrKe
	 Q1O2Ukjp2BLlDC8tY/wDQhQiZX/8d5EMnoUiSNphs67d0+0/Rb3UFc5zh8M15KyOlOqmK
	 NNmLJJ9Z4aOsQAyFlpW8Mn0ZUbBzPZ50PO3DwR0v19TrEk3xehD7vPPrPAx/Z9gws6Wyr
	 bgs0X59zpeCBhCh0qpID8XogDL41iOWS1O6l91E1U9uC4mg8aLyZPFt+/KfZ6TRwQ4UXO
	 DZVyNYaW8ltqocO3hA1LPxaeAYWVoKp8ov5aFaxmxHQUrFSFETPjHVoatzpHUIhZQOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126760;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wDxsuBQFLNdTiORxcyl0u9sAM4QkCJv/9f9TH+3cb/k=;
	b=Z/Nlqm2/BgTznvdzVylzjivvTO3hzj/hgnOpv3CZvfrVieda+GTS0+lUMFp4xtlfC9gD
	 MMDG/VdI/M7qvSP4dc8jxFZpz793JhgiRNLNObX/eI2qpTeTfsFVT0w5Gt/sDFTPhA03l
	 5/VrYBIEvYmlujnhGQQDAk00L/ufpqhTLUk8Wn6iqoEobotb8WQriGDIfOWjfvHzrfadM
	 IKYD0atA42bsXOTIZbeP6+VwMYBs5m7hJGoKhgOuW+O04AJBTKV9ikfH2UumDm4x4KMWe
	 yzdRGjq6Nzy5iiOg7ZrcQc5JhXu9lZM6BQQYfZ6cRnL8b9hpEhlRRLG0lPPN6vEbQIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KvrMM9g2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C243C606A320;
	Tue,  1 Dec 2026 12:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C243C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KvrMM9g2
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 286F4205AD1;
	Tue, 01 Dec 2026 13:05:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126752;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wDxsuBQFLNdTiORxcyl0u9sAM4QkCJv/9f9TH+3cb/k=;
	b=KvrMM9g2gVnb3TYRHmzu77I+rBgDR4Lka5Rkwp0azqIs2cPV/3itkiXIVdrX923/yc1nLJ
	mqbeyxP6ar+TaaEV6wjxa8fidgzDVYNiEZLUmrkPhFT4PwdglmshKKEt906eOderyOo8sY
	N9/Q9f6YvgPcUZLxvjkydhCKZzvUVQJBJEQzie5RJlEBieg8217mCrmW/MMUFBjrfcT641
	ZpWLfkvaYRgT04bzd/xtZRfudhsq8C5TztnFBT19Wh3InkefOgwhxfWsrCdYT6ZROr17wc
	bLzCRI5OiuJpsxcORC2XqPfqyAj8jrWmcmgPYULiXLWIgmLD+qjw9OayCCpjaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126752;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wDxsuBQFLNdTiORxcyl0u9sAM4QkCJv/9f9TH+3cb/k=;
	b=LTKuDYg2mktentub0y9pRR13HBVCMYtWUppaFHBnKfXjX2ix9mVImIY9wCK7CiDQOLBg+u
	beo7vb2qgnFoP+OsufV1rxJYSgmc3Ajgi3yS2aGpMVxDF024P+w56Coxj8mVqTzPJ+kF98
	Z7yQSGHHT5N1PlpF7Q2S4zek8j6/W8MBfkE5JNo0/6y8jxtVlIn77VpJ8Bcq/fhkkSN5ZI
	842TH3ppL04mieJKJuyn0JiYuixOO9AFKxinPCpOcDQXyNhMpCWmWiDDKSsHVlD5faB+v4
	1hs2BUQ2vIO//aBvImJwB1unez99VN7rNVd0L2pnfvSyBruD2EFgob8X54mm+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126752; a=rsa-sha256;
	cv=none;
	b=T1kGqNp2V70uJxU8yUL9NYm5L3hnjAHYpKEK1H25/Me6BJg9to3XbFeQom6/IfFQYYqXEh
	UWbx78OevABkEbtL7sirO76PyMvbYeXJEJQ49eZY5/VZfth68Fzgm2l2vzlrj3EMV4F6Ts
	P9Cn6C2Bvl3ULVYPitdMmwv3AnX3ri1Xo4j3VbfMw2fVfa06cAGBlW3tpljgvK5GjToPsf
	ygW61CkS6fl8zyArIgGCJhlrm6MpJoH5W4A6PPYQjKo9RlE7+ijnmcF4Q1LViuHJi0nkp8
	NsCvwevYD3qWzS7yeCf4RLH0zr3jPhq92FneaEiDtQmEIyxQ94nf9FmRdlI7SQ==
Date: Tue, 1 Dec 2026 13:05:51 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, pfink@christ-es.de, eric@evenchick.com, 
	max@schneidersoft.net, wg@grandegger.com, kernel@pengutronix.de, 
	linux-can@vger.kernel.org, stable@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH can-next v10 02/14] can: gs_usb:
 gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation
 fails
Message-ID: <20261201-adamant-nickel-snail-f5120a-mkl@pengutronix.de>
References: <20261122-gs_usb-fixes-v10-2-7c165c35d04a@pengutronix.de>
 <179551265385.3131.15670583860360674202@kernel.org>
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
	protocol="application/pgp-signature"; boundary="4kc22lyigy7z7iku"
Content-Disposition: inline
In-Reply-To: <179551265385.3131.15670583860360674202@kernel.org>


--4kc22lyigy7z7iku
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v10 02/14] can: gs_usb:
 gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation
 fails
MIME-Version: 1.0

On 24.11.2026 09:30:53, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] In gs_usb_receive_bulk_callback()
>   (drivers/net/can/usb/gs_usb.c), the CAN-CC RX branch now handles an=E2=
=80=A6

Will fix!

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--4kc22lyigy7z7iku
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw64HQAKCRDMOmT6rpmt
0vorAQC/Y0Qa9g1yMn5bRXH4EaF3oUHfJzdPQ/FF/avEHO5vkQEAzGFhuXgwHqmV
Y3iuX9BIL9ux/kvqYkJyH/jLUFs75w0=
=Z0kr
-----END PGP SIGNATURE-----

--4kc22lyigy7z7iku--
