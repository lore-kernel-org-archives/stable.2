Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438464;
	b=pgmkx2+NCSlk36uLz/q+Olh2HozSYlLxj23n+Qix7saZnkXDTNMX6pM900PhRJsQFn3H
	 FsOqTkr5bv5lm48yil9eOOa6evqMOPOihBCye7Ppcy59IJ77YjLb+dD8FAlillwFxRdor
	 5iJKbxecpZ8jBmGnLDJwjB/WL4QNJq7sdkJVd7nfGnQUTb25R+xTHpGeo+ahK42ba+Z1Z
	 5JombPrr92d3zDzeF+Nj5tdsK2+6YSa52CXF0vWWT+ZK57E8bJu3y/OSfXUDaeVPCzxzs
	 L8gAeXWVRe1r2sxaeVW7/SSRBfj0VHpkyWR98hXaGaV3NxKdPHlA9UyZHAm3SdL0vlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
	b=bzYpE7B7d7o7GVok9u/aPH2SFSZ103zY+sPKvjVXillf83DImSakWTUp3sJyWQfDELFQ
	 tIjG9/AA6NddUGk/8AccH+tqZ+ajlDpvvb65T2E5IVBzVE7wViT84ILLrXINlDpIdcUM7
	 s6fN6BI647fdyuaZaDywRo5lkjGoiMJHJvK7rH9Ajf2ftMloHkbeIRPtbK0rRc2LBj+Qm
	 1th9ABKRZiXnhVMfunYKTMLNDduvuQ9bpDYvDSNxV+KuAyDjdD0ZqcpKVxDmu7PqWD7OC
	 ETOCF6CfnEk3rlUnjGS5SbN1W0XDZ7ppOQVxCSyYPmUaWY4J1vAdc/a+XflUV42Nfow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XLDlir00;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305AA606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XLDlir00
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso1148433a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797438461; x=1798043261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
        b=XLDlir00XMX4Y09LmTQp9g8WK+Iuji2tDsuaTS7+3QrzafENg0mmQk4yuJp//O5EPe
         W0cR60MP+m5kCATA8PQL6yiYwWawOlL24f3jBstod7x9P6xWBTioamSmkZsJUZDV1w6K
         XbNM4bKR+Zt4HmWdVEz9B7BckFRWcVlXeku7WgtqfmBNXtrbPO/4/8UHAteZGlY/tUOj
         WkFrUyyoMJnSS/sPlQxUsMXRdyjZ8HglAabSNurzWeSl33W5+knDvcQl/mlntuGFWRxI
         rjdxghIsceGPvUWMYNx1f6P5J0Quv0aXSGF81GW/sQV31NFnQfpK7xVdLcSPjlqO+V7h
         lw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438461; x=1798043261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLyoLzaEQUWHL7zirYeo28IxjvuLHgnd1+mtMlNwaDU=;
        b=U3rVwEHxD2iDXUrggxyQZ3WdIhMw+tziLCSbezgSxdDIZzL/lUj6necztDK2xLSVZ9
         qID1c6OZoiAwAur/ZfwCDzAFLjCZRAntnHUkJkoeMQb4QH9eHat7bfRz4x9R9kAsVLIX
         j7JyuHRmWb2qSugXrFKWEy7nf8tyfZkzMX2vE4VPqk2ej0HZ+/yauUPv2NHE6zrQA92z
         mNdMdBZtHWGxzWJtQ+MaxXiPMBIUh55jXK5znCWMvaMgZq2zcQ+TB6PErlJlpSLgFf2M
         S1ERkp21nRTQvFoBSqI1hZU1Tv0f6AIHsSLuoZBKGKv+Ip397+nWgS0RxChmKIkljXzd
         aWvQ==
X-Forwarded-Encrypted: i=1; AL+hErEZvfYtjNM49xEcfZ+a/Hf0HfBFJfFeCbeAhqtD+HSrhpaGOnffCClPrzwXdAoUgm11yGxShAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRTLq7HuQrPpJiN/fklH2/MdK1k4DnVi52Mqf0R8ij09J0w1Ve
	IoAX0AvtmiLzgyjntXpkHjpU8apcrKtjvgpgE3gPBmHHq5Ut5ikjoj73UJDyvpa0p2Q=
