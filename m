Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885564;
	b=bTtYibxzUm8jMW/UeJ7DMmn03K2ew6tnwu0Y03laNV++j6lsSeJLHzgTUQfxA2LA8xJK
	 15+W1AIW5sVGBQ/G1Re9y5dYcLjpKZ/QNjMo/JbsVxECbKBYOAh7fgWd50yMiX+mJblcp
	 2HpkCqhpNDFYoRJKV60fhzOKVLmJm+dMjY0CnrpC9FM4JN2sMtdsCr+T28j7yki/brsUM
	 EqT+BsCMrLrBFLrRaSXoBMplIySwhqUuRsKn123FhTPXFM3N+3TOeo1PGD/eXKid3ITNK
	 z3cMFCWVFHdK1M0a8H0CSetaC4z+cljkiF2IxTFfG8AquUBsAWT3mAwgwHzfYOs3KzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
	b=WVp32dFJSnXdofzNObCQIU0fGM+xlGvmfZGcGYfA9k5ak/FIVFktLReqPQFBUfwNo7qz
	 OpKNjM2oSqx/tLfJ0yOl8bhTK6hWrdednuqFFTsuxrGuXQPi6mRBI0T2x5oB+wc+Px+/e
	 bdgw+FO6rNs7gT6xn1JFKeDsT2WgubRY/JVRMA5ggD3TbRI0a+W4dLH4ducEVuKEf1+yq
	 r1K/ZZ2IJBbmCyHpx4hV55d15VIPrtcq4hmemDe3Ssm8Q/HubQKeQmhv07VNBaNxFEL9j
	 B/I5ftlMofMMugTbc19YS/5XTjymXCGNA+fMhAqJCO1A0cMq25ce/a9C37rHs1J4Qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LYY7ZJUt;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE76606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LYY7ZJUt
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2f59de176so272167b3a.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 22:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796885564; x=1797490364; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=LYY7ZJUt7GZ/2idWMl/rNOTDakl87L2Vz0E2bMl5vpO1jxuBxVjTECrlFlYWYKhJrk
         pIyKi6lnRZa2/6ogrA39uZ6aRyREI+L2HE6c93JiED7BN69Ip0No+DnxQuzJ1GzT7Sk8
         iMyhA/Gy3GSyUI++4fmegJSjyrlNB7aWFcnSHOMldwcuCg070oNlCtHBX81ISS0rffj5
         xGGblHKoVBFgwAkFAwBW5HFqGpUzSEKAVTKp26pVWM1AlGmwyu+XaNAPvEb6V84o/Yvt
         b+YNl0NeN1QmEkoyyt6G8rW1RZMdOFHXQZGrBqjIZmMdzOJClJPfRm7tQ9fu9fSnDcx0
         wXOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885564; x=1797490364;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAdK/PUQyATD8rzDjrg9EakcDD8rJpqmzST3/zKiF9w=;
        b=OFHl1WA8RnnK1l5H4jh8qpEL2ZPxGJofrCUH6kCIakfINJe3ZdBrywch1uGFHeOHU4
         nuDZ+5uRUFaS6GMpkTcFQ7rxlCPUTOyNrnJ8DG9FWyfPVyzE7MjTr1Z45PoD15AHGYPh
         DHrvpdIJ1bwKIU2ygbTcJTVN4BLPMwl7Ssp/ATiC6Jn3YxZe9NprWOQuYTr0FlEGSfd5
         34l03v1QRRg7l+slNLA3wPFqI1L+PA6THm1EsxNr9N5YndFboF4otrpHMKSG8KpKFO7c
         YzJqTsWSop+IfXsih4LV/cSFihN5IBwELRlFWlF4ZB6n5fCJUhLOB0o55j/dzon3phj/
         ffLQ==
X-Forwarded-Encrypted: i=1; AL+hErGn1KftBlPFOkxm8cLxv1UU2sG1DWFHYVRDS6YpU8Jyfno+YQt3eYgQKt+HDLQhDq9imvYggFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVY6OCs4AGPf29S6B3Or43ofC8QgwraUoPJUBv3rl/NaQGud6P
	mA/jvMPdGBag6Wmh7kkscA7k4/45VXXgTulT6xi8TL1JGiMslPZ9r1J5eFUDMZNksg==
