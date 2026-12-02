Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211663;
	b=Ct1BEZXToeuHYWt9KoTgPOYrkpWkVt9LuRzo2FoZl5BHdzc4fLqI5xfXVSassuIubUmf
	 37YYCV3ZGiM9wPDCWQ48/xmGUGFKibc0JG0AOnzHESJ+piRaulZ2Eoa/nFd2d9p4+JtOG
	 MukEUxcTKZQATEy977gM47Sk70TREcT+cqd/BBPxq6E4TYNUQN1YwYitBTxRudLX7kSfr
	 8BVl/TqsYFrMwk50kAXb+RHPmtmoACYUu6t3z9LGsyszOULXECkHAW2FzEPlskjUNRFZ+
	 eZzZhBj1V65TlvXt/cbvrDdXcaKjCihhUEQffpmirSbFqVS2u5xS2Eq2Xj95PgyGaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-PGP-Key;
	bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
	b=L3mhCYaE3jEobJv8z/XkdksAHgu1UJ0TWqGsMD1k920RjCaIqW3TBt0x0wHu6tWMaBFs
	 mw21J9It0BF3LOg82W0nFwnaCOUxBgomgt2f3MddzvAt8oWnkBGm7Ytq7J4Sr1zNo2W57
	 UTnBbY8LURUN5gBC3tdUTVI8hHP2Igyj8N1l4o0rLh8rSzOle+TjkjhNPt/u8gpVZYmP2
	 +tTyqcMSR9ACW1p5/HSNZQNE/xR5A4zS6rQ52elh30liMXhyiYDfcwwJkEFTQYMJJaZit
	 6cHXb7FMuxkMqYOmsGXeWoEGtUepzaArYFnLgGBnA6nu0MWg8Go6LwIpTC370KgdATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447A5606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447A5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4CfQvWz
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ccca948203aso8947800a12.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211662; x=1796816462; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=Y4CfQvWzguYi/FjmQ1Zi6WQCnj5nLc5Y80SJ58HsUPiGdVJLb8m3SxRUrkyoYBOPyU
         YujPvj3xnrAjyndl58VdsaWwKxeDj/d1s7F/7028Td2nDymXBzmCQbuelrhtCGVaCzsl
         pgPTY1IDn6o7x9c/g0yWEFOi9OY4N/c7ZjjvDA2LNzEqESbebzX5i0lV2K9BUkfPQACK
         tuMb2IPxZ277JzzhD9ErKGEcB4+lVbb6ewWw0nqjywa2ijD+uIj9sEXT9dR1V9NgpsFY
         pEhIKnbXpvyrqgD/wx09X82uiJ2uMAAL5CtCqI6+HAgHCX2VSVgLdRGKX7YVxwpa0s6R
         DECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211662; x=1796816462;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dUkByFxYNi5rAIhZIcFjRiGIWXtp2onrsAQb/l/xaAs=;
        b=Y+8tHcAMDQ/MeQgK2BdZ+NB1A9QxpF8CAhaEVfHEYbsEFqUrocv9j3bbBl2M90hAKT
         bYSPFoqecPRfr4v1cEqkmoGdwoZorXhedIo2TN+m1NdiK+/I+GjOCkEF3FreunJ1kqWO
         fO6RHhSbyDbPOJKnHqU4g7Jz833k6NemJsuVB+ojRR4OJJ8ayP/3U2zys/FI2d8bSS9E
         2ogN+8N/TrXp+gymdgT0EHhhbPL1ElO8R+J4YGHGGcO+I6QjegrvGjmWout9d1G/+XAV
         WtcwG0Q7BfdJDhfUylPUATiYd3jp2dHUBLlVFDiyrpMhs3sPtCjjKiUcDd8FMEiGnbWA
         xcCw==
X-Forwarded-Encrypted: i=1; AL+hErG0Z9P1MVYYUBrW/we7MLjlUWJkcmD+D/n4qZKzqWlxPMfJ0bmVF8+n12+V34Nd7Q42ClDiUpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DKmQEkz+bbNgGs5sErYzqbITnEn7U5jQ3T1KP1LoaXgCKh476
	eUYo9GH62vj/lU2dEaj5bBIzW/e8e2tvtvLwGg7wLKZgyrm93PI9sP30
