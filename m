Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449809;
	b=LCHbIJRalsz47ZdBms7gAJFam7Uf4ef3o6GWWUpLesuXUTLUoOuWHSFSUjPxKtNlPXWJ
	 +k42XqX+/PcWo3tGccFTAOcMEOQdvwDy3ts7gfrVJpHCsHXFz207gfKP1Y9GrNxTA3Hay
	 pKlDGsr3XZnmCAKn8uIELKiSHflwWaFCF/7o621HtkJJAAh1GcaY5Npn2QGy/v/bLzdkp
	 7DirTGgp643OG4Hn3uoww9WFZ/rj3o8Pr37s/sX5EJ1fogDPUOOKY7cLhLFFuvSgUS5Ke
	 P+QCfwfEoI/F4OKUTpC55PnAOL7f4dny9qHqpXxmdaYq0J3Szzb4Sz92q3GrXJqJpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449809;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	b=Sc3FHuwKKh8yQxRG5vpgKtdeIbU5TpfvxuonW1jmY6xxpzQgXPjtvzwMdkJYDRFbqzvQ
	 A4HRkQX6bKkmjeU7zge+5u6VnWz+HNybtGnLOBmwshd7FYm4XgXnMsF1GirL9E6I4pbC1
	 a5BGuWoa0/f2ZG5J0epNDATolz/4BhvvSqQ+ZX1czKYD2iTbkAaVzlgA+CcVthBOPyUsm
	 DPPRMgNMw94ro8EDYs0WKwmhS/cpvtXs6lkrF9ohTcS7IYDhroOiDPb9j7wVfhzCykzOA
	 6jUkPeiD2DSBah+vbCiHiA0btO4EjL/zt7RFmw6UDXGtydQJbq2NrWqUmXK4SD6QLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB445606A33E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWhZ2IpS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6044C1F0156C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449809;
	bh=X/q4ys1QnevJPubEjoNKq4QSa7TTvT9fmJRtEtNjCdU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eWhZ2IpStDqQ1WxcaTWSQNPZTGMC1jT0uYFjlXtNz382ZwdKkV3boDbYfS2qQPDvU
	 KXB7ipl84kwKNkiM2x3PTcj637wqsNhrHRQG/HqkeB6UEV0z9kNNwHeiqiR4rMzkAu
	 HenvEv+VP0LJTmz+wD4FWCbAkJ5v68jueXwkr5R4siLmlJxKOdgctq5AhfVdF5zxd6
	 9GUB9X6aYV8siYKSqUbbmZNKAlg61Y6KGPRtY28ej6vVsc/JRDyVnFqjzJt0VrS4BQ
	 9z+Xc1wrqsq3Zt8ataEbrmXHXSSid9hfOBplR97PjYcnGbvh3ynuDN2hO6mOvsJdkF
	 hQ3IngVlp06hg==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so4247781fa.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:36:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmDkIdr0ul1b3KqfVDt188YdcpilXpNdrBf/IARvdthLdT3XPPYNMdE2He78YRc45RYLzGsr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsBVdGmnJrl7I6EoZ4NRMbfaRJE3xueOPFbtbFbQIvcyOcPrCB
	NIIOYQD7Kzw+qCq5x7+4ydwcE2iwI45MAXw4dcYuGT6R6ZhiqMIVF5yJfsb6brzoto9LJfnp859
	U7osjt8disB5Nd00/sSIN6okuO3qaDuA=
X-Received: by 2002:a05:6512:34c1:b0:5c3:a7c8:7bc7 with SMTP id
 2adb3069b0e04-5c5555057bamr147612e87.9.1797449807864; Wed, 16 Dec 2026
 11:36:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com>
 <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com> <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
In-Reply-To: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 20:36:35 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
X-Gm-Features: Aa3M54rHqRgEngrAQQlPpZ5tJpxtj4R11j2WfoFOCFehg_6wk0j8xmM-1IqJcZ0
Message-ID: <CAJZ5v0hVHSfLrQ6hu9Fyuh_RexJ=n7m=HUqjqWMh3LibFMEKzg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: R H <rhaag71@gmail.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, christian.poetzsch@kernkonzept.com, 
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org, 
	Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:41=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
>
>  Hi Rafael,
>
> I can confirm that the USB power regression is resolved on my ThinkPad
> T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).
>
> Physical acceptance testing included:
>
> Booting on AC and battery power.
> USB flash drive and external hard drive enumeration.
> USB hot-plug following AC disconnection and reconnection.
> Suspend and resume on both AC and battery power.
> Lid-open wakeup.
> Hibernation and restoration on both AC and battery power.
>
> All passed. External USB power and enumeration are functioning normal
> now, and no related kernel errors were observed.
>
> Thanks to all of you for resolving the issue. I appreciate the time
> and the hard work that goes into it.

Thank you, and you are very welcome!
