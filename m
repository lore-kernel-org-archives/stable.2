Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798334778;
	b=Tiu7XWXikB7tnYgcySwpC/9jBdjnniyPZiBRv5VSrckBw/1rWxol85PyljH/ObgoEbO7
	 RebreZ79Vw/fXngesi4jswhMeJ2//Acmjn1Wojr4iPEYziweYOQz1RC/o39zHVz2lPumM
	 BSak1ehnPcTxfx9jAw4MEJaUvI+JbjG27ToxggHPpCz9kYKJ+ALT2i1YCLKV1y+hgAwGH
	 fDxK2NdsZR6wdrz03kg9mO6vmkCRiDNM8nwP24qB5ySND00Z1lnSjvzxA9/mwuYW0l0E4
	 DNCtNcG7LHuKgIWO92swzlMK6XqFAniObJm5HjIQCVWaV6dp6mqEP6I32dHpwBlyUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798334778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
	b=eNfRPmgeKwCYPhcy1NT8Rmm/PJGyQxUBLB/hqbHTAePlscOKeC0hGfZ2uESAD/osNld0
	 XK5mnlchEfT4D2KLzBnLEnX7Tqn7ojWHdbR1duRMx75ejz4u5Jx+Insh53XJSp9C3Nvy6
	 SSfa9/eexJNQZdoreEQQ5b8QH5MYjiDXgortswfgRvR5bvQ8X/aOqRFect81SsGC2mSJY
	 d7wJg7JfnvPkr/OCTyuDbJZQ1JdG+cUm31OsvZ0sMu4YjPucfbquSPuPgEeS1mZybChRq
	 UW5kE2kGrif4U4Qaq5TcuTiLQvXHwQYtwI7471DXuRdLXfYr2E9gDZ65ZshuU/2uJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C0606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 01:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AB3pPxMU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso30176345e9.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 17:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798334775; x=1798939575; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=AB3pPxMUPwNjGXEHVUjLqDkCfL3N+lCH2NEcwY/3GvYVdhlCPFxJdeuzA6mg5hLB3c
         Or9H0uibCX+NamOru90Rc1OAgJYQ7kutRRSw+psrRFon4z2cW222cwCcQyXbXqNr837O
         I/gwvcn85PoP2osB80/HkFRQcSr8k5BlAoRNczC1wkrAS7veugzS7/vjEtkf7FmNSXSD
         box7b8dXzfeqhE/tIg+hTKmShych1B2UnzIQmQN/XIe48j9z9KS8xH/QD/g3J4/HSyzC
         z9u1v+iNMhT20nG0mWvHoPrW/+mgkjLDW935uhljiHhsKfY7MFKJyefAE2r0lQqLiIfI
         XJeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798334775; x=1798939575;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51+k26b/lfTr225RjtID1yXiQyId8/S+z9FqQh4byV8=;
        b=QkFI0EkFkaY6yeY+T3VtmzgYmyLr3mW7GH1PaEILT5WtMR3vxWb+yXnPEd5LyIYoJP
         VS6Bk5wxvdW0vBmpEbXr5XZtbvVtJcBqqVFDLYFaM8pKkrIBrzpzug8iBqbBuBL3AOk7
         TuhZN4tp3CPIkcM8/FePD97ApZPVJeDfztVjIfLGkvGXdky3Ee4tgnLeVcmZ9Xyh1f4N
         0yev44IN4eLObz1Gm/6tDYVBQgihVC01OW6fnTLRm9qR3z16oA9oG+/+4m2GoxUtx/Hb
         BFXTXHOy0I8fvUoNkMXEYMml3xsjL/t5aWxyq7oFTw917EHT6qBtzjJFr2uQgExZ5Ha6
         fncQ==
X-Forwarded-Encrypted: i=1; AL+hErGyLTmPrmiilgjTzO4W2a/4p8Gyff67NyGINT3XODc/K+xrFsGywDtt17uns4QFh+lFHdBA4zs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrQ3cweUJje5w0VLTXVihJ2nxfvzLPPA+XDU3GG+syKcB388pB
	8g0gPQn+BCAdMiviWLyrbcfQNbdhQgd8sLVGbOTYmV5dkL3vMMP/qv7iTR3tKgda1nQ=
