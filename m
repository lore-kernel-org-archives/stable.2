Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426216;
	b=4x/UD3B7MpANsv6aMwjBzGSeAM9ihB9vjz2oPZfNonFel7t45OFR5F/LV2kHcFkQ/n8O
	 15/GnjSzw3N/IJx44khOb3g+kHm65I4BdwxWFGVtaKonoUl1tFCwiE3AzDFemeuXlpxie
	 3qDeVKU7VlnEsPv0uAT4bGL5/kMedj6wgosVdpHrNICK/Kt61Bix/DgyuVJZMbkmLzUed
	 vgTSC7IU8dZ2jV+tjuvJIYKDXYB4/yDDIxh9YymQCjY6Kf+qceedD6t4gOVAd5vMt2Awo
	 gFJdN+bxZ39ORyleT4n4mrK/b+M2YHU5ho4F3lN6z95+rh7QUH3u3BevfII+kOOMX/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426216;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5A9yYxgUJQapqAmvZDDRQ3+aOmxPEhVfzNyBmADlUM0=;
	b=WVYQDWASmQAb5+AcehhdLutfNNibCI4IsJi+cdQHn0lAIzOLdH9lXIdEGih6cNV82iWN
	 mTLgAoFxIeylOAhANEWwlP7wkK8qgXSeAd5/eWfJU2I+xcssPGxqaMLg5GTnTXw99D2J6
	 4EsyfepwFoJVcum0XdZJ+dwSIPAREpUK5tM0oxU/Rs+TftBrIJd4c0Cib8YisAkQDt4F8
	 aci/yUeE5wBZY9/dvOxLf9EQfLWvmDgyZC2DiCNPqmznTT+IspyldubJmI+P8Qf+2beES
	 vSjdpmO3At7Vrbuw14GB54vCPxm+N8isd1niopGYGQ36b5AdQ5s43/ICHSyMcA6eZ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=bHsSXspy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zydCuNCl;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A33606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A33606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=bHsSXspy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zydCuNCl
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id CF41E1D00155
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:03:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-08.internal (MEProxy); Wed, 16 Dec 2026 08:03:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797426215; x=1797512615; bh=5A9yYxgUJQ
	apqAmvZDDRQ3+aOmxPEhVfzNyBmADlUM0=; b=bHsSXspy2hmwQjjvizS3nxvcaX
	G7y3GC+IYJ+LyiN6hSRvZjOWOdmIi9fdPFJWiXstvYiB5fvAjteduAgUblOHWKyq
	E9f/7Cnxylf1GQVWMNgXHAd9hZc0YwNN7ViadY0LE9G+46bgk0cr/HUHTqGPGB5L
	U7y3RSxo+coVexJB3LtlbGvkvKkHkJNUG/wBz8AmVFwB850aP6YFt4AkOUc1rpAQ
	pPdbWylof+7GxWEZtLAQxHNo1A1Q39PLfpYnUts6kVe/MB3SH6g/p4+4Zd0wQxYI
	MiVXJ2e2EH0TudYwaL/tDNgjVWaATJq33Qyx8ZDB8vh6zkhLpPssFftCgW9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797426215; x=1797512615; bh=5A9yYxgUJQapqAmvZDDRQ3+aOmxPEhVfzNy
	BmADlUM0=; b=zydCuNClxdbuSiKs1i6YX5LIJiWYAWup2HukhG+x/xXPxkYaF8i
	2LV6fibYZbbf/HYOcYu7XMOT5HeN9PiCSKQkdQouG3DxAHg4CY3I585vHZhFqXYJ
	f3RedCabJS/gNiahTdW5tQS44nJ0OdGaIopBUIzyvF1CcZ9kpTvqWv9exCDwRGWs
	tCOBr84jwUJSAGDFwk4nn23Y3282m6XGmw5rowjecow8siwI67T69qtFcJlAWl/6
	tCTmUMLQ6KnbRSWQ2ySELYTSHZcJAyuSahjdg5ZWkV9FPhSlCQnDF/DGnqEHugzq
	NkZYtEau8ak/xp2RpGkikcP5Gj+EuwJGH+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797426215; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:OZLY3un0g8vnz/ChIrWUkXlQ8eq2MUh4xFka69qcsO37Z0N
	Nq4WqzPFFpfgBXAf0nruTOPZ3iVk3jN7O1PTWDxmr2KM3Z4sl6OmlNBgSBqZ4EvP
	Qqp0HqcVPyC+KrM9NQw3AODhKFrChTikEN41f9SUQ2Gw3NcSRcNdjQqVsQHIsS2K
	VXYmzJUeWQkjH/4kKLQXMl2Ws8liWdezUq/C/zA3Q2yM152OC2vS7u4jX5oIGTRl
	NZjrJhl2ZfHC2d/My0IXrIQna4200XiqT1gXHfvC75/+GHfqHUp6wt3N4dl2Shk+
	RsUFliX4DByAK/NMzwZ47hYIC4BiSJJ1lS8Nz3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:87hUdlnFT4C+sX1HvT+PBtG834bqiDgJP7ft9ew8gEA=:ChQ9VajM05NlwXu9QfK6aT1Ud/GGaX433UPNzRTQLDo=;
