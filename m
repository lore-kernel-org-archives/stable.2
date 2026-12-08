Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735305;
	b=GVvPaAPSwg0G3+NqSXHps5GiNsNo9zZAeH17Q1GyGcfMFumSJ1e017cZImxuYQE2U624
	 fA+6zzFAkHwT2BqJlPIYNk0qNUHy8lvXvzNR0HyvYodNGjt0EeKQ1PqXOOXCuEZkIajDY
	 04Ysa79A8dA/dpscNdsaN1tXm31qG9CqVb10ANrBOwDtr+0x8+TCH9Tdj072VGV7S1Vlz
	 1+IuLSqk7e/UJklYSQBgVGW+kYnDnlk9ck1ZStvhQ/I8iuuyqzR8DKtaZyIqDwWVchNhK
	 pblpQCJ5RwPK4dGeewI/dR+wxNqInBDCn4qejO867blFsL1TvENyIwVlcj8qY3j0rSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735305;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x76nJAxFLit8IJgI8gGPIpCrt20LrVBqenqta2cHSEQ=;
	b=0hfhh2UiXtyCQ146SgBZ8BjXRS3HtzMuubA9joz07spjdUaujIj/c09vZmHzWbvAv7Zh
	 Gq3kq9ixPNbwacrJi7U4FJoHeHl/17EAlN3EjyosM/5fZnQpvwYYjhTIYK85CGp6mS1Pb
	 CHqiPNM9wYFTmMwwGlVyV0FwXu7tcXIH8Z7dfrwDsG9V2pDSUYOAlf1MonJhp03N1ojwQ
	 NjYNlgtcOGYg/fRyZc7sU9CCwq45Itjr/bPdhC2zpR7S9q5ns71L2c0o25f/CI5f6UneV
	 l3zPhh7uMMA8LDSke5Do7biBkVaVzXsDZ93RBN/2rX6Jqw+SgccOfhqFA8NYaX5vKdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LvgS4C5E;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D995606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D995606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LvgS4C5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=x76n
	JAxFLit8IJgI8gGPIpCrt20LrVBqenqta2cHSEQ=; b=LvgS4C5EdTmZZlwRJC7h
	wTMEMtv/bTGumvT4ZxyRCEPToRTTjEjV+1wl0v7jqAaBYIVqSbo0f0ZeiOxys4+f
	kqIM2gUtMdsBMvF0MbZ7MkorfoCub6WacEVwcXQZjNaL/LGURQec6/yxrHRUv2JH
	FY5YY4IR3sH6rJYVYs5IHjLyfVHB7K1ZusjCTyN3SjBZ5gqg3LbeghwIviqNO9ZO
	codjjSQOOF80VCr2EL9ONVaMRI8VflMPHpYR2YRU0hw9jOCJUH/rB8U+pGlosWbS
	EIQ3+AmiAAaa4h5DdzBuEvLMxcI60Ok2xd1y3RjXyatDhLN/OMSQ3V39rPv8iLa5
	6Q==
Received: (qmail 2313038 invoked from network); 8 Dec 2026 14:08:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 14:08:19 +0100
X-UD-Smtp-Session: l3s3148p1@1ulCCR9ixokujnsb
Date: Tue, 8 Dec 2026 14:08:19 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Josua Mayer <josua@solid-run.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 12/13] mmc: renesas_sdhi: Fix SDIO manual tap correction
 in SDR104 mode
Message-ID: <axgBPsrL-DnP9gzt@shikoro>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-13-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="vV7pGtcn44NsLJ85"
Content-Disposition: inline
In-Reply-To: <20261123191703.179283-13-lee@kernel.org>

--vV7pGtcn44NsLJ85
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 07:15:56PM +0000, Lee Jones wrote:
> Commit 30fa7d53afd4 ("mmc: host: renesas_sdhi: Fix incorrect auto
> retuning for an SDIO card") switched SDIO cards from automatic to manual
> SCC tap correction so that DAT1 SDIO interrupts would not spuriously
> shift the sampling tap, but exposed two logic errors in the manual
> correction path:

These are two seperate issues in my book?

>=20
> 1. renesas_sdhi_manual_correction() checks !priv->card_is_sdio instead
>    of priv->card_is_sdio before ignoring DAT1 mismatches, so the SDIO
>    DAT1 check never executes for SDIO cards.

Looks correct to me. But I wonder why this if-block returns false (no
retune) while the comment in renesas_sdhi_sdio_irq() says that it must
retune when an SDIO irq happens? Shouldn't it return true? Or is the
comment wrong?

> 2. renesas_sdhi_check_scc_error() already returns early when running in
>    4-tap HS400 mode, yet still passes the hs400_4taps quirk flag as
>    use_4tap to renesas_sdhi_manual_correction(), halving the 8-tap
>    SDR104 and HS200 tap index when writing SH_MOBILE_SDHI_SCC_TAPSET on
>    SoCs with hs400_4taps.

I need a break. I am currently confused why we even have
sdhi_quirks_4tap_nohs400() if 4taps are only for HS400. That doesn't
make sense so I am probably missing something I knew a few years ago.
I'll be back.


--vV7pGtcn44NsLJ85
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYAT4ACgkQFA3kzBSg
KbbiYQ//RW+X0JCLYDzjVDH/3oXUQL/4a6s3+8DAkI/PaE93yVqbuzw/csjUJflD
625v9DdENqF2ON/42wBjIPDc0qJKjCXxkkPo7f9f6mGnBm65y9vl04zPa6sTB7nG
THnzQqSLK3Od5TcjuA6wi+gRnTiYSkza9NidUXtuYfFk+qS325F1xhu36Mf3uUzD
b5CBbIrXXNaoqIuh9TD5kZ9kzZ4YNjrAdfkAXGVvzgsPTZtib7owiIiYv4BQVSOU
Qkl8TUxay29H75EM5miB+YUddPxHcmyI6/TRBZQE5yvTnZglUpianLmAwABcLnQj
LYUKZE6IJgY5E4zSv0DtmMRxklTiFgjs2/ktZts7FvaXNQgVQtc90l8pJOKGbC0n
JiPCmOof5YIXRP4VBB9R8TjdxFz5bPpI5QUv7Ta4eKmMpe5JClkn/zPV+fHbhxnu
gok7/EtsPsfdZuOAqYIqCvF+PEXpwb6wRR43duBD6NkLOOQfLazxngwU+uh5rOTt
1aNyLObnevied0mrDg+Rib2ZQVGotxGEHrTzy1YFUNACFMECGSyoX8McB31G5XG5
J7QArmFusA2kzbPGqbRnyC/a/7utl8zqIeNq7GxpNvksWW2Ijg5Rf2kIQSDDawMv
29y130eYevmS5cvGu05JiRAcptKtEIw/rhvpabv5qcRHGWqZ+2I=
=C0Um
-----END PGP SIGNATURE-----

--vV7pGtcn44NsLJ85--