X-Gm-Gg: AZFdTZdak20lWCgTo8+LgwFfftPdXW7YOfvoRBOqmeXmr2I25f66HPHgj3XYXcO7RNQ
	yc9pmR9XB6/287UpHTzfBdlvQuoktGwV8XtYvstymqnbkJBwgRXOpWnfEzOWPDyjnBc/PcOSn/h
	TLbFKIPmTkw7YDU1mm9FQSp0MihZVlw7aN1VGWcLJv5Ql5HOFOVGf9HxlqZ1v7J+UwQZsnMTTgg
	YPzntAOph4RNkOZLOMtIRnTJET0tGc1PkLvLrgOuugn7t9DToeyFaB/XpaNiDHCqM7PNERd8sj7
	RRbtuAwqLRt6Y6xH+dv5AxTtLIeMi2A6lgiC1ZMEvgRKVYTKuVbppI7hq0uWdw5JCCPFPiXeYSj
	yrgzQuE8Yu6nwmA5TyweDrNf6k56M8IbeTnfJk8xpJsCWYLNM4VQfXquy7yXoLWcWHpBEAmaD2s
	ZZuJ84zdL7nbWGYXqaWz6ryR/sYFzd/K6pzbHq/kd3GtIYSUM/lev317RRfGNN5NpqGn7lGuPXa
	gPegdNu4LqoYJO1dnJSPZP4/rWNkzHujgkvHro35+V5ZpC8IrDgFJ3i9aDl6HEFbDF4L+SZ2cTp
	uhODVz7SqTgoqLn/6WWQZ5klsy1NSEn5LMndEUW/B4M8Zzrs7rhslbOR
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr248031195e9.11.1798334774942;
        Sat, 26 Dec 2026 17:26:14 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm52128977f8f.40.2026.12.26.17.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:26:13 -0800 (PST)
Date: Sun, 27 Dec 2026 02:26:08 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>, 
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
Message-ID: <azBmJwDKBRqGDbs7@monoceros>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
 <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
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
	protocol="application/pgp-signature"; boundary="cqtue2je4m4gjxsz"
Content-Disposition: inline
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>


--cqtue2je4m4gjxsz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
MIME-Version: 1.0

Hello Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?

While the documentation suggests this would work, it doesn't.

> Do you use U-Boot?

Nope.

> I don't have access to a RPi 5 D0 board, could you please test if adding the
> "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

# fdtget -t s /boot/firmware/bcm2712-d-rpi-5-b.dtb / compatible
raspberrypi,5-model-b-d0 brcm,bcm2712-d0 brcm,bcm2712

is good enough to make the machine boot again even after removing
os_check=0.

> I want to understand, why Gregor needs "arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

I guess the use case is U-Boot (or another boot loader different from
the rpi boot rom) then can refuse using a c stepping dtb on a d stepping
hardware and vice versa.

Best regards
Uwe

--cqtue2je4m4gjxsz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmswaS0ACgkQj4D7WH0S
/k6XUwf/RwmVXf6i/rSoP0ysM25BPOYfs+onFJiT3Jb+1FJe9p3BEJwT/K5AanDG
HJopUh+h+xKAVLkAvMGsrAFfJC08AbrqMHnYqNh68oSbXENZ8vIdxjquBrf9hBWl
zNWVEWAqWNtyLrJJyCE+UI7i3f3nG6xhLWxTLhgfJTFs1+ZwN9uD7Famw4OmV+o6
cNng8mY05yzsIwTk0nHBs08wucavXvnK446thNVEiTGXmjruLycbCPF5ZKZXhvEl
wkHErZp+fTn5aL0D8BAN0OdPA9b2RwA1sVykro41bt1mNTsndzbqsvrKbz3NevrZ
/yrWd0nVwV75SiZpWJcdFlMz0VuVhQ==
=IIWT
-----END PGP SIGNATURE-----

--cqtue2je4m4gjxsz--
