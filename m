Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795998153;
	b=4V1G3af41edXGJHDs1/sbd/zUq/LkHuo+QENuQnCdceDEMPpx1yfRfCpWv7471g57JbR
	 67Z+VIpsCUlQWdE9g+3KIQl/Hczbl9I6Whfp7F+iuX52XRF7aeTzaFGQgxN10jukb8UJy
	 B0EAcMF7IvlXJ+ymidd5hIgmu1dAQ2oB+BLTuc6mH/MZ+BfGwBYMaiWlEjqOlt3HhLw4k
	 4kv1RhGcqxLM1MVDF6nKT/oko2HDMQNUbQpPVbymH/jnpEr4xcmFy4BLctcK06Ily4P1y
	 /aftpzLlNbWN95kmHg4mfY9T1r95pf7/bBhTRP3Fs1Ayk/opwmQpU7OgiYNVlpBe/kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
	b=ByOsd/jo0AKEs1+RsgrOym5/q0gV+gHnFMVoj4D+0CbZvCmCaIU/OmXzmn0Z0+yKGkEa
	 6uQgz99C8mQ4nOHCZZEQrUhnMv0upVeM2BHROxq1HWcmrKSYreBHEY9bxHBoSo5JOKF0a
	 P4XkAB713q2Q3N8A++PfsbF1CTy1v5d6qF1YHNZJ859LqXHW7FrLgN0pEzipi4ZlYPT4q
	 8wB6ka+0VK2OD1LbJ8BbVuNV4Py0PcaWQcrrQlMHHEsrtYgr+ATs6hqkwT7BfQs45AwDn
	 r0CPJg89nNH1yQInd6iiOGtJXr+jedLz3mRTRP3VGRHGjpRcOVOoWqHxyQOgLt9Rtkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RLlpDYiz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82AC606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RLlpDYiz
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5981c4834so18779987b3.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 16:22:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998151; cv=none;
        d=google.com; s=arc-20260327;
        b=D/zJIk1SnzI+vqVyTtHEKbvM4uQtkHbpk8/oBQMvCgzk09MqGz9c2Fec7mSWSaA2ns
         64WKVn5sj2+FkNDtrR1qwYuuMghwOeZ0MX9sRjaJTZa8P71CU8TVOuT8wO71jBnwypvj
         1n6ap8Cbnesf8YEgrHe9k0SLKyOWUhORJ/Gh85TSBwO9HhffGNXqxVjR1Oor8ZDnCO04
         0dIGsHyE4ioXQspsuCM4jt1MULn71SfElSmtw69dungB5uas1cvlLrQDm18XsOUmIaTv
         0VE/kaUjgF51A7fh+50snUIWm/jIDl41KFoXJoGVNentMGoabaod4QAhA7JrFez0SPQq
         KP7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        fh=BtNqSprugLanJQgvEVsg7N3URHSyaOnZSlD5SVNLZlc=;
        b=i7tixKMiXYho7pOje4jKRrne6GiwdQB1dToFOdoCK5JABiQ6lHuDf9LW8wN6Ry89bF
         qdR049OvtNK7pfNUsLvKhyMLgk1GADJpKER5QgcgfwcMjw4iU+WgjLtItV8SDRsD8oox
         VHv0l3pYrJTSrwqd8yHr9ibtBc4xTG+EPk3vkzoqAGqTb+OzOIXuxBgjeg647wewb/NV
         VjtYP9IsV8es931iiHzaNS3oupvr8cueTMbNbPgjbuR91KBWIK3jdaDkjEuRUByk0Ygp
         jxBTz8q3bpQcIaEOZ+nKjSSLp+3mba3bBLQsBD28iF6+mvJwqBf6Xmm2OrWvSE0yZmxW
         lDTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795998151; x=1796602951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=RLlpDYiz0Cs/n80HJ3/yc/bOtUoHxhj6C245Q9T8muDmb/9pphPxdUPHXl2Ct6ugyj
         8GvKZBho2vD67Up0NNuHrmEKE6yegJjuZd/b5bUzp7z+0ZuXolOdC5JaTQRp4NRT+ph6
         snceJuqTvbwWrTrEO5SMblGjs7jenJd3ei73g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998151; x=1796602951;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=yPf2LKozU5mwtM5NTQF7SIsYIUbDjejbNjZzPV7vwfXD/EFkal5xuIznba5UDJk/9F
         LWbN84OvqjDAAF92bO7T85TwUC8rlTRpzGtDMG64jJ2fPMhyMDbZJCaxS7/s7HhVr4ra
         00/V3nQXNpfIg8QA7SWcSnZTl8Qd1+kaoCXTTo6SYac4yJwTSzcKMgmngynQCxfGP3t+
         c+8ucooFyMiCvxYE77mrOtu0V6Q1HZPxZQjFDl68uNjZE4G+fuY3ecFoLTf4fdZt7NlN
         +7LdmzKAr7sQ92BuR5/EFPFmtjltyl7N5O83KftJCthgJyZqnxn9wX5k4RERBlrhQdQj
         HPNQ==
