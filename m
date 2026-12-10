Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796861513;
	b=lskNDwaicy34RkBHRifoGRHvAc9vU04jSv5qT2e6autAprX+nrd2TqWgSyy4BIKNEM8v
	 pskSS2AYCVTVHHf7W9H+1vd04Bv44aI8L7jG3qqjMbF3pr+PqqGz9hF4FrxmOQMhc1tXx
	 N8LG2pfD3tyA+yiSALii+E4vG95MQ82/bup8qpP5g4GZWwwt+x0QCsDExQkO9THd6bvCc
	 CFauypogo9xKuE69j6kFGHcvYYKZKNwFjVS2DvIdXHGuOX1mYU9qbZaCXLqKkoEotmirW
	 DG4a7piCz9VPB/eFtrjWeiZn/Hj/yewwd5STX5VVX6YiPEO9kDLmUhkAeCcv1Sklyjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Received:MIME-Version:Received:From:In-Reply-To:References:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
	b=m5f11AnFIie7QebVt4qOaIKENQNoSnJJZcKOupA5DAkZy5TPLLIIhzqbGHt2zwpUrgn/
	 5/ehH6CdjLV0/lhX4ZlNmuemR4DS/sDwqodDgx851Y+oML5R1Xy+RqYHlt2UpVZzVDzcC
	 Ns00t+lEZdR0SaKD5FrK5ws47T+dl66axFogR1Z/8QBh99sx/L6E1unHq2L3h8Ci8MZuI
	 SSmWMeTRgmGRV8/FOali8gPz6tO1X7JPEFEK3w3XGD5gE9CFAuFqSvDdOT2YfTDCknXFW
	 GawbGUFAs+sOW8CT2qVaYdB6ah2peVPdTeBo1omNui/s72e4JI/V3uQCJy8sx8twd7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YvlcaFKq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4AE606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YvlcaFKq
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b28d9537bcso299785b6e.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796861512; cv=none;
        d=google.com; s=arc-20260327;
        b=YsjIaq6WYduAuoUdCrLti6OchvoWR9gfh8BLHO+LgGtMDfV4IHTucGleljY7pdu0Lu
         dQ4D9UcvdsUW8m+1kj2194ynASo+ENrlTfMOSKcLMvxnaYwgKDJXqv6/ssYBc0WqSnK6
         AMJc+/A7cmwwrU2o+vZDskZVpiX6fAVPqzA5nIHecqUYiUXILo7TfMD4SH5u/u4UsJs/
         gZe9fS9o1j0Cr/WyT8BQoPLPGFAo08FMxokv5ookdTTXTl/b1zuBj+1ys3rKQQn0r5Z/
         GoV7g6Bwx286UlpZBLF4nwsypo1nVgAOpvo5AMakLvNWQhvyxxdtb86i5aQdIXUyEJ+D
         ZiUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        fh=q2BhmSwOraQ2rJlYYFrdgqVoRDsCYhS5p60Keus1iZI=;
        b=i2hKDcUzKPPRWVOaW1EKPZHRGl2o7DRVAFkBTnkkiOz+kc0OO6YZbRGNrYe7JvExGn
         wUpK0pXQ8648tYGAABIZ8EIY/bXljgDJVjglfFwiepMzSYnWdXMlXsPVqGUVV8CJa46w
         Km1bp0p3yEKtt2DXp7iBIueFHP8gBkt1fDIvZC2aHrKu57+jlKI9YCA4Z45Gt3nlE7V5
         DCuJJ5Mij+WXceUlZG4Cloz2OHGMyalM7iDlJgyUH6yAALZpgepjMlGIP14Lh19Z2pHQ
         8SSQFiZh++s2SsQ7XX4ClVqaGyl60lo7jofeUnHul7RMknnRMIM0YSyg9aMdxLVZHTiL
         o8fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796861512; x=1797466312; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        b=YvlcaFKqCOUMGhZtIO+baOg4d8HRNqnM9BasbU4ASYHB/W4W4gsAKkBXwuckLPVQ6a
         Pd2ow0AGUB5sK5liotNHqDUrgZuL4OhcdbnaCih5loDYK33E2PZX7gDO+xa/OjJ2tuYe
         VvwFF67QzfAliaT3r96fbDKFwDIO/+2mZ7B5gA85ze4JJk4rVeHL2NRcjQ2RGfJWr3IG
         hoEJYtjdJSr+X1MR2cv/OR/93Qco9pK+4U/rCYBHSWTkCtfEpociHWGiqm2WYgbOdW8v
         iGWgXwDl3+eDs7MdD3eXTm7oXM1HlltZulPWkjllHtYLT3djS3HNaGvW45SLZ8/Gm34/
         LTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861512; x=1797466312;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s3cwxJI2JXrqQ+V9FoldT9OoTXSSPf5QWi4Y8ALvyHE=;
        b=ptrr2tpRVrZicExY8G90c/fqlQHr5nxxbVfpWuxBoHZvk1A9Ny1qIEMu24FARrb7lq
         nSzugcahcJI3+ZdG5ETGAut7IySwE5BiTv8A5E9jLnoNvpW/CQYQRgWAelGwl2kXXE53
         lpIrQgRDPUG1RUQ3V4iCxnMl5V/bSgD1sdjD1b/+84vlCiIlGFz/DtcOpD8viXYzHcU5
         Rv0tpm1mjwjCah5j7b4rKx3TiSR2Rjv5GlNp/3VCG4nPENsYXjDfA/cw8disnYfvNZnz
         AmwvAIOC34LIch6x8p7C3r6eB4PFSYFcKxBomQ9z5EDZVGIUXK0gi7dNE2eppthM+E/r
         xKPQ==
