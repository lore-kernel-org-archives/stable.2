Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.230.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796282739;
	b=NwNEbpvbKRS2SLKflwo0TK7sXhETPJ/pGmNodmXWV5r0xVYnvz1VESHU8p8DWfzw3UUa
	 9rym9jnY1VToxv9rd4JXEcitmGHysWnOXcd2k4O+QHjyw2JrFucZ4iqnI210lk6nML8Zx
	 NuihIH0t0FKpVH00zNJ9fsu0UoIIS7LN9lAIN16gYDNZDmviZMsUic2c8hGXDW928BE9T
	 3Xtt6DgPvplHd9K1jm97Lb4gnkK079ZTZycNoTVFEkqWE4GnfEpigrwIvqu3KKYX8rxCJ
	 3hMvzlnQP7S2xLfqZ/UEv8UZ8P0BOhAJ9IZwTpv9agG9mW7F1hwqzAMuagUtGW6iwSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
	b=tRHeYqcKpfoosu2myhHK78jpSD15gog0Z/j4LGIiClO3he0RZAhdEaygelMojDMjLQVD
	 pd2195+qar4xGGWRuPPnFVHvUlaZ+uGt3/SetjEFqm66R8US77CaBWycnsivwQVjuds4Q
	 INr6/XfxPwxrbbjXQ57egg/VPmn9F66Jspa5jEH+sJE4eFIALplZ85l+5/Hn7tp0PBHYG
	 S17yn7hSz24CoWr33aUw1sD0j02m67v5P0q1JcvxH4lwmGIGv1FDS6Y0esjp3A9mXFTEA
	 Sv3iUbUd29VeYfLNnfW+YVLve3JrzwlagQOVIrbNq4AyGj+tVu4EVx4KRoUx0JOkdSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cn6xkNnK;
	arc=fail smtp.remote-ip=74.125.230.71