X-Gm-Message-State: APuU4Z/0IjaFvap095+C18ftZEHKJKJVO83kjPjANkpNZNz/5yMaqLqf
	jDM1OBIiZ6OtTRw7ls9sK64npE5FV/EPC1RwuUezK4+S/xQQaPu7iuIjN4yCIyHVu/9jb2XUOCs
	bPiLaFM1f1CIvHcVk/UyTZWngTNJb6riY8QjvlrCj9g==
X-Gm-Gg: AZFdTZfE4Qvwcz3/J0+CQ80rtRLYrp1HZxqSDrYfWvYmZ+5llPcOvrstc89jiMRDk0d
	PU7Z1aC7H3BqC2ST+qhYyXMdwbBV77H2gIo9JSSPIRlvMniTjZ/169rVEc+D/dPqakgtq9FMibh
	2olZKr123zml9R+rgOKbfCECuHYpBHm8o0awUneZZaotG75jRroWk+1mO8zCyeYw5v5VdsgZLUO
	ro2rZ9fGfQ8kTv3lao5o3Mc4sgcjCmo8mWnB69ye4yF2ta20aqcOYTF7ZD6DYn5HGmg6HWQwnv8
	zxN+Wft3BAUGLegfyNP0f8ouPXIJ/gmtVuW2RmMm5GAmGsremu9Azs1y41jd1AR605fJbuGyrLm
	ci6DgyULN+HYJjyzg0IHfassBmQ863/ygKwkl43AZbL3K1Mqsx/+ffQNtmR/cJ2N28KDmqchUYc
	CqsXW4S4jZBc6gsrEBBrzceMs78PHd+o91riqnBXxU7cjqI6U3hjy16suUtQWmohsJkTF9t0Z4B
	AFsJXPDscINxazhvAX8cHXBIM9KCa5+sS2t
X-Received: by 2002:a05:690c:63c6:b0:8b4:cc9d:967d with SMTP id
 00721157ae682-8b520513e7fmr132472387b3.59.1795998151540; Sun, 29 Nov 2026
 16:22:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 16:22:30 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261129223818.GA2118@sol>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
 <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com> <20261129223818.GA2118@sol>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 16:22:30 -0800
X-Gm-Features: Aa3M54rCU8dAN974gBxF6rdEMZrUfaCbDcNgkX7P5nNixF7vHxYo-E6M_EoPRao
Message-ID: <CAFaZ9eqHrMKeiN4tFe5vxduJtHZ-_gAwC6VO30ONVSD-TNzqbw@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: Eric Biggers <ebiggers@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 10:38:18 PM +0000, Eric Biggers wrote:
> Acked-by: Eric Biggers <ebiggers@kernel.org>

Thanks Eric, really appreciate the quick ack! Sasha, I think that's
everything you needed to queue the 6.12.y backport.

Thanks,
Dickson


On Sun, 29 Nov 2026 14:38:18 -0800, Eric Biggers <ebiggers@kernel.org> wrote:
> On Sun, Nov 29, 2026 at 08:03:36PM +0000, Dickson Wu wrote:
> > On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> > > This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> > > nx_crypto_ctx_exit argument") rather than the upstream diff: only
> > > nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> > > crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
> >
> > Sure, thanks Sasha.
> >
> > Herbert, Eric, Breno: could one of you take a look at the 6.12.y
> > version above? 6.12 predates 9420e628e7d8, so the shash exit path that
> > the upstream fix changes isn't there and only the skcipher half
> > applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
> > crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
> > nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
> > only, since I don't have NX hardware.
> >
> > An Acked-by from one of you would let Sasha queue it.
> >
> > Thanks,
> > Dickson
>
> Acked-by: Eric Biggers <ebiggers@kernel.org>
>
> - Eric
