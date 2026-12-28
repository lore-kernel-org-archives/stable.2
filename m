Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463111;
	b=KCLd6f5PYejeQyFqAuzwOMfJRmpogWayAROFf+k63oh2MWyUcfzRw5s3oV8o6N1aBgvt
	 xQONjivZDmbKpe/mQPFY4/7iCUm+A/vK8H5/kM2Po0NLmqrR2XLVr3h33BKtmaS7h7yDV
	 lco8sdkzbYO/p1owuyWJ/1DrGYvfwpMeO0GpbJIlrPAYP4THxffTNsiq064ZFSFtKqFXo
	 II+hC2x747LipBa6gIgqIvIyAEL5J1Ja5xCrFSGSZ7V5sGgsG2iI6yPf2BLfFFksvBa6D
	 GAla4v5AeSzqwwY7uLQ9dtNBAZ6qpaHiHuU309wkbSC94/LtcSbkKM+lGGXkcRC8/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
	b=TyTXeMpcJJE8O4XMGBMZ2/98hFtVC/oFjZv1V+uB29fqtRfb2vHmuLg6iOOpWkjI+adr
	 V9qxjHYqFcAtev8byd0bIj/Tr9YWDxm9bpC0Qq3RgCTVSrDxfEqjvpjPhgRVF8YwmRM5R
	 1UF6Ds8DnCmd0euObkG2dCzEKK/uhFDEJocpNfr3T0qv/mmmrCZVVBY4PjeWOqE56cErf
	 Yf2CPo6Ao88gclFNvYKFQzDH4+PYNbnvlcO6x5MCH2s61vlJzve/LQuW9/qMt6oxA2QGd
	 oSQhpfuVCJXnQQxmjoEbp5/mDo0xJ6TyNfIrV6lVAV43AHUvEcAUK0ljFKQUI91LViQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kYdYyPfA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05874606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05874606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kYdYyPfA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso3070465f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798463109; x=1799067909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=kYdYyPfA5ZJ1ZjI5fGjEDw+ySdzhwklVIEhXflBS3Hq5TgetBQUyK/JCGz2zTzXvVS
         caMBzTLWVZjQKhP2G8xmVXURHdHkNkYseChGtTcyGx9ImYO3qeubQi865WK7d5is7GC7
         Tque6tj7YGwLv2LDS+DmKfTinrdFJGsRrBgHhMxcB4KMwPnTqAo1suus0W/6jgR+2109
         3+Ayowv46Nal6R1N/MMkNGVebUSjIhIqfjEZ/N7J6jPBII9mQOJ0dk0AhBZvJgDNNweH
         RN2fe7/dMYrXBv7tNfYGR7t8bjMOO7dqgbsl+C7g2t9mb3g6MhdEHqTn/+EhvUFsrdqE
         pYaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463109; x=1799067909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWQDy6J07Abr26epYbwBovN7wBlkVPEUZw7oeQFB6JY=;
        b=OySm2YJ2sgrCoH4m3eMIOoqdo8MFP0C8UnjQekZmXf1pEbC2zoXIN0N2VI6caGUEh0
         QUAFanJxXjjkXARayyx57pwVVs9C2meJrzMKnzuq0NbVHMcFttXFpTxXnON71DpB5Qde
         D/GF7sl7EVLcXc60hiHWhUkXiRBzuRUqu5h4hia+RRDnZ/aWhNyfVxkYce96Yg8tFIol
         GkQw9iyjMbY53cKKCUZ21or26jpD95ol8BEaRV9JT7RbJ9gCqi7j16o+67GTZufYilTo
         OezzL/tLVJXvTdsMOw5Zm3/Ye8vP+hmOJGY8rFk32uDXpBp/GMpX/k+GidPaRTpynfcE
         pDWQ==
X-Forwarded-Encrypted: i=1; AL+hErGnAL20OzQRlDj1HRY4+M2fH/9jbYz7uBza1MJSXKAROXagr1lAc47hbwLGmctXkclVnrxAXf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnjcyNQNoSip/8HXv8pTRWiUzjYm7H4zFCpiVz9+IISeu0DXna
	T9wuoOIP5AZNIpLpLkgblOqqSos9zC2S1vM7eT3XlK68bVuseeoOjDcFaIeq4hEHGU0=
