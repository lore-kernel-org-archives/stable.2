Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229826;
	b=x6tvLge1UKQOfqgS1Xk9pJVtUrwrkwWc4WraLxncdH0MzEcWvK9jUikVyD/kUVuD5s10
	 ZvdwcN9x/PoGUNau3ENpprTVrBrvocOYhYQpmdUcUIDs3gwkxS0qlKDJ/94WnJqEeKq/w
	 L1dHwQNnc0ddCshikzEAJXprzKsGMqaaAORX0iipy3IPmS8r+q5XRfsJQn7zaxLdX+N5M
	 1Cn6GSm3x/Di5w+8gHvaG1wK7QPpwIANYKztEjqktbpMsNuLSV/RyhKE6YzL6ivG+we9b
	 vcwTIE8MGUm8zHeJ7I3Ec9/a9GIyX/7hquIQaOe+1On926am08OtWqgHxQQw6n613Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229826;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=5gnpZGQ2XK0916/Rg+R6Rsv43E6m5JcaQYmhm5GJ+OY=;
	b=Q3RXH+tqV984+2+r/aBaUZFmD1LftYOrk3tSRnQmikWJu8YVaQ1OBxPj5C9Qk553mU4e
	 1SpSC3qsuGd4gTyPWNa9UFgP5N+Ed9RUev7U3YLtR9W1Ymfta3vuy5xP4fYubaFVy4tAR
	 TNlAEggiUvH1cKNHxO2ydBB43LznqCEhLJHxUdqtd154DMTsH6eXPAQwlYDm7cUDcXFZY
	 +qBdrSN+VejB4qZrvVc9Fp7rPRbXGUmd5CPi8QefdT0MQA/8BWF4W4UqU1TSunFBSRXp3
	 tUdvMvdFb5HIashoeJIbjddyQULm5rCsoKWnMDCPVbBlgwLUKZdpR5PY/UxjO/iAtig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=QfDtnV3g;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kn7+geEC;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B6C606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B6C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=QfDtnV3g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kn7+geEC
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7331714000E5
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:43:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 11:43:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796229825;
	 x=1796316225; bh=5gnpZGQ2XK0916/Rg+R6Rsv43E6m5JcaQYmhm5GJ+OY=; b=
	QfDtnV3gBDFwoW2tlXVRU0p00zIkfhZJ2G5auKPzz3tHE9Mua4OldvIzfSqskzkF
	JXATa9E2YwivvplRleHophzKUrFgFvVV/WO5NBZIvzRC+AKxK1MYCTVHlT6ofQLm
	rm7rp0sgaJ7i7XzEJiy0G2WR1AOozHwTfYyrKGryLf5FV+gZP8Tyni9pcLrQ3arA
	LckgtyXJrwniXMvwHbo3hq3PYYPIjvYsEmeWW8781Ph4n63s3au7auaQyL2W8PiI
	FdLAuWADX9Uv9x9AD2rImgvj9dWD0mZJd8V29Wu89qR1WpYOEZeZjE+SoOnZ0QPm
	K/z/sUO9yeB9AkfkVzfWXQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796229825; x=
	1796316225; bh=5gnpZGQ2XK0916/Rg+R6Rsv43E6m5JcaQYmhm5GJ+OY=; b=k
	n7+geECbxkrP6IGDDrTVZQGha84ahOmSHo5gbcqeHrNKV/+GFMi/LwRqhiapRjIr
	dlRBZLv5nkNKcEShmFGHrk7CFybc2xs7qpcaVvaoHQNxuGZU+BWSq1sEP3CKuBH7
	+Rr2boOMNdXSval4AVyhORICXA/qEFmr/Il2g0mBHoEuaPbkGJ8j5DuxG+TqjxxN
	eAuoNeuz+SklZMChBzbZNk8lNGhbBk2CnMdZRogqa4QxbczqaE7czNUpgRUTpfc/
	XTYelyUd9yOWJ7flFbL3eWFeTbkGJ8UN0evrpZEDgGftFB8eEbcxHI23FIkhIyjA
	qn1Dqo4qnqNkBRyKC17ww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796229825; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:oK2shbA780UTdW7xGlzZNL0WshmU1cQI3XuBO2Ye6vdTqmR
	X88ZZOCFAFHDniuvp3pEVsdreh1g3aBpnyUVO/X5xpbn6P5V+I30NhWlpSqe8Np9
	H25knfnMn9AVKueINwd8ERk3nBQq3xpbOycEURStQ0y6tLPT+Bqzil1N33vHiHss
	G0qx/5hFdjRYWRah+aNjPiZzm1GsjjZp6AWdASsl/8q/O6ezTznH9ZAxAutUXsW8
	ZVIh5qrm0GnZ6vngBvCjgq0vkPl4o1VAW6w+IKVMngZqj4IkqmJRVjwlzx4vK6Pw
	r5spVTCfDXjvfqe5EYpNwVWBtD3RhSP9RbIdRDw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mxYMC5i7pBGyXgK15jmJ4pVsCF05xbjj/J9f8Lg4sRg=:rzL6nIHYOxAdw1UHGUw8o82/1qluBxL+mi3lF7r1Wng=;