X-Forwarded-Encrypted: i=1; AL+hErFndun7cJVzypjyr2gxY6ShTPfK3SIZ41lc1ZSrWNEKOIYQcN7+57oWdPs9ErZk0UodYtDLYxM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aX+eu5gzIP2PTFu1dwTrQPtNRCp0DWK+aU4jsLJvpYLzglZIc
	rVK58L2ExxZJ5GYvgsiBIfk5PUNPcN7y/QF1/6C/pQ8Mf17UjEeKAvyVmIAb+vmAjtNuI4WzKVc
	ehUK6g3L0XAUWIQKzj8yTFuGOSTqAX/ONvLLEfRx/Xe8QSHBGcXABAL/REDQ=
X-Gm-Gg: AZFdTZfxqAJuyPZ+MP1/D399DOPBzy+TznvzjoT+QzwH+eHnfSn5fAUspwVlbxMoaaF
	rj+DgBVhnpmuRh56i5GlC3D9rd2vlocH2b4AtphaqBCw/SDpR7xgIW8ep75FIwg58J7pY+Stgbi
	FPt6eV73E83seHXvdQwPJtAIhAt4n3nQwaLmq5laM7O6O6UA3ZjyTX9gU/TsVtN0vcz2sn2eyF6
	wQ59gxeAy9vf/z4SoCUoOb3L5s7t8mFQGCui8lAyTSEMGvZ2T5v13WZRXPqa9h8yPFzAg7Nv12F
	2rvQ08hsLtF5j8lgkm6dp2CQkvIc6fFTYdcDUNiZhHndp2+vWTlIhYnIycs7DVDsTlIfSMz4oGN
	zXST0glQ4+nCQyeGlJ2vZniqtlInRjSKq68sP+QTDwmy3tE4HY1E60ckBZdbMoBpCOg1HMpaT5S
	+lew5R6G/45xY6YJypDXdlEiAznPh3QLI6fkPHg0/p7ece0ZXGNu9jbS6TQoBVscd47TiGKxwmS
	KYKxtkJt9OS
X-Received: by 2002:a05:6808:14c5:b0:50d:26fc:e6d3 with SMTP id
 5614622812f47-57fab0e2a18mr884295b6e.43.1796861512496; Wed, 09 Dec 2026
 16:11:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 18:11:51 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 16:11:09 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 16:05:51 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 9 Dec 2026 16:05:29 -0800
From: ryosuke@ikotaslabs.com
In-Reply-To: <axiZTO_TLTLVof_x@chamomile>
References: <d648a02b8a1928708125e07b.nf-v3-ryosuke@ikotaslabs.com>
 <axacyZjVlwiXcSE1@chamomile> <CAN2NGG71p+tjvaRpO30RrduiUTAn1-H14y-ufrWDgAyrjHJrtg@mail.gmail.com>
 <axcTvj2FjboxVP8A@chamomile> <axdAAx_O3td6Syw6@chamomile> <CAN2NGG5uWSPm1PmstPg2kpgtzyJyS4Ekvo4QWcS3ktsMf7FD9g@mail.gmail.com>
 <axiXHpAK8oAX9PTA@chamomile> <axiZTO_TLTLVof_x@chamomile>
Date: Wed, 9 Dec 2026 18:11:51 -0600
X-Gm-Features: Aa3M54rN1J0rKk-zkaQ-z1l9vAzbmyeeY4y5CK26y0PkMZutDI-NhNVGmI8XpzY
Message-ID: <CAN2NGG4zJG7t6VCUZM1UTYP_PFgbGQHoSOxrW8uJ-hoddRQERA@mail.gmail.com>
Subject: Re: [PATCH v3 nf] netfilter: nf_conntrack_reasm: fix IPv6 transport
 header offset
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: fw@strlen.de, phil@nwl.cc, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, stable@vger.kernel.org, n.fellner@logics.de, 
	yudai@ikotaslabs.com, satoki@ikotaslabs.com, yuichi@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Pablo,

> Plain IPv6 -> Fragment -> UDP. In old code, the transport header
> equals the UDP header: Match. In new code, the transport_header equals
> the network_header: No match, but it now behaves like the
> Plain IPv6 -> UDP case.

That holds with RX GRO off, where unfragmented misses on both kernels.
With RX GRO on (guest default), though, unfragmented matches on both
kernels, while reassembled still matches on unpatched net and misses
with your Dec 7 v2. (Tested with ordinary UDP sockets; an equivalent
flower rule classified correctly in every case.)

> How popular is the combination of act_ct + ematch? I'm surveying LLMs,
> they claim this is rare.

To be honest, an LLM was what originally suggested fixing this case.
Checking again, I didn't see anyone using it in the public code and
configs I looked at, so it may well be rare. Sorry about that.

> I assume this is again an ematch coming after br_netfilter.

Yes: br_netfilter/IPv6 conntrack did the reassembly, with only basic
ematch at bridge egress. With dstopt, as you described, unfragmented
missed on both kernels while reassembled matched on unpatched net (and
missed with your v2).

Thanks,
Ryosuke
