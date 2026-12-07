Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636392;
	b=Z3QGTodmpUS2Q0kQOkoSoMTt0CGvlURU03R9s3xxj+p73Na98POXq5lG2/5D2DTPsY7d
	 DFPYFcFnWZ2zAL9/MNkDKlNNl9I2J2Vmc3P4bP55rwCFdaRwnrODtu6lMJ3Ek/g4tWC8x
	 Vzl21vRLYdaK7AfzHVzD0RLtAbfkn6e5nAinOThqVgUPmrBZWUa+eW2QY5gFB3mAmpgJS
	 eFfNPwi7wJ7blgd2umfQuT7z9v3kMPIJmws9JUbVgU7gE+KLWHryhyezvsFfX6L/cJtLm
	 1pvv7ukY7n/TI04zh4pY1qk1JbUSsvqt77arV6IlDHzhyL6WnF44KTvjhc8WiWBorAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636392;
	h=Received:DKIM-Signature:Mime-Version:Content-Type:Date:Message-Id:
	 Subject:Cc:From:To:X-Mailer:References:In-Reply-To;
	bh=BOYf8EPITGpRmASQ5rOrhQRQegHjLaSZ3VC7h17zuEU=;
	b=j4fgVlERQtIaBQhHmlPZuRVzDrrmeey89TmimUhBrYoYILbGwYRt5zMn+1GaQ0Kouq6c
	 Ekdn3QQJ2ePNyDZEio4T9q/pknpkFlrob9fbRS1jR+uwPmsAbNXs7FvhaFiD5Q2rcwUyQ
	 awohirmEzJRKVIbSw/bVqjO9YEZwDxbi81SnA8h9Rb4GRXRAvhqGtDBEsfxVC1TSO9+Ua
	 LRq7z6sfbY+djLrBIXWU3F98r1A6FFf2bdWx1YBBwA9hIMw2Y6b/IuAStcz8yJW5FzJ63
	 gmqTsNclgXLbVFzQJUTO9STnHLDCeiFUkjXXCWfUU1tZW8TOIHvoGxK/jnqUPpNx3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hqs2tsKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C3982606A31D;
	Mon,  7 Dec 2026 09:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hqs2tsKr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C33FA1F0093B;
	Mon,  7 Dec 2026 09:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636392;
	bh=BOYf8EPITGpRmASQ5rOrhQRQegHjLaSZ3VC7h17zuEU=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=Hqs2tsKr1MgOXqcm8wNyLwVDVoUEl8JyJFkSCVRU6QG5O2wST+m+CVMQtvpZ+Uv2E
	 QOxbb4CmLV0nY22vi58uUTs3g0FYXgU0Eufu8LiXoFQIrk1Q3Zb/GKCiU0Hc+oneN/
	 dw9FZuwTtDmgYORK/Dri+sFMg0a7B+d5eboEEIuD1am1vqb06NQg4nZnmsl5r3Yl7T
	 g4d7Eb/8MhJ+t95qGSasm8W1331dTh31IxlapVDu9D6f0jxnsL4k39R9taOia0Y8rh
	 yjZXCpwcs9E1k/xyfonPoz6c4xJyCEsGObLaPVNVlbW5DsfNVyN2f6cUMOUZBr5R4W
	 8YG7x7ZYzKmbg==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=9f10c79e05bd5697d2f81bf1a38e0e1490932213bc4b3e032a6f9fb9d82a;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 10:39:48 +0100
Message-Id: <DNEEG2KEKJ1J.AYY9T3DWGAS5@kernel.org>
Subject: Re: [PATCH 07/10] gpio: regmap: Use resolved chip->ngpio for
 default ngpio_per_reg
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, <linux-gpio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, "Lee Jones"
 <lee@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-8-lee@kernel.org>
 <axKlwOydWaGoR5n4@ashevche-desk.local>
In-Reply-To: <axKlwOydWaGoR5n4@ashevche-desk.local>

--9f10c79e05bd5697d2f81bf1a38e0e1490932213bc4b3e032a6f9fb9d82a
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 12:36 PM CET, Andy Shevchenko wrote:
> On Thu, Dec 03, 2026 at 08:55:05PM +0000, Lee Jones wrote:
>> When a caller leaves config->ngpio as 0 so gpiochip_get_ngpios() reads
>> chip->ngpio from firmware and also leaves config->ngpio_per_reg as 0,
>> gpio_regmap_register() falls back to setting gpio->ngpio_per_reg from
>> config->ngpio (0) instead of chip->ngpio.  Subsequent calls to
>> gpio_regmap_simple_xlate() divide by zero.
>>=20
>> Use chip->ngpio as the default value for gpio->ngpio_per_reg.
>
> I believe Michael already addressed this in his series.

Yes, see:
https://lore.kernel.org/linux-gpio/20261127145232.814492-2-mwalle@kernel.or=
g/

-michael

--9f10c79e05bd5697d2f81bf1a38e0e1490932213bc4b3e032a6f9fb9d82a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZ+5BIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/j/dgGA4Ly4RxFLgEVsPyb74lu+h7LH+cgWGxxJ
GTouD34zhh4g0t5MfOW/wTl9s10/DspVAX4pqTCFmsBvKBgwOn4fAWtOF1J6cYIg
gjlHSfU6jCDNRtKMKCZ6OuOZBIxATYNY3ys=
=698p
-----END PGP SIGNATURE-----

--9f10c79e05bd5697d2f81bf1a38e0e1490932213bc4b3e032a6f9fb9d82a--