X-Gm-Gg: AZFdTZfu9O5NL6pMkEkVqtnP28ZgrxVoS3mFcXZqXjJi2L6Uva0kjSMXNZTdHAw4K3a
	ztJF9DtUltrLFggV0TnuKFbe89anCsQHT1ycU1dAEPYKsr0AiU8JrLpwA/6SNt21ca2ZlP5234r
	VFTO+bOhGIUJMCvW7FCRfrrwqBtZAxZkx+ZEBpw0YRcypIDoUDEtSvaFfCQvv2pNXr1iydOdNFD
	aT77qLBzs2MBMti5Rt8jBiNK4tLA+uYtz7zm4ozyUxhS6op0GmSPmsV6h53X4Zs69OyAMHQYRE4
	gRlTyIb5pwL+WGcDnJ0NrWduetxERlLvVMXTzkf+WW5W9bQtgQZKu0tEEHYR1z4VtYKN1h6HLJT
	DH5PJmi57irvdJFXVOClspAaAl4T5EKWmT3djfZ+mN/PFQz+iqjxOWEITK6MYrZDdNdu1LZx8aB
	rsI/XEz/44Nwd++KX5/bGGIEcpGiDE3pH3c/FKL4HRkgxwTwoCVJL6xp6WDYGmeVlukt5X99h+Q
	G7z4OPxXjehhm4yDQx1x20U+PAzDxrmp/L2AGuVN3xS+Cr9MO+u8fqnFDxXSvm+kADkIEtu3r2n
	tBxHDYhSXUumxv6gKpcwT5sf9OphMDGD9yQZi1cHz7UV7zDk+ADarj8X
X-Received: by 2002:a05:6000:2109:b0:4f1:490f:d653 with SMTP id ffacd0b85a97d-4f1490fd7a1mr20379976f8f.12.1798463108738;
        Mon, 28 Dec 2026 05:05:08 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm34829351f8f.35.2026.12.28.05.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:05:07 -0800 (PST)
Date: Mon, 28 Dec 2026 14:05:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azJTnz5xJot0kk_C@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros>
 <azEZi38YEIVuAT5v@monoceros>
 <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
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
	protocol="application/pgp-signature"; boundary="gtmpciduthpzgdgi"
Content-Disposition: inline
In-Reply-To: <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>


--gtmpciduthpzgdgi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hallo Stefan,

On Sun, Dec 27, 2026 at 04:13:48PM +0100, Stefan Wahren wrote:
> > > While the documentation suggests this would work, it doesn't.
> > After some reports in this thread that os_check=3D0 help, I double chec=
ked,
> > and I still confirm I get
> >=20
> >   62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> >   62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2=
712
> >   62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> >   62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm=
,bcm2712
> >   62.52
> >   62.53 The installed operating system (OS) does not indicate support f=
or Raspberry Pi 5
> >   62.60 Update the OS or set os_check=3D0 in config.txt to skip this ch=
eck.
> So it seems your os_check entry in the config.txt seems to be ignored.
>=20
> Nevertheless there was a related issue [1], which has been fixed in the
> EEPROM bootloader. Could you please tell your firmware version?

rpi-eeprom-update tells:

   CURRENT: Fri 25 Sep 15:59:09 UTC 2026 (1790351949)
    LATEST: Wed  2 Dec 07:14:07 UTC 2026 (1796195647)

After updating to the December version os_check=3D0 started working.

Best regards
Uwe

--gtmpciduthpzgdgi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyXnsACgkQj4D7WH0S
/k72Fgf8Cl2n2CqUKeZwS17Ox9sdkZYvE08fZu60Eqw97UMuy8D46V1VN5wMcyI/
SPtMIsruehifOS09DZeEPBdI12poYdMFx8iXdOzXIZIch0ktIqD8eF8I/EtDGxj7
HZP0jYl2++3AkP3L8LZ8GmgUu13fLyZ0Yf4vS3rym6aLhnsOViqhAIDebLgZOBm4
q2c8nmB5WeYFFKmTiqkEORbIN6Ze1ZWnaVnDhl+jnZJReGeM3rBos05dB0DYly/8
0f6mu7Qm8cu7aawIvEW2RZp8dY1gfyFi1TxFuXtqWci7Ra/thJL1R+LRkTuZXMMY
YdLT7zs3TTOMoFBi3B6YBdwrYnQVNQ==
=Q5Be
-----END PGP SIGNATURE-----

--gtmpciduthpzgdgi--