X-ME-Sender: <xms:J4wia4SIlYUA2EQoUrmQFA9rYQnYZNsBAQFZv3-2Xhlk6kW_jfLJ2A>
    <xme:J4wiaznGIWRrP7yFOnDNkSoiIFnUuUylvFeV1EKMKPzdAQbMiECkra-aWlKtJ0WrV
    of6OeRmnejkgIMIz2MaINHy6x-Fgqh4w9mz8s6fvwIF0ThWy9s>
X-ME-Received: <xmr:J4wiawTSRdI_tRRcAHvpFrsKCPvD8VQxLhCu85nQu4RwXwnxHdeq8rQ2le49SbW9qvIPHoLLppCdXH0rGkst1ZQ_>
X-ME-Proxy-Cause: dmFkZTGycvA8sn/+YTQLn02re/ct6Jx3H9fkzRnOEAwxMdfO1Y/hkeou0lvoLF/TbDdp1R
    D4IQcsCZrGg8kHAm5RNcrNd+lRGzaJyUXRDrOelEnzDCFoVS83zPFmapY9D0HxLNNdJhxb
    VfntfQ4BDFgu/BwYp7bWC1BId7d8sxWCEZ8m/vfRy70YGKSVWkCH0/duPYKb1TUwW/KL/R
    evABLZE0q7Sfpnf/UBvkj6C73D+4eIvCKrA9gQRiiTo7vHlSZ8KpOM7eWjHZl0yuxIbcB/
    XNeWGmAs3zwecuE430GBlGWW2MN0jJMhMsuZiu21fwnZ5Ashmi/j8CsTrjUlcNgJyqN3ty
    a7P/RlmL7B04xf5gPW7crAMXhvqAqXRx3rNtlMJhfKK38+82xsaIE5tLLH6838z/lqYgd5
    GcPnkPpQ6b9zwyKhdhuTTq/furekAXQE6u5VnnJ404Z2zqjwtoPpCZ9D4H8kqbI5Lyy5OH
    btBf5qFSowAl5e5wGK3A2kPRUvOtxDODg5jRttgZWFUMfrAEImttRQvloQrwLmPBk6mQ8H
    Q07PMFOOMVVtdg7aSLooNlt5EJbnR1H2I5rrSSW46tZH/zqpngEuQ7zL5WQGQabBWw+8t5
    N2QgdsWrtHjwdOICJffq6wyrGzAsJO6g7oOYQ1E3ZdaeIty+0atzqtCmWOFQ
X-ME-Proxy: <xmx:J4wia5NRsKTumJyJC3tlmu8gHaOxLQAZjDeDWo64RUoA4CVRmwKo0w>
    <xmx:J4wiaxXhy70Oi22oYdIBgVmPpaktqyWFfp6upeGs6Vd4ZL4wHqF_dA>
    <xmx:J4wia4eakMzcxcQKIdCRrVbpR6Wkaq3QD0cVVDgyb5dwM3ntiAg_Cg>
    <xmx:J4wia1uo7S1vX_vrC9nG6AKiwoWIYPfK55dgyEZ9BlrXRjNyqKTCHQ>
    <xmx:J4wia1NJooqc4HOtir6HCxjL7w4Syjrw8oWjSFJUB4xDeXtuXgVKIJzU>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 08:03:34 -0500 (EST)
Date: Wed, 16 Dec 2026 13:50:11 +0100
From: Greg KH <greg@kroah.com>
To: Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
Subject: Re: [STABLE] KVM: arm64: pKVM FF-A security fixes for 6.18.y,
 6.12.y, and 6.6.y
Message-ID: <2026121633-copilot-quack-1bc4@gregkh>
References: <20261216120148.GA1826441@kernel.org>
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
In-Reply-To: <20261216120148.GA1826441@kernel.org>

On Wed, Dec 16, 2026 at 12:01:48PM +0000, Lee Jones wrote:
> Stable folks,
> 
> Please consider the following upstream pKVM FF-A security fixes from v7.2
> for Stable inclusion.  They landed alongside the two arm_ffa driver fixes
> (b4d961351aa8 / CVE-2026-68400 and 3383ffb7ef93 / CVE-2026-68401) which
> are already in Stable, but lacked Cc: stable tags:
> 
>   8c6db30d7952 ("KVM: arm64: Fix bounds checking in do_ffa_mem_reclaim()")
>   a6b49d27c179 ("KVM: arm64: Validate the offset to the mem access descriptor")
>   6a7a181f6921 ("KVM: arm64: Ensure FFA ranges are page aligned")
>   2bd3c6c702f3 ("KVM: arm64: Zero out the stack initialized data in the FFA handler")
> 
> In particular, v6.18.y (b39b08e6bee8) and v6.12.y (6e902bea625b) already
> picked up b4d961351aa8, which changed ffa_mem_desc_offset() to use
> buf->ep_mem_offset, so without a6b49d27c179 pKVM reads buf->ep_mem_offset
> without bounds validation.
> 
> Applicability and clean-apply status:
> 
>   - v6.18.y: all 4 commits apply cleanly
>   - v6.12.y: 8c6db30d7952, a6b49d27c179, and 6a7a181f6921 apply cleanly
>     (I can follow up with a manual backport of 2bd3c6c702f3 for v6.12.y)
>   - v6.6.y:  8c6db30d7952 and 6a7a181f6921 apply cleanly (the other two
>     fix commits introduced in v6.11)
> 

For KVM patches, we require the KVM maintainers to add the cc: stable,
and are not allowed to take patches without their explicit permission.
So please get their signed-off-by and we will be glad to do so.

thanks,

greg k-h
