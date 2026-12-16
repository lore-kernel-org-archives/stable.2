Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439033;
	b=QfC9ei9HRdcEyUev/VXoiieIbhNenGc2H4mbm7/QihdjXZLy/yhvb8624niMk+GVDvIW
	 aaXV/63CKQJIt5Qx3Si2zrnp9nMIATprZbshCJSK+egzr48rUHKIwru5Ze5u+QUZUAswn
	 PdsGFz4gShCTyzo7kOw1DEJqgP+ViEhF6MPGMYo0S1bt0RfyDKVd8Qu7svkIui5sDNgIr
	 7AnMSXNVKhIIpEwPApGUJOa2+ZM1EoIe0dprUNdV0Xb+7GTUa0vUAvkAaygV57qaREHY5
	 p1v4KdQ2EN9t5pQIG/3c2Qa4Vcd0x7NIrW7uZXbeguWV9XLTw40GYXazSX1TuuNFHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
	b=bIuUIiAqxJdpgyYUDM6ynPR9D4MkT024OW+bAd7lyV5xH2N7vi8xnGy5YGxXVEEyjM0d
	 MN314vddRCWGhdhJvGGRRV1svYdntK12Iq/9hQap9dYOpDyTqK+MLqjy1Q/AQxiGGaRNQ
	 v0ivwk3VcnBcevaJOTGx6K4mybfrpregf7M7IN/COSayNOYyk2WNwI1O9FAuoysBq3O0L
	 DiFSe7Tn89+hjBK6wW1nJaQtMbDZQV1QamWXAuPRv5EC72nVc4i4lU+cbol1uYk7jWOxl
	 vzgtmBrB3ePJKTyD4yeVDOFwaw5iSoBlkv+jqXyM9ZtKJJReVm87sQPzjS9WvOqKt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E+sKf8wm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B64A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B64A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E+sKf8wm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19478305e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797439031; x=1798043831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
        b=E+sKf8wmmypgQU5kFx0KfAV0kc+27zf7G4IPRkUYyIDTCctkdmRnLz1/UJ0m/tV+gS
         CMV8ldXsA4+tFPsHnJh1EyP+TtdgfxHibFnaZMyeaNRQ85WY/tk7YpC6Vtrw8JcBUIrj
         JX28sWWhT1azMT3hZF3oT1zHjE9KexzAtHaL5kwON8Boeii6dSzWvJMSsGqVhrJoq+oV
         BKRuv4eIePU+tmLSHXbA+PD5TlBBMLMuirVKhwXuhnblbkJuEi1tsL30kD4GOINCyPts
         D3N975qbxJ9fy8el2O9EKFubNyNnkIresaKghbzUHiTQNgMVNH3dpPri5eygKAR0/cYj
         80SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439031; x=1798043831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7KNmMY//w/gOOQy51hDMSRglU/jyqz8aONJmRqqCl8A=;
        b=G4TIC3cMJJYANj0JGoYmCEMK+BZ0HiBaRkc+xBz9CmF5nUE/G4ysfjxbvD6R8KVG3U
         i6BDVPddQGDWSjkptMwm9f/NyATNbkVegknkGsf99AcEUvwY4VFH+O8vCkgYtt9uJ/Zu
         ln528ZSEsrbay5nCPfKVNg19ndF17BhAop4fSP5iQicGZ49GZVBzNLguIDNhuY2YNnlD
         i2APVGP5fu3cIeSDct5nQ4lky3oDsbL44HhleqqpkB9nwY+jiPrG1Ci9cwpqJdfAe1r4
         lx2I5bXd4e7bjH4jbVzQT7nwrRdctJxJ/iwffI8flC6aj7N5ctlzBZ2z8oRtAVfBqB1l
         2sHQ==
X-Forwarded-Encrypted: i=1; AL+hErHxD1g1a6NQIvnVANy27Jh4eeXQjUe6fp3IQEOjcL9x8Z+lWl6T+4KJUl20l40qSnCnzbvVA+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSJUnXat/lWkBbc8KTMpF5j6dyCoxLWRENTR6XE5qrOEsByZDm
	LCCLII90MOnfqHECKnUZP1kTctWpwJKLeSyhMHTK2UbWKwm4Iz6YLkIv9zKXbJhUWbw=