Received: from mail-lr2-f7.google.com (mail-lr2-f7.google.com [74.125.230.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E9A606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cn6xkNnK
Received: by mail-lr2-f7.google.com with SMTP id 38308e7fff4ca-3adf87dd550so63802591fa.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:25:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282737; cv=none;
        d=google.com; s=arc-20260327;
        b=foglHmY+sBOwO9My3ldOBtLVsjk9vgywMXcdaBcPuSIYi0cy7ZUCvHvkjJsr4buLKe
         Um1ZJPJgAOJo3eKm7X3nX4RrZMh4AA4FRRLYkSAJyRgbFfeE0Xq9vYEPFkt5ZCjhMlOv
         q0of6bje9pFZ102DDqA6JeIeVkKyCfJjgkgsox9l65HmGGAMK1S19aT/jKDoXqmm3ynx
         MYCwdzEigdsoXXSlMTrpe5z5Ifls5NCi/gUWV8vvFCPgJfWwDG+Slo1fh0j/FuuLLC0S
         AjwfMAQgingXQzb7mdgByH5CwnpsiVPMyNrT4i1Zpss0ilLKGAj4z5GzPJAEBWyiA+KT
         Yi+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        fh=6vNQsvelp2OFncVA9J4CMM0mmLPJWnelpbSgum5Im3I=;
        b=pNeyzaR7d4HpyXtAY6Ad/enyhSZUMjyt/nct0puNOeOIC8eCylJXVGIOw3Ryhq7Mir
         cFQE/XAl++oeJQ4AZoELmglF2J+pssOWmgAI/dj0O5ED8oy/G2QmnwcuYGpZyhQiwvYR
         36Vh27DhCgFoc33iNADoQ5hXp9bZy/3HbbPxaxxAqbL/qExZioLpW4iihcELFUDVgcGV
         aV/rugHbocB+ECsWGqSC1z74hxHyMFuOAXbuBjRbRKHJtoE7E/ujq3Z0A1dGd22vK0nq
         wE01OCGIGnZV64xkAimXIfpX5O44RUMXEjPmTjQvJOxED1nMCBVKN2DGapcoMUK/sJH8
         IObg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282737; x=1796887537; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        b=Cn6xkNnKCcNVh/ZhhD+vCthmmVRAsSvNgRJhB5QytgKP1pdIfG2V4tZCFOYBxUlPfd
         PQS1kXqO0HRxg19m2uswK0cUHFb9ejJVrkX6dgGZuLWy33OwbI8yby5ANfanxzvvfrqJ
         HLrr8d4yHuGI25pcFXnAy1qInyURlbtTNJHJU8Ei+B3WNSvgRvyfZPQ9+VuHxaaZcBdu
         vP1h7MvGHppbdism3qLqjYlPrY44gbRVCefMJlmcX2i2M8G3KuL+YEoA/NEKcoogkoEl
         7BxwNPwFRJ1rHEzTWUSenviqOJcTfcTh84xIKhkk3S0+QTy+FeLMruqSf0Q0ywfLbvnk
         H2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282737; x=1796887537;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z2vhyRgbB+N8qJyRIB5p63H0lCFdCJ9vfl/vxj/98qQ=;
        b=s6q/F1CagcF5ZP6XURjzOZXSzvpZRw1D4exia5s9ArJgzKS+UsWGmtAzAm4PCG/iEe
         q0AyjHIQDYhyE1mk1nH2OhDcTzts/CiU34ncmYWsHBB1XrBvcrPuK1ieUQcKBmdhklhD
         0q6BP+ZSvxZHqW0D4TmFPCImcHemas32tSXAYUQ2N8k95mdkew/myGGbflWOVXgrx+/B
         sUWFTJ0G2pTOfBUgQBVO0n3QuXVR98c+UcV9ZzCd7Fdm4ZmdCey2V/K8zz+RJFFPLnaX
         3a2ZIqDTxVQUsRjmVTHSIQ18v3KCz13xlF43dN1sECmTJeoSvsHNAp2sktGpDIjgQ/cH
         wIjg==
X-Forwarded-Encrypted: i=1; AL+hErFK1U8WazdlSx2QbMaBwbkp5vLmCx5871+NeNrxJ7yarwYJWn8MZtLIkCZX8PMkGLyTimEdM6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z86dqUVOXZ9sX2LGDtezyWIyjPtaEjUzGSvd8LXkPcDDnwgUyOY
	P6lMJzQYuJZMztLj5QqgoQfjuFkePF9pnIYLLokW0d6SzVKhzXtEIwlog3OoMMjLadOkKGeaxhC
	fOFOM3IuRLk7tJ6Hyw3euKkSf2lv0rug=
X-Gm-Gg: AZFdTZeNMavLbq5FjefOeHvbhGZ6m9EVA6Ky9g8J8bOKGZ0msmnfRxbtAf3c88tdOF8
	H5uW7Y7sQ3RB5zmUioUbAmH3Gdlt6rMkMY5pmehSJ3TUEgOvrNkMKswa6eJdidfHinwyeE+65si
	RNp52DPpcj0f+4NsOoLAaLPfOCl5TG54VdUbbITwmv+cKkNqPleRUoXiJ/+X+BLmnYAJ5PBjkdP
	fy0wysJ8cynuhHz7zNrQlKvCr6u9jyWsLe3d7ViMrVxRl1n9evyHA3Ls4P3YZ1aihC/l9PkOvcH
	tKQg8Sh99u+j0+Dz7qUmXJaZ/q05dH0OlStEW8Clh7fOXA8OK01eQXpgY6V3uLRCy1kO88Y/Bgr
	hX6XDwhzPywOnQWPWk9C14ROAJq+zNa4GWlnOItM=
X-Received: by 2002:a05:6512:39d0:b0:5c1:b107:2bb with SMTP id
 2adb3069b0e04-5c1bc7e7d22mr13108941e87.29.1796282736479; Wed, 02 Dec 2026
 23:25:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126031224.430850-1-bsdhenrymartin@gmail.com> <179575176385.3135.13634272345163080513@kernel.org>
In-Reply-To: <179575176385.3135.13634272345163080513@kernel.org>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Thu, 3 Dec 2026 15:25:24 +0800
X-Gm-Features: Aa3M54qPTDl-kxeTj633Hj-rxMz5Z6UXJ0mgnSMMOunR6J_IVgVVzipjCG1vw2M
Message-ID: <CAEnQdOqRpG+XLwP5-C2r9kz4wGfKcNRoyUTVao+AC1zrZq2oxA@mail.gmail.com>
Subject: Re: [PATCH net v4] net: fix stale header length after erspan version change
To: netdev-bot+sashiko@kernel.org
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	yanhaishuang@cmss.chinamobile.com, horms@kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [High] erspan_calc_hlen() sets tun_hlen=8 for every ERSPAN v1/v2
> tunnel, which assumes a GRE sequence word is always emitted.

Fixed: erspan_xmit() sets IP_TUNNEL_SEQ_BIT for v1/v2, like
erspan_fb_xmit() and ip6erspan_tunnel_xmit().

> [High] A failed erspan_changelink() now leaves the tunnel with a header
> length for the new version but o_flags from the old configuration.

Fixed: recompute only on success; on error restore ver/index/dir/hwid and
hlen, so a rejected change leaves the device unchanged.

> [High] erspan_changelink() updates the fields the transmit path depends
> on as separate plain stores, holding only RTNL.

Partly.  The window predates this change, and SEQ now comes from ver, so
"new ver + old flags without SEQ" is gone.  The v1->v0 case still needs
the length derived in xmit, which touches every __gre_xmit() caller; left
out of this fix.

> [Medium] The commit message says the patch mirrors the IPv6 side, but
> the IPv4 and IPv6 changelinks now behave differently ...

Added NLA_POLICY_MAX(NLA_U8, 2) so an out-of-range version is rejected
before any state is written.  Kept IPv4 parse-in-place rather than
restructuring erspan_netlink_parms().

> [Low] The new dev->needed_headroom += hlen; ... is a plain read-modify-write

Fixed: READ_ONCE()/WRITE_ONCE(), clamped at 0.

pw-bot: cr