X-Gm-Gg: AZFdTZfT/PdGuKOjzs8zzUAGGKecnfYeNVSXVZXjue+XAQ56MH7jiQBFG+hBYZq2ONL
	WhkLuNrA6aA+cQsNvuK8VJsK5wQXNEy1M0ec3iegdUxuDId/n3G66nbxEq40HdAe+1Z4xltU3nK
	t/b+5MBE+QGUMPi6qJij5/C4MbeqbTZ835W4eaQ2I9JKXY58mO7PxL1kly5m9jYjoW2cazKI3ht
	Wio13sCYTxkgPydC3LvRjHP7QdnUaO1Z6gyIZWOtZJ5uoEKkrvY5kNKDgMLZ1DUoeaJc5/dSEiA
	nVBgZY7QMQ04udXmRxlmfAxJ9EL7tZqW1rlZTuaVYTbktbG3ODhxdjlK+bSvx0fGRoDkrOCzeC6
	Fr5gBIDYPz5VB4DerzBWrEIaHhQA9X5YEKfgrCuqZDA/r3hVGZ7Au1WloMp6zhg56HWZAMX6Jti
	LqyaYgZQckmy4bBnwsR6/zeB8Abj+IyxEUXMEK7aTw6UCJqAoJCCeE7PP6uZu46Tr6SCKF1SlzL
	ASvFVGQm0hg0k1aV1VGbXibMo5Cs5PyZ+rln5+EjEHZJs8FFKsPpS5sJ0G1uWhBYQUwe8WQ8ptI
	uqCDrboaXugvX328Ab5I7jOLzAipBYkd/DYytVypRW7eZlkgHF+6IfgY5Zk2n227GXrwlbF5SSl
	pfa/pFLVS2hCApw1PWB3JCpQfdNTUfEDNOtGMCgG8NP4BQWQj1JvWh4eLrvSza/FSYPk5texz/o
	hjfpRfVm6zCl79r2qqoqhUs5XCzPSb96QO
X-Received: by 2002:a17:90b:578f:b0:3b8:6e3f:5911 with SMTP id 98e67ed59e1d1-3b86f3613demr5000813a91.10.1796885563211;
        Wed, 09 Dec 2026 22:52:43 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f92d856sm1231153a91.3.2026.12.09.22.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:52:42 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Wed, 9 Dec 2026 22:52:39 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, shivakumarmar@google.com,
	bleung@chromium.org, bleung@kernel.org
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <axpMDSb2Ss80H1EF@google.com>
References: <20261210064517.2061918-1-shivakumarmar@chromium.org>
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
	protocol="application/pgp-signature"; boundary="MZTgNvYIloSxBjVp"
Content-Disposition: inline
In-Reply-To: <20261210064517.2061918-1-shivakumarmar@chromium.org>

--MZTgNvYIloSxBjVp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Shiva kumar Martalu Gachanti,

Thanks for your hard work on this!

On Thu, Dec 10, 2026 at 06:45:17AM +0000, Shiva kumar Martalu Gachanti wrot=
e:
> When the EC negotiates with docks that trigger repeated VCONN swaps
> (such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
> Currently, cros_ec_typec registers the cable sysfs object early with
> blank (0x0) identity VDOs and marks sop_prime_disc_done =3D true.
> Subsequent SOP' discovery notifications are then ignored, leaving the
> cable identity VDOs blank and core cable descriptor properties (active,
> pd_revision, and plug type) stale.
>=20
> On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
> e-marked cable, this blank cable identity causes userspace (typecd) to
> reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
> typec_cable_set_identity() is insufficient because the cable's active
> state, pd_revision, plug_type, and plug alternate modes are all set
> during registration and must be updated cleanly as well.
>=20
> Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
> to re-evaluate SOP' discovery when a placeholder cable with zero
> id_header is present:
> 1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
>    registered cable still has a zero id_header.
> 2. Keep the existing placeholder cable if valid identity VDOs are still
>    unavailable on a subsequent check.
> 3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
>    (along with its plug and altmodes) via cros_typec_remove_cable()
>    before parsing the new identity and re-registering the cable cleanly.
>=20
> Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

Tested-by: Benson Leung <bleung@chromium.org>
Reviewed-by: Benson Leung <bleung@chromium.org>

Thanks!
Benson=20

--MZTgNvYIloSxBjVp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxpMNwAKCRBzbaomhzOw
woSJAP9ND2GiM57pNFSbbDK1qER/Y/ElmX0AazzmGBIOznWvEQEAwGQ20ytDjHvW
OP7G0Lw64uQ6MQS9Az39sb8v4zMYjAM=
=tmdv
-----END PGP SIGNATURE-----

--MZTgNvYIloSxBjVp--