X-Gm-Gg: AZFdTZf/Bkoe77DLPMiWn4O6ybMnthM/PCKkQIB9kCAj58Fx4+C/afR93mooRjCerRx
	Xtj4CW0yX3KS+1ewwJjY9UGt1TfpvLA20qTFjetrpWl9xO93/jQ/+pR3wuhegdLanvLt3eMd3ae
	f+nDZ6Suq/KSD9R0iN2Z4eSLr86XfTEBOe2cdu/1IB+jAEA4V0yxr+XwS9MCKaYU6Tci1n470Yo
	IKaNxlRwb4aeQ6XTeLTDoGtSSDGxELnTTpmWb/HdCajysM2PkcHF8lc5YppgdAaC8V0QzR/RrlP
	jIFAZnzugT6HiUpfcCJBpiUV0yxygW0tcaUGhCEgApdiq825Ns+jRVnDHoSk1HFWF01ZKRzm0CL
	n2PRuyPOPgoXrG987Bp39Zf9WtqMDn7/M7hTuvjz0vmGvq+bxWXdZUvplVOXzd1hqigJed55DL4
	L+9g8igvre9ZyTjxvvTI8tB7TlBzdPh5VjeOpOEmjGq0YwuaCzgN/wdPx89n9IVwh5Wzb4z8PpW
	RrXPVK07zSOLdahfzA9IWGjEaR3BYBRDvHiR4QvM2TchHxMEH2thqEC+tVskCi1c4ac60maUxdd
	LhnwdBsFK3yjhGSdrIDIfmqc0EIeRO/pMFAuAyaw7JfjClOAvGKAlh8aUYuEmXjdZ0uSpf+/edk
	UJWCXVf9E4kc4ll4YkgNj++Db93lK4BHM9aIL
X-Received: by 2002:a05:600c:8b6f:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd936c3df2mr54149525e9.21.1797439030869;
        Wed, 16 Dec 2026 08:37:10 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm150725045e9.14.2026.12.16.08.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:37:10 -0800 (PST)
Date: Wed, 16 Dec 2026 17:37:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, 
	stable@vger.kernel.org
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
Message-ID: <ayK8LbOAl1av_eJd@monoceros>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="dkmkw4houm7n2pa3"
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-3-dd1090dfb875@pengutronix.de>


--dkmkw4houm7n2pa3
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 3/3] siox: siox_master_unregister(): fix potential
 polling thread leak on master unregister
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 05:54:55PM +0100, Marc Kleine-Budde wrote:
> From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
>=20
> siox_master_unregister() stops transfers but leaves the polling thread
> running. The thread retains its reference to the master and prevents
> the master from being released.
>=20
> Stop the thread after dropping the master lock, which the thread also
> takes, and before dropping the registration reference.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: bbecb07fa0af ("siox: new driver framework for eckelmann SIOX")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> ---
>  drivers/siox/siox-core.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/siox/siox-core.c b/drivers/siox/siox-core.c
> index bd50ee9bfce9..f9f677711761 100644
> --- a/drivers/siox/siox-core.c
> +++ b/drivers/siox/siox-core.c
> @@ -799,6 +799,7 @@ void siox_master_unregister(struct siox_master *smast=
er)
> =20
>  	siox_master_unlock(smaster);
> =20
> +	kthread_stop(smaster->poll_thread);
>  	put_device(&smaster->dev);
>  }
>  EXPORT_SYMBOL_GPL(siox_master_unregister);

Intuitively I would have done that while still holding the lock, not
sure it matters though.

Best regards
Uwe

--dkmkw4houm7n2pa3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsivjEACgkQj4D7WH0S
/k6oPwf/d9TDdLsNw3xchwfKRT8VueEmyhOWbBKUT2H7NEjAv03PQE/z6McWp959
Dvyq2wmrUWcsci6yIHUNPY5x6Pp7TcRSX6YGZxRKk6xKD1ogTkVCEJy0UF+uQ7ML
tQ+OQeYUfaGsh3TPy9jA9F48jVLSEh0e9s/Ln+SF3gRKcG87stYsBfoaMB2dwsOv
IPCzwp7sAIqNgJsn4YAZ/5LO4hln8shkqRdURNSEFGwJMfEk8fjWDcfgq+7WRbWB
/T7C58NJoGsQ+WITzZTXJ09pGePE0rKQoPkNaievlbifh0nZjWTXNonQcls2UNLh
etZUgMET+j2+B0KmpMiH0vTtPwSJlg==
=GLmW
-----END PGP SIGNATURE-----

--dkmkw4houm7n2pa3--
