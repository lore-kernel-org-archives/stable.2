Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143895;
	b=YnUYVv+4D8o61uk9GQty+8X3+5S/IcKRhzHql268GU4YgPXRPfhh4OkAePpvJAahjmJJ
	 eNUAnjpKZxZJ7yRiFaCyKuvlHZeSmOoB8i/GtGKK+ouxt4Vv7j7VdgwNZVl8yWEGUO1p9
	 5HUSXp67+3R7ktCQ/1Qqw5XJC9dSZzl/w5IQACjGWfqN/re5Am1fenVK/BSMBTJR9lSOA
	 1T6s8yoyR1TSgviAgftKDQ+sZRGmf49ePeTbXpEkbeUuo0oyhTSTCVQUL5eN+RKmNSNjJ
	 YqFnrak7hELOuNycKEn1VHBzjjTHQU06VMIIxp8HcqQcR9wtY2dSZ7IO8bTQ7cRQfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
	b=moAuWuq6HMjmYQJ5g3bCLuK1h1ZKHEJxABsHtSHRTIlTWMXbPRKQz6qeVTUsGAqnAqPX
	 BzExSxBv2qCPqmNeJgWZsKi6jyNkrigC/JpxteXbjIm71FMLcmjJEDGIoXYKhaHK17/1e
	 fGfVOw2+NKuFwiwQfXMI4xK14vaYYPJWX9u3jRcW1cqBt4BPIcTu+JjAKZ/qNSO0iDH+9
	 WACMoPEm+ZDbVZ5yvIY0e8gii3VlhzYn+81UbpOS+LAceD9CDmacETsd98mrRNy4F6nur
	 wbCLaRGBB3Qm4moLn9AQIWGL3I1GoBq7M3d7xwJGzBvt/urL4Ia8rrccdaA7U+HRH+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF585606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF585606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xokE1ZBv
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3358213eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143894; x=1797748694; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=xokE1ZBvcJLcqnPiR30sBvxNhoN9H8Tzf9vnkZpR23HNswaZoyGOUZp5++grZwHpT3
         Un7/VFvvbi9KzcP2Oto7pXCDP6TgPu8pi5utqRMsJMnSsjx17Dv9EqjML94jeme0NOfc
         0xxzy4XLAGmxj/j1w7BTAaqfVsc/wN0usyhXAm2jq5TlfmPYYAxe2A1UcO5gxWer2JeQ
         t7NkZySPmCEXWnal2lcI1hr5TYJk4T2psvBNsTwY8+bg8TCDgEkzIlv6fO85TIiHdC3p
         QfJHxsSqZyaRWQn88bBSsvYuKjhoDWeDcPoDV/Ap3dUpf05caWokTd6PXxgr47c6Gu9X
         9voQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143894; x=1797748694;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O38W4dRnYHRPi0ujWzwL8J+pqhX3MnGA87UC3EQwX4Q=;
        b=jj5+A29KyX9TSFNb5Yd+xcBl/re4WUpLqX42DxA079uX5D/YXgHd8vDA3SWXIOqwXb
         f8w77nRmYDqcPTF2t3wf2yYcpzdE8iUUsyzcVZeb3m/EP3G+XRLeQicXdc/zjykg0qL9
         DPv+09qQIdgrb6O5h6G7H7NSDz5oHkVKeYL5s9sz04NmKG8MSU50SNdZjFjDHc1FhndV
         BJ4aJ2rdzyPN14vJ5lx6cur/vTjHtWgw6HbpZb3fxEEROloDd++0JdzeDqbEE7f/rReZ
         Td+9+Of0B/jFLl1V+3LhzYUNl1sCSxJkz6b5GCK2DplwIxkoO2s0F4xWkhnuqNdBQiIe
         Z/qg==
X-Forwarded-Encrypted: i=1; AL+hErFsoSRgtBcn31DTek7s7kSMPIIznYdG4SnXrF1gtKzRgGFLnNOpAx1luopWcRb7DN5RWOIGGdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDn1MVzfOH0fKo6XYZNwH6tW475G5n2fO0LrEfSxq9aKCDVL3n
	wGZx3JZgc8+Vftbzhf1Oyiqu8MmUIEQtOjokPVhUwHhThcUrZaOvbDGWBZ2Nkg==
