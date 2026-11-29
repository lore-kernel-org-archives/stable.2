Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795982618;
	b=pSI04yiJEDA8mz516yzXYAtWY5pgOJVamv2ysw7yzkCYRrWH3ylS8WzT2Hoj61JXrzY4
	 x8E6ntYrqGjrB6XIwTqkkini2q3eUoz5LlJhQ7/mTQlqPwNvu+SJ85KZkvzkJvw252qma
	 zy395DKSKHH+0/PsguWJeBCIU21PtJBuhl4JjTrSjBL9IEg6x12cI8/aVqQv1JeLk7RYp
	 agf7vTa/0qqWWr494eFyCb/lNyc1ag5NioZVsh/KSN100npMQ3gPmXNFTe3VCAuRFM+8T
	 EtFEd8BBR7eIwvMzVd7Ky04YcJieOznitMbEsdxCaUvk8ZSjMEqcfqk8Dop8StF/QGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
	b=zPOkxlzHhwb6+C4mbL3oj+8cveACOa3DbcItbllJDcGYsNNASu7EB9nG+FroDYjOnjXS
	 BjZ56s6AFbNM0AM3/IsFKaEX8fuo1KDkTWJ9a/2kC4LX0Oq/0VKUbrbEpOhvdiCUaRQ0+
	 yfSb5W0i1b1t6/b2rufQxju59UzuLBFU1Cdfw6GY4hfY7Uju/WIpQfjnNWUPybq2BDoL0
	 neRmIOYiou/mzN+GXocGQqONQX0G50CuDAeDAx6XGPf1PPwvC/Sb/rAt3Zsw4FBFY9/tG
	 uYGTgr9QICY5zjZoACSDj+MmHRrfBGnI24tkmg/qgnIh7+OR9Z7cYBO8iwJfvtiXZpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FGgLRsci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE67606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE67606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FGgLRsci
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db89857abso9962746d50.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982617; cv=none;
        d=google.com; s=arc-20260327;
        b=RM5nyWqkfbzSPMBg/CxA+dB1b6f+Jh6JSlhHXtfvylSZOG7qXF/go2AxB0s0WBPxvD
         DPkcMFDsdtiEIGQ722jY5agSnN18VtQX7AmKUQEAJFDzNbdI8YY6BTZ3NAZMQP/ZuvYx
         XeKD+0LSWwxTwnKIGv8ksxiYRPmIfkNajEbG7OpbzrXd2NqLu3EA7XUXtw+GX7Y+vtGx
         WgfBlUFo+PsvA8cLygk7+SV3SbyTepULLSfOoJW9/Wfw8D0ZIPMRSL9rQ7PcXndCHY3Q
         w7YkHjhLdCQUDe/cNRmq64nnTXwcFE7IzyVPw0jpJD/bacb34daoZzbIiLX4rmpAiyDt
         MxVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        fh=RjJCzc2bU4qQD+V6BHMVS2a93t/G0oK/WdWEkkU06WU=;
        b=hM1drBUCU3AeXkQlE+7G+vSQ5RI69zrsvSG7Goqce1rg1UETYP98X0pAu6N7FVmv08
         ZwQ64wa+DoNQbBDeE5H89UP0vQXQ+dTGsljlPhrrSVOku9P0K3Pd7951u/QVK+3xaSmp
         qeUwexZ/cwqtc8YIbquaK+IcmOmM2tksB2u1YhTHV6tC1unfIJCOKYMbqvUSlS1vNqBu
         PW9P52MeKY+gJ9zZthZM+ZF2mhmDElLdxhuX8jSDTrIzk7kTJkejov/6iuwi4fAgCFwg
         aCrwmCH8uaXKQjTsPfkCMXx3MhWkcKIdjfLtCY/NBtbyCEb0CkqHp706U1KFdpuR7K0g
         EPqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795982617; x=1796587417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=FGgLRsci4c53sJgYHg/muUsh60pY9eVU9ylYxSyDsSxJbkPNyDC/17SyD39mRHmfHt
         0K8760RhdM5fDVpZKmRCxidIwRFM/OTP2r9ZmaMMeCTFgA20Cv6hJ2r15NSGreiIiKte
         0fju87DJVwoSGkr+VER3LV2zz37i7hjN3nsJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982617; x=1796587417;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bLlGHTrQzhIsHKIOq4gDBHZw1nVLabr76OT0X3vrsbQ=;
        b=dmyXk0p45MC3eQUko0s3OJOd4NxN4kyy9Yfm4t/5m+Fo4IstNcaO+gpjhhWdGvubB2
         TlY+ykdmr0qVW0Y/LMNzsHb/hWYzbNWVSUDVp8d6gAsRfTzrHlSM8Xz2WpLyS+ULpy+D
         0PMrJQN7Ob8XcdnJY8EVuH/+K5IV6c9kh5QffSw+k1WWF9BoBWM0uUNudg1RhlfAZTeR
         Q3ufN97aElLq47vSFUUtZMSA+fqfhkcVCJoTHqVz1/NPw1egush+ySNEVnNJBCg6Lf6M
         I0wrpAgHm9bxxvUdxMlOG8zhoAr68tBiAhTEFZTyvSDQiW+CFxH5WOknazOXuDp44Cyb
         /FEQ==