X-ME-Sender: <xms:wUoQa8EfN4kwG5HzZHAoDsA382NZmVoJXVY_iE2WUfOnvoHva8RC1w>
    <xme:wUoQa37Ln8n2Fd3PJAduO9Yio_w3XG45ncz7CH_WLc3UL8XjBLi_MhxcNDooBYc7n
    JZYVW24xn69qOdi8W5Hb8yJnMaJjgOnZ_piYMvVyLX1yjsVTnn72oI>
X-ME-Received: <xmr:wUoQa5ytIs28_CrmJN1cf2dALNo5EL3MX25AqL603htwpclaEnmZ7aJNwvYolhyBLG_xchGC-orCJhV3mxO0OzMCl54PJH8>
X-ME-Proxy-Cause: dmFkZTGY4U1jCbStc0947rzBxqpgHQhxpBCeymBvbzI9KR2V862lJ9SmVremAmEv//avsS
    OGvFrRfOL6geq8YISVmDgpFGdBX1yL5MW7shEFZzKrwnTpD9/l9SH0ffMPtjh4W9TLJOlO
    udNS4XeezOL4P8uj1zcRCocAevrE+mpZCXE3dO2c9aw/6RfxyzstbB91aNtiy0uOXhRHhD
    6nDT3ydSFeH3HTETRbf1IyvF1LCkXIoQsvwDjEyt/IlISzfJEYXmpf8LQEymgo8DJ0u5SW
    cJ0ygBsWRwtpyqD2vfTV2NLh8QQt78OuwBpb8RpEtYguw5LwMTPYeGwTkY6aLEBFzZgGqa
    F1EFjSdljdtL96zgbxDqK6xfe8XLfrLF9iUDU8zNLf/gF2F7tixoYNpK7xxeFioIjn0LhD
    sCBJspkcZ7aAOolZ2SP4UxibhIBij8Qp68uBM5I4A8C3tAx9sw+uIaRE6vd3sNLktqqxLu
    ZdqNCHR/WLeWSgDG4zGeFs2odyCPEzb/RvvdRLV/wn944KIi3wDV8jm/gc09PZKOsNrPKp
    Z/j51ReaLC0sskDwzkmmvs60OR03BitfKbJircUWPm3WVMcNe0ULmTnPY5oDiNP5qzsqnb
    lbaaK+l9fqNEOA4llqOSlse9RXsZ5ZohVsPg9DFMvKInP/8YpBDP9e0MCMFQ
X-ME-Proxy: <xmx:wUoQa-PIGuHb3tJQSJLlWZ00kJbhdVbmbPvkzIbP_Y0yyh7bla4H3g>
    <xmx:wUoQa3mqp3VFmpOdfHGS8TZRkY624cWV-NrZPM5mRjPRrSsP1IFwEw>
    <xmx:wUoQa7QBuuJlXKQgaQ5w4Z22eJ8NG9aowNs_D6Z9GgOuZWHkOUqkdQ>
    <xmx:wUoQa-VtsRlELM9PebgZhf2zTEIC1JJjgoZaVlesbX-_xsooWFs-tQ>
    <xmx:wUoQa2Ek-0kHgy_Y22So7OuIkWGRdeADcTasqtaxCkMgaYoyWr0hHERC>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:43:44 -0500 (EST)
Date: Wed, 2 Dec 2026 17:43:42 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: rcar-isp: Account for the header in the
 ConfigDMA bounds check
Message-ID: <20261202164342.GI3157946@ragnatech.se>
References: <20261202162645.GG3157946@ragnatech.se>
 <20261202163831.743683-1-hyeonjunhong330@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202163831.743683-1-hyeonjunhong330@gmail.com>

On 2026-12-03 01:38:31 +0900, Hyeonjun Hong wrote:
> Hi Niklas,
> 
> Thanks for the review.
> 
> On 2026-12-02 17:26:45 +0100, Niklas Söderlund wrote:
> > Nice catch, but could you move the magic values to defines, maybe
> > something like,
> >
> > #define RISP_IO_PARAMS_HEADER_SIZE 8
> > #define RISP_IO_PARAMS_MAX_PAIRS ((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / 8)

d00h this should have been / 16, not / 8. Maybe add a define for that 
too, RISP_IO_PARAMS_PAIR_SIZE and use that ;-)

> >
> > And use them here?
> 
> Will do in v2. The check then becomes
> 
> 	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
> 		return -ENOMEM;
> 
> and I will also update the comment above RISP_IO_PARAMS_BUF_SIZE, which
> says 2048 pairs.
> 
> One related question, also in the cover letter: risp_core_job_prepare()
> in core.c rejects the buffer if
> 
> 	pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16
> 
> which is 1023, i.e. it counts 16 bytes per pair. Should that become
> RISP_IO_PARAMS_MAX_PAIRS as well? If so I can add a patch for it to v2.

Most likely.

> 
> Thanks,
> Hyeonjun

-- 
Kind Regards,
Niklas Söderlund