X-Gm-Gg: AZFdTZeFzrHhDQiHZNhrXhMjvuBsF+HxyZZqsXJpnde5Q+xcSKuHSzObi6SYw4HV2kP
	ppfylkViTQd2iALy5HdlzCHfeosM2p4Wp5wwUBiPI1/3RHlCopt8pfJ73xu5bUmYYjlqEfTH9u/
	4pV78rtzxQZJ8MWfbU7mUPGR1k3THHrL+7SL/c8E8t1JqslfCETwg5D5jxu5en46XZja85yGqg+
	D64i/hsgBZ8D3537CTFchnS0pdeeTxaDqiMjYKr5qC+V+FsAumMQtZHwM8FJShjpfgpvRR04Xol
	loRRpMqytmiK2Gj3hCLykBSqkwUgPDQ3MABcgJrBaY7N0gKH6A+NBZ79UoIFREaXLDgUomqXYOK
	lw5tG+Yy+giCXNEzxQYCTLVsJ4+cUqnex86ZqaokXop7NIt9IY7Y0DfIazONc6rnCZnwJvdCvZ7
	O7jW51Ps76JrWOr1z2SLycLI/GfLfI6dpmBNBE6b1ThEME2URo2DEUiI9W1DI1/gZfpNJzH0uAA
	rm2eyCdL6438TUHjwOcG/W7dBBEUXewto3K+WN+YW7H4wRGsQGncS4ENchsDfal/W0uz724tf3w
	keWaAjlAaeD4L1PprmM2mfNSIfhieh8Gvvuk2p5VhY+y2KOCAKocb+jEk68bmzLf5UQ0nqg=
X-Received: by 2002:a05:7300:f694:b0:386:bc40:1508 with SMTP id 5a478bee46e88-389fc9394b1mr3064920eec.14.1797143893971;
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm14527783eec.5.2026.12.12.22.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:13 -0800 (PST)
Date: Sat, 12 Dec 2026 22:38:10 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hossein Naghdbishi <hossein@naghdbishi.com>
Cc: Linus Walleij <linusw@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
	Alistair Francis <alistair@alistair23.me>, =?utf-8?Q?Myl=C3=A8ne?= Josserand <mylene.josserand@bootlin.com>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] Input: cyttsp5 - use devm_regulator_bulk_get_enable()
Message-ID: <ax49TsM1zfyOhCz7@google.com>
References: <20261209220605.24283-1-hossein@naghdbishi.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209220605.24283-1-hossein@naghdbishi.com>

On Wed, Dec 09, 2026 at 11:06:05PM +0100, Hossein Naghdbishi wrote:
> cyttsp5_probe() registers cyttsp5_cleanup() with devm_add_action_or_reset()
> before calling regulator_bulk_enable(). This causes unbalanced regulator
> disables on two error paths:
> 
> 1. If devm_add_action_or_reset() fails (e.g. -ENOMEM), the _or_reset
>    helper invokes cyttsp5_cleanup() immediately even though the supplies
>    were never enabled.
> 2. If regulator_bulk_enable() fails, the regulator core unwinds any
>    partially enabled supplies before returning an error, and devres
>    teardown then invokes cyttsp5_cleanup() a second time.
> 
> Since ts->supplies is only used during probe and cleanup, switch to
> devm_regulator_bulk_get_enable() and drop cyttsp5_cleanup() and
> ts->supplies. The helper enables the supplies before registering its
> devm disable action and unwinds partial enables on failure.
> 
> Compile-tested for arm64 (W=1); error paths verified by code inspection.
> This issue was initially spotted and the commit message drafted with AI
> assistance; the fix, kernel call paths, and build were verified manually.
> 
> Fixes: 5b0c03e24a06 ("Input: Add driver for Cypress Generation 5 touchscreen")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hossein Naghdbishi <hossein@naghdbishi.com>

Applied, thank you.

-- 
Dmitry