X-Gm-Message-State: APuU4Z9/E/VTu1l3MTG+YoTRSeVzoGy3vz+Rh6Ot10KRZVXMKrYA+tmH
	/xt7r+KgaAWlwdnfLw80+qaB+Hx5jnDrFAhVECosSXQlYsWHc4KDwQOuNFjFxD1EpT/9nZHuEp5
	0Rlv39Act3VeekgTsaDPHWzvV/61O/baeJ9RWAVt5djURgZecayOlBkE=
X-Gm-Gg: AZFdTZeURz4jOih4pJ7RYzMCqts8p2RghGHdHYLKYzXWGaNFfxyD/oZ0whExgbNuWsA
	UJMLzYnasHDAg5kMwQml/LxMovhEzUxionmzyCfs+h61Iz9N+gaU+5XMd3ngcbXHUVDYxao/qRs
	FG6sM+4GK1fJgO6OuFbuod9px1iz8/++X4b7ApZVyTg9tBxSGFcr2RjwIwrF3fxLnwmRKHcxRvh
	AHfeCzl9FnsL/NK36JxWp36a/JUqL3YQoXW8Z/D/qjXtpEpzWy8erctXKLHYvcsy8FXlbMrlt9P
	sW4sdb4p+dwRk8BRcgRRvKCVyZqLZO57eu1b1W2eytC0zUq9DQwaW+gvW37MTP+LQMgA+A7XZjT
	gMNWiKQwcJS8UhDC8wzFj+km7p3RrNd0UHw6s+xf8UQTvaLFMMcSQnH9LWpQDf9T2oqqc/N+MpU
	5LGOA8VcUK4t5gWflCy3y8A0ZhxlAnf20OwC2tMLAyRPm5nAQPYCoZMCrxbHI6uuVcxis5k2PYX
	iKof4omQSwSjAt+swSAiSfP4DJHO2Sj0GRVI6CxXAiMDE4T42p1rjv9Ehw=
X-Received: by 2002:a05:690e:804:20b0:67b:eda0:b411 with SMTP id
 956f58d0204a3-67df44259e8mr7435660d50.48.1795982617314; Sun, 29 Nov 2026
 12:03:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 20:03:36 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0015@kernel.org>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 20:03:36 +0000
X-Gm-Features: Aa3M54oI2DCcGGYlW7gIXMt6HV-OzXFvoEEorEPclvpDTAChnMXpI8mUI3CUiIM
Message-ID: <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Eric Biggers <ebiggers@kernel.org>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?

Sure, thanks Sasha.

Herbert, Eric, Breno: could one of you take a look at the 6.12.y
version above? 6.12 predates 9420e628e7d8, so the shash exit path that
the upstream fix changes isn't there and only the skcipher half
applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
only, since I don't have NX hardware.

An Acked-by from one of you would let Sasha queue it.

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:42 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]
>
> This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> nx_crypto_ctx_exit argument") rather than the upstream diff: only
> nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
>
> --
> Thanks,
> Sasha
