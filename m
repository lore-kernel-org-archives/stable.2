Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875949;
	b=kBLmpOWIY99Io7qL+oaQixBKMv6ea17qjSbvDR0fvLtPAw05VVR1AZnjse0+LkHjqXdV
	 G3XBqKFaObCO08Bwsu+EgOw+qCpe8HZVeRoeQ7b0+dNPmdaeHMXCHJr/IvqnK3UaoOCcC
	 4ApK2IAyrmyTKNaIHKfOBbEgOzEKyXOR90uk1Ln+jmQa1Haw5eQ36tZBzuhEkUcloj37v
	 ZJHeARyJ3ivzuLRKYAYW/+yLf+Dr1UzQ8BiqOGTvh4b08ro+7Bl269mqhSRr5+OpTPop2
	 jmQafRMLxb60oJlt0twp168oQywSQpNrGVPSwdKK5njCw4VyJaZbqsPMCUuOGbjDwjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
	b=0qQ7X1k574+xB6o8hs9IUHLZIFbHwmrMNZp1PBshSP3sZH2m5d7oCh1cZu+7aO/D4Jlp
	 NWu8tOC87AEhO9OpCneS6N45V+gyHIC4FHyGyKfT6nrLUoyPkP6tLRpSfVYvCD/DwLxUl
	 lrQ7BU6T5CeCH8sCXCVFEi2HGKLsNryWTB9n/1niV4voQV1fXHcPg7c1ApZnG3Agvx1Ve
	 6KqIbjq4gtEJA6h7GjZb+6HVZXGh+6VWXspPYs/pvqctPwEo6PkMtT6wax0PiqJmKRDBG
	 5QrQaiNSZEalmJ9Q++6qzPMqN1ZBSAdMai3uzNK1A0v9P4sZU+74UXZL1lA1viR34QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D52606CC76
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D52606CC76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso5852699a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797875947; cv=none;
        d=google.com; s=arc-20260327;
        b=HH+z1xyeY+Y2xu99AwzTOEeR5a1eRaTsFixRZmSPABtCaY4BHZj6Oe2VkMfjW8o0K2
         JUqb8ZW/4heyJGbekSO39h1FogGfnfslrJbMrYCXYlOxGmxibRnBWInO7mUPBT7Sxs9z
         cgNIAZ1wVPsp/G1jZJCc00Ue/Ao3bRvnrQPlT1aERqzpY9a8SII06OKlrUcg7k1H8ddE
         E8JWQHaFp1dvpj1AYEWLNMEjMsyOtQFqyyrjCkl8LByoldjagGTJlSv9KzTcsiOzXpSi
         2JuVLIp42AU6gy7hlyQ2+b+NRzmNEmy/gly85AKS2Uf5L20Qnlb3t0BVf4KhLHVsCI9L
         O6iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        fh=F/O/p7l5AWCGyJooAb0DZkPa+KNWxbR3cdbwYtoAiYo=;
        b=Yr07qbVPlhFPsYRxs1J7V3trIBAjGFivLormPWd5HM4BoV/aBKqBE+FwCJlGi/JWJQ
         eCNLvc9WL10sGnIpmxhNWhU4XAqYsrCW6mpnFhFIyBnBQX8aRvybP9ZqAWnEz6UHsoXn
         +Q30Gr/nrn67xjgO75tmsWtj//gL/2q1le2+24PD+wvkNzKB/8axl4NfskG7/0DXGA8w
         btbNdGMOm90c2+GKCUF0KLpNs1aap6qZ3TU8m+GpjUnufrk+e9ljVMMzZ1W5Ngm1Bmko
         HaCYjhyWh+XHvP0Oy19S4c0vNtywa1yDOBS2EWn6QC6OwlCbFuDhdf80j4K7YcdF2iKm
         lERw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797875947; x=1798480747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=c06VpHi7SKFAb2KfOQjU8xK7pl76dy+7pTunh5Y/PhpGFGue76bYrNW2xsmeIRYVLc
         AwDZkJvAE3SnreTJpgBBDJmgcf0BKuWndHvmxEivvBfJbOLqcJwamS3s0Kx1hDAEF2jl
         XBlClUX9uCeJ1q/8k52uB1BLEwfvTH/lKUW2jCJgpQrk4QpAN+F5or9X+rNfwB2GY8kw
         ZNHgUVOovsJkOgpVIx0f6S73BaDRFEpPaZmn6KnLdF5coRIDe1cLbQ7dU3Otk8p9NWJd
         yvQF1a42MD0Q3S+YUJoFP4NtG+hEIkdRRLrY5RMDmifFK1e+Kuy35Qymcjf6onwWHI8J
         nSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875947; x=1798480747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=Qmk/4EOZsugxC0XlMX6nxY5Z3U4v7Z1rwbE38u2bzAZYaf3WLhOxEUpK+JYSkqxO/1
         dSkzazUgjOLPE4RQg5zQk1/llGnfFeOKcoiCSyCnFMqLq9OIxg4qBJ6bAceuOKD+xIuZ
         gGLM0CweVqnoZpAb3HeunVaLS8j8RjohgWmgpNDpHiHDqSdeZYdEJyDK401KOtxJeluF
         obD1E4FXRH1ECZguWuGebMqXOBfGJWVmjSNJymvQ9lgzPL1AKPbh76XI7FVaHnY2qHwp
         BGSPQxvNe16w0IqkB1Xvda+PGeg3EAVRReU1PcOHDvsem6i5qFZvsBfQnzhrzKiJax9n
         BaNw==