X-Gm-Gg: AZFdTZcwYv2Sgh+HCqDb0S8AVWxLMXEUwVVo/FPKTFc92c3jKYCSlGkwT9MNt01RlVL
	/a4pDpbGH8aDYfmBxCEj0mZOOTUyC/araqEFp0FEDwemkcR9+Y0GWxSTebsq7P8OxVT8yMjJOlh
	NEiBuLYlBm6Z9KQQ68s1iCsFg0vVQT3EicsjsM3N/LnmgNRJnwZqQD14TIVJxwQrRB7EQBTTfZC
	f4tqTnTl1vMD8Hz7h5K/X4zXpqOwJwPm7Rf31WOua/SersUmjkJdP2hJCnEonJ9hSVawjBFKPdG
	7Cp0BpUvbNQjlmLtfivJJqWNGa+Awjqb6p4aS6swDw58mRGLcX/JbbhU6/oTq19gaag/uRqZy1D
	L0SgjlzvEz2tgQC2jijspB4g1Cvu9XrCcbY3zyuFbruOUPJLzfpsHxxzOZ/no2iykJ1pmZ7BRy1
	tHEpw1bpW9paL+47ur9aPi/xAjnUSO7N7hx2LEaKySljclW18C7BrAQ+6OjDD2nE/1UEUqniNXc
	+lmH6lE50jeS1gOoKjdbrJXDtFoDes/oM0zz2l3tUAQCNKTv4AfrZRm7u2HJPjpfytGa5pNYQIG
	vv9Vbl/GYyZw3OAYF79hZrGFES+H8cq/3fHo92HXKRYj8vqxMGs3LxmlPspxW8uoyjWb8e2rFfG
	kTN3bkPUBSz7Dn/2w2mL9X54MqYajwUX3GJ6z
X-Received: by 2002:a05:6402:46dc:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6c960b5b1a5mr1524818a12.14.1797438461501;
        Wed, 16 Dec 2026 08:27:41 -0800 (PST)
Received: from localhost (p200300f65f125a08b6cce7510b401125.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:b6cc:e751:b40:1125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm6342174f8f.37.2026.12.16.08.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:27:40 -0800 (PST)
Date: Wed, 16 Dec 2026 17:27:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Thorsten Scherer <t.scherer@eckelmann.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Gavin Schenk <g.schenk@eckelmann.de>, kernel@pengutronix.de, 
	linux-kernel@vger.kernel.org, Guangshuo Li <lgs201920130244@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH next 1/3] siox: siox_master_register(): fix master memory
 leak on registration failure
Message-ID: <ayK734_kgokU1XRG@monoceros>
References: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
 <20261215-b4-siox-fixes-v1-1-dd1090dfb875@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="bdpliu2o7wai3cee"
Content-Disposition: inline
In-Reply-To: <20261215-b4-siox-fixes-v1-1-dd1090dfb875@pengutronix.de>


--bdpliu2o7wai3cee
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH next 1/3] siox: siox_master_register(): fix master memory
 leak on registration failure
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 05:54:53PM +0100, Marc Kleine-Budde wrote:
> From: Guangshuo Li <lgs201920130244@gmail.com>
>=20
> siox_master_register() takes an additional reference on the master
> device with get_device() so that the SIOX core owns a reference until
> siox_master_unregister() is called.
>=20
> If kthread_run() fails, siox_master_register() returns without dropping
> this reference. Similarly, if device_add() fails, the poll thread is
> stopped but the reference acquired by siox_master_register() is not
> released.
>=20
> For devm-allocated masters, the devres cleanup only drops the original
> allocation reference. The additional registration reference therefore
> remains held, preventing siox_master_release() from being called and
> leaking the siox_master allocation.
>=20
> Drop the reference acquired by siox_master_register() on both failure
> paths. On device_add() failure, kthread_stop() first lets the poll thread
> drop its own reference before the registration reference is released.
>=20
> The issue was identified by a static analysis tool I developed and
> confirmed by manual review.
>=20
> Fixes: 2c12932b8e65 ("siox: Don't pass the reference on a master in siox_=
master_register()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
> Reviewed-by: Marc Kleine-Budde <mkl@pengutronix.de>
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

Reviewed-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Best regards
Uwe

--bdpliu2o7wai3cee
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiu/gACgkQj4D7WH0S
/k4R+wf9FcfR8DzdzZe471fs08vnQMVWrlCJUuxpXsBgjkaST9oh6UzZZ+LwqSYY
PfS/zJ5oqHQLodGxWcfAJQBz7wZQp1ZgGfVgevT9D0xrER9O3wWv3FvBa9WD8gSF
AQZRVsx6BdvN2cvNwyVI4093WvTH27ejbHm3wnolZqVV2Osf7gHkFphYt9MfGgrs
ABp8WDQU2XZwYj7PHoC+Unm4ktzIyPkp5M/HwzBIlVFScgpc8919U9UJxc0K8pAB
Z8XOBVbXsyc/vd18zkKj50FlwDyhCbdApvD2vtaWuLIn25QTj9rW5rbFkw92ota2
1YNkdpPlOrIE3JgT5fvisnCC2JRpkg==
=3fzz
-----END PGP SIGNATURE-----

--bdpliu2o7wai3cee--