X-Gm-Gg: AZFdTZdZIcpHJx41Ju85RMh8I3a4GLUnDiqfjBRWOOmjGxaY9xZzxj7IQb9vDrzGyh6
	A2VxNf2nER5SmHDIAdQz7ia1jQDNe/THjXHXh5EkHlABFCB19JwcwW5mP/vecfl9Duj50AExgjS
	sUH2dbXQ1Zc6tTOhktDnwPPFS9IUmbGWZ/R7GBVD+8lCAL5jxDg467tqbugphxggu6vJdO7gxct
	fcyTBHBls/+TRPH4VR4JjZGfZUH5biL1XYly+RW1D0HKJn89AhgmiWIpzq1VnGOdKp8xp1p3vKY
	TcKW79mPCvE8UsW7VMkXWv8H+lS4lpCFLV2c50JPIWBUe4YnxrnElnALE3M2105vnaMNNDwLwMh
	OwFMWrcMS+qFsCqz71P/97AjtUU5yiXJxKJmORhrL5AB8iqAhWBwwggBcV6lnChAT343/LPcGAJ
	yfPfhFlGqXVQRqdLDvDaizSXwX6yNNPq5uaJBnsSPjRdovYcVMIlkYMo504dsTK8Eq5jda1x8qC
	twkylYgksA9zWSQWhHELw6FpItH9svBpeG4AsTwO5lqL4o5Ar/akfUQTVuZTFW6DgFaxOcctD0u
	xR4yRnQZvzJsAIvYzJijoIbszL+ypdRO/QyTfuzHAuGgD7y4GGUCgIVqX4/9gqBj
X-Received: by 2002:a17:90b:5303:b0:3b4:41a8:7850 with SMTP id 98e67ed59e1d1-3b441a87c7bmr35543642a91.6.1796211662219;
        Wed, 02 Dec 2026 03:41:02 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm65285647a91.15.2026.12.02.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:01 -0800 (PST)
Date: Wed, 2 Dec 2026 19:40:54 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Mattia Rombi <mattyro96@gmail.com>
Cc: Andreas Haerter <ah@foundata.com>, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Stella Liu <yu-ching.liu@mediatek.com>,
	Leon Yen <leon.yen@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <axADv8ay6IjAzhR1@gmail.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
 <179620767096.34185.3417221790955648382@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Z2Z+q7R9NwzMhjQU"
Content-Disposition: inline
In-Reply-To: <179620767096.34185.3417221790955648382@gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC

--Z2Z+q7R9NwzMhjQU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 11:34:30AM +0100, Mattia Rombi wrote:
> On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
>=20
> The aftermath was the same as yours: WiFi never came back, the reboot
> hung on services that ignored SIGKILL, and the machine needed a forced
> power-off.
>=20
> I have no reproducer and have not run the patch, so no Tested-by.
>=20
> Thanks,
> Mattia Rombi

Hi Mattia Rombi,

I have a consistent remote reproducer script using CSA(don't want to share =
out
publicly) and confirmed the fix of panic. And also have been used this patc=
h on
my laptop since I posted, never panic again.

Hopefully we could get some maintainer review soon.

Best regards!

--=20
Gris Ge

--Z2Z+q7R9NwzMhjQU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsQA78ACgkQh4lWe4cV
zryb5hAAy5nCsKnia7DWk+RQFccDftIu20cmprZKCtuLIDTM8kId9GEBSDMH6hNr
EfrZRGfqKI/iEBKvO6roOh1pn/knJ6LdaSGtCqvvf8yBxLyRuSeN5GJNc0xEEEL6
zhiSXJvCjMBHp71VYphV+U4E5jQJCTFYLFDVGGYLQWrUzZ1wVn6lHcbmLGU1GMOr
NrT3vcDlSpYERb1DCfK+u7plgk6esYMw+hIqG2p/bqclLs6EZbSGXcGrPxWsdeQY
GPg2slF51Pzng5ZSP/SWldD2z6Qz+teB0+Km+XN2GjBqFFDiioPwx1hjTtAaNg/Y
kvzMRzw7qDXFFxYZ3u5Qsj7c5v3J9iObG/D8/ar4xiNYNSlVz1xklAmFac31dO9D
LkDzraCxa32CI0GRZQZ7KaZjyHcUaaSKAieIITCyN0R4nCUFH/sNaNAPqdXpyZ9k
MG4xFzHqMhxqri9o7Nqda6Ls9vSlexN4Z/L/fJktBFauuH/6hwRDPhFt/NIB/Lfe
VkzjM2obk3w5tXUsptYLjd+1HFx/xPYoV7mVqeExAPWsi6ZtdWDigArZskgCfTPe
iSUCUQdfzsVQHSBAJa8NVPXZthxRjYf3pd9LdRfYrHNCvazMJRacpNB5FGUNNCM/
Ec2mxTUg80yYlkGmB+KdEKbOl1uXTSOaG3fzY4z5vWAmoH/mbcQ=
=pPaB
-----END PGP SIGNATURE-----

--Z2Z+q7R9NwzMhjQU--