X-Forwarded-Encrypted: i=1; AL+hErGBqi6Fu4i8oyB27aLx/7/u37FY5s3LzQH7oX4Iwe42rFxC1D1BjGjBLgQN3vfUy6Uc1BdvQqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDCZvFoL/9fXyjmbAbVVkv0hLQRwrEBpxIH6Bj3e4T54Qf1n/Q
	hWX2p9wqrK3ih736awHq873yTjhMmVQ33L7yc19S0r8GRAobjwpNnnh6gvscJjpousd7pHmG4UR
	qzcNeBeFYvm8MXzoXLRhIXnHr+V/QCOuzUPyCXhAntg==
X-Gm-Gg: AZFdTZcAEFkLm5JvJdyRJGm+h+6tneukZOYX0JOIT1hzqnVMP0RYxBmLTszr75fSS5H
	Jk00Winx/biPFnHWOd5xyHAzrvtfR7E58jKlqp5cl3z/MTt1I0Qi331CCOMDVRT5HmCuZTeiPwd
	17m9f/GD2kYtrBfdkc3sA0ukSSoijnfb5VOYPCsMNrLhkDDQcgOqJK6hXUo4rohHwpKnuQIehmF
	Nb5905FSssPLn3RTOogHIjrAO4VO95uJ/R8wGappmIw9L4r/rOl1jr9Iq2nMhnZOb6cj8jfp+hL
	hHfxNHCi4tUQvk42W2E0qGvXdfx0dEnc1D0I2r8V8OhAbpe7ppsJI8j2A5ak2s/B+3QN568B88u
	ubwP80FNheQTypSbgxYe6THy/uKEaCWGct4YlKJQXFoPnX5i2LCuQ8yv99pl/5aK+ZCvtJwWk7g
	kkfIjPtKoTY5KaEQ==
X-Received: by 2002:a17:907:3e20:b0:c59:9709:f357 with SMTP id
 a640c23a62f3a-c599c1fe8a7mr420570366b.3.1797875946769; Mon, 21 Dec 2026
 09:59:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1042-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-1042-sashal@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 21:58:50 +0400
X-Gm-Features: Aa3M54pZbGK-Xj8D0PZi3a4wB54-e167Y8LqdI0rynaDpHa_w0PSOGqr2qGB0hk
Message-ID: <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, sre@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:45=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Alexey Charkov <alchark@flipper.net>
>
> [ Upstream commit 5d32ee3bff8bc943095d04e801e1b45f1c695753 ]
>
> Match the BQ28Z620 under its own chip ID so that code touching its
> relocated data flash can tell it apart from the BQ28Z610. Reuse the
> BQ28Z610 register map and properties, as the standard commands the
> driver reads are unchanged.
>
> Keep the 10 mW scaling of AveragePower() even though the BQ28Z620 TRM
> lists it in mW: readings on hardware match V * I only in 10 mW units.
>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> Link: https://patch.msgid.link/20261002-bq28z620-v1-2-bdcc10d42519@flippe=
r.net
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> **Backport `5d32ee3bff8bc` to the checked-out v7.3.6 tree.** A gauge
> identified as `bq28z620` currently has no matching driver entry. The
> candidate supplies that entry and reuses the BQ28Z610 implementation
> already in this tree. A three-way application succeeded across all three
> files, and both affected driver objects compiled with Device Tree
> support enabled. [Verified v7.3.6
> patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch)

This patch is purely new device support, and nothing in 7.3 should
rely on this support being present, as far as I can tell. Doesn't
deserve backporting IMO, even though it's trivial.

Best regards,
Alexey
