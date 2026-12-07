Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664335;
	b=nkt55SN27Hl9Fsd5dfXjdVun57MJ2+bs4lFhncfWHT0xJW++6kUcDLFux3eBOSQk/OUy
	 r9bJGTVUghM4UqPzNjejl34sXCi+2qguRPDmdJUstuVuhcKlNYvDCfd77d8YQvKavTlCa
	 Cyvxut2dl7C9IuVsgg2TvePGnOC5g7Q4RBQbHkWjdLC1rJqmHoefJLk78ugtlae/0jTgw
	 4t80jtjHarQGI86gbBK+cKuCNHEZjIEDTEv0mZhxZHwoW6tRfrWswWUaj9w6jPZ0kEQu5
	 khZo5ZvY2Uw9fBHwCadJGkRNDgdAfLv16Jdo2an8LFcArKOewfRePHSM8NNWa/yWqaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664335;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TG+LhFY4M3VhOhu12bPatM31ebf4lV4fc/D/K52aX+c=;
	b=VTcSQ8rPxFfk1+GuJrJZmNctLgAaKKkGH1LDPdeE0CkbbCcX6OvaLv3VVk7rbW7EN4NV
	 B3Lhyjv6QkNNIPdKDBME3j0vaWZIboVAR9et17iVwPHna6yi9VGWzcQTSNgLp2oJNwfvr
	 Y/osurWMZEF/NbbhVDVt1IJeRcNx7QNTdTe2JBKEinQ34CdZ4PJXNIPbMAxA7b/TsIB49
	 suw7bXG5mCGbogiJ1ns+DhugreWWMrqbWZScTroqOHIAi0os2cVHYY7THSgDXkJpMCD8x
	 V+kTH3xv+IFXqD1CIZueh5+dz1OeH9dN1RTuee1dB6VA4u6bE9Yx5GxzyHBwfr5hLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=WAv5UZYM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yZ++Lop3;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBC606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=WAv5UZYM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yZ++Lop3
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 32F0D1400140
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:25:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 12:25:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796664334; x=1796750734; bh=TG+LhFY4M3
	VhOhu12bPatM31ebf4lV4fc/D/K52aX+c=; b=WAv5UZYMew5rcarXk9amim4pS8
	sTvCNHl2FzQ7FVeuAhf7w20FfdzjlZL1VJcpTnld21q6NB8kHGbs1FdvsEiSczmg
	Haqhj89Fm2Pz6pY+M1VATqjsaqOmMNhed2bBoR/xUY3zgvwlsiP4i5kt0mvYUy7c
	ICxNozP6Qx8utw0fte+mviSVDc42YLKHLihS63Vd/H593212DF9nScKzh8PSWdUU
	X2AkamMSDEdClMqauhSJj4S1eOTp4wWofvBHPAWFeu8mxvTO33JmcrIaJsbuVCu7
	Ih6W7vl6c4v0M0EKGaBGYMJyI1tKU7fMqyRg/T+rYP0cgwJ+eQhIoMJORyVw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796664334; x=1796750734; bh=TG+LhFY4M3VhOhu12bPatM31ebf4lV4fc/D
	/K52aX+c=; b=yZ++Lop3u2vFIClurWjUNtiM3mU/kLaziCoCu8ZlOGL/sFJc6MR
	6PPKFyZoIjU2aq+ZE/G8gYdv6npVv9ApBDHHWLBFMeuuj8jFQ5AW2vLeP/shgPwM
	/IgemiE/e9guJn5qPpqb/KQCFzxa9jhAnhnjDYp6uzCILAiNySNUi0cDFpPGaGc0
	1nUQoLbARjRdzTwuVikqlX7bEW2dmiFrvZ7vE6OwTV5K07XZ7kzslsNGAIf+sD0/
	9kIT0txudOnXqu1oee5xuzN/pYfWH4Ufhw0C6H9lFw1HzKgTvo78JSpkBifzHMBe
	MXv6i46A6aSootrBX3f0bDHKtjdLCC++1Og==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796664334; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:E3ylzE5WeN1ONuNi2j9Ky8iaVbxqSxPs+zG9Kmc+s7sXXFL
	LqNvjo6IJ83p/5dOau936Sc7D7u7C86ap9J/50jWJQC+polq6a5acWoyvOHRpzPz
	IH0lSrGP8SMpYVMNXle4TmMrPxMPrLmI6+JygNxfhrBIxbVmmjnHzlA88mssYPz9
	ENOISctpAXN8m3Oet57YPUqsz2ogcWdhfuh70ca+7KrQoU+vH+ucegAPDCWwm5k2
	ZgiT2ojx4lVhMffcQPcFpSJ3HzUrqVGx4FHykmvS8ZPHunfr1hG4uNLgyjoQfz6D
	jgOrJNIY58BEkW61msaFAfEcTecf+PoDEeToedA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wzlDWOvqpnvuFe8pTeyQryq8LaQuSqOgZCxvtqxR1Hg=:6vSfquV0kKW9QoxuMoDAFhvBq11NEvuEx03Q2wdXOeY=;
X-ME-Sender: <xms:DuwWa6OiYwH0RkqXvF5HZq7jmTvsthU473UkJuWLRKTJ-GgsrdUUOg>
    <xme:DuwWa4CsN_Ic2hcwGMkBmLm7Ug0CBdNsQnwOctmPYBZPuG36C7ASLX96E_W15kz5W
    gVzoObs0hTMKYBDPVC33j8Ok1OopZs8Cefz5S1Bx_s8we0IFQtzG-F6>
X-ME-Received: <xmr:DuwWa3cwPMA5ltrOaDtP0HOaZ4hvZ0HQiztxDxnCINcP1SCYGGRG1Et1jwbzcHIsfJJs90NyN4Tb6yK32KI>
X-ME-Proxy-Cause: dmFkZTFiUAsdw7DGzg7Yfu1KNi6QtTYh+Sx7Nf3UlItexHv6V+B4ArBUna76pyd4qltSKp
    95lCro58lB/N9ACz1zGcHrQm1/PHx+e0TZuC4QWCN7uwBxI0VHJCGTAZ+/j+AQmvLQc4Rm
    /Me9h0aBsiXSkOiFZz7rWoMt6Qs6H9kGKTG32NAkL0Sy0rhpG4/5idInCQqbBAx3FmnLSt
    /7lTdNU3hDyUsTMrc3ng0+8yqvJ1Ts7uNXrbDKomEIWBX3PIQGiH0vZ9RlSR92fyYFeqMZ
    i/ObknTJGSPnEwW9K7VpJ2NBFGgrKPZC+VYw8/1DNctA4K9LwcZAEaxgyrJ58IvjUqoet0
    Nk2/v7gm1tAwgjLN83W2VMIo9CEfny9m6JuUtet6Gg039AMpVaErWTe7SqA6qdVlV52YOo
    AwMOarKMNRkzPCW/fLI8GGSWaq31LI32cFpwF09wHprGptcvKQEqc3IKJ1RNn7PP7YMz23
    Jd9Z5+43iVDnTL0/LTCYxfIC+hGRwzzZftBySdex8SoM9sfdZts7+JLjrdOFFGlwCdBjhT
    Zor0vduBdAucdt7TrMwBiC9ryAtsV7yJpHoSosSbDMsxRhfdP5HXEjefbbyZe6YbUoiLlg
    SHZuHOIoPCyQBqnoFwaS/ec9IjYwFEvzWMipdpVNsetIqg4XoYvXhTsPLS3A
X-ME-Proxy: <xmx:DuwWa3OqyEGDj0hGpSFksMOYg7S_wJWYwxCwOOIlBo6CDFf84N0KkA>
    <xmx:DuwWa3Jz1k_7U3hD0iIKWbDw5kfHKIbwQMIrn9Sx0MqfS2yetk6KGA>
    <xmx:DuwWa3KR19PTZSwm-YZAtTLNOut-w_DYiMdq2nnJx2emKj3hpRR_CQ>
    <xmx:DuwWax6qUFPDmXQsCwyHd4hRPuimc6iUUEfYWsE3yavOf5suVR1Vcw>
    <xmx:DuwWa1ad8K6EKD4FT7rwJqn8IzpE2ls2j-_mfjY8hfrvyE00t45t_FuY>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:25:33 -0500 (EST)
Date: Mon, 7 Dec 2026 09:25:33 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yedidya Feldblum <yfeldblum@meta.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
Message-ID: <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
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
In-Reply-To: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>

On Mon, Nov 23, 2026 at 10:07:04AM -0800, Juanlu Herrero wrote:
> Copy fallback can return `-ENOMEM` with an empty freelist even when
> reusable buffers are queued in the refill ring.
> 
> Drain pending returns on an allocation miss and retry once. Drop
> `alloc_lock` before draining so buffer returns can acquire it.
> 
> Link: https://github.com/jlhe97/liburing/commit/0509277390db1e25a340b7b5bf5dedb158c702f3
> Fixes: bc57c7d36c4c ("io_uring/zcrx: add copy fallback")
> Cc: stable@vger.kernel.org
> Suggested-by: Yedidya Feldblum <yfeldblum@meta.com>
> Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
> ---
> Drain queued returns when copy fallback runs out of free buffers.
> 
> Testing: premature `-ENOMEM` after reusable returns, 20 liburing trials
> per arm:
>   7.4-rc1:         20 before, 0 after.
>   7.1.3 backport:  20 before, 0 after.
> The existing ZCRX suite and regression use loopback `ZCRX_REG_NODEV`.
> 
> Regression test:
> https://github.com/jlhe97/liburing/commit/0509277390db1e25a340b7b5bf5dedb158c702f3
> ---
>  io_uring/zcrx.c | 39 ++++++++++++++++++++++++++-------------
>  1 file changed, 26 insertions(+), 13 deletions(-)
> 
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index 6d7abb1636e7f..35ad924970064 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -1517,17 +1517,12 @@ static void zcrx_return_buffers(netmem_ref *netmems, unsigned nr)
>  	}
>  }
>  
> -static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
> -			 struct zcrx_ctrl *ctrl)
> +static void io_zcrx_flush_rq(struct io_zcrx_ifq *zcrx)
>  {
> -	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
>  	netmem_ref netmems[ZCRX_FLUSH_BATCH];
>  	unsigned total = 0;
>  	unsigned nr;
>  
> -	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
> -		return -EINVAL;
> -
>  	do {
>  		struct zcrx_rq *rq = &zcrx->rq;
>  
> @@ -1542,7 +1537,17 @@ static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
>  			break;
>  		cond_resched();
>  	} while (nr == ZCRX_FLUSH_BATCH && total < zcrx->rq.nr_entries);
> +}
> +
> +static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
> +			 struct zcrx_ctrl *ctrl)
> +{
> +	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
> +
> +	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
> +		return -EINVAL;
>  
> +	io_zcrx_flush_rq(zcrx);
>  	return 0;
>  }
>  
> @@ -1656,20 +1661,28 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
>  {
>  	struct net_iov *niov = NULL;
>  	unsigned area_idx;
> +	bool reclaimed = false;
>  
>  	if (!ifq->kern_readable)
>  		return NULL;
>  
> -	guard(spinlock_bh)(&ifq->alloc_lock);
> -
> -	for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
> -		niov = zcrx_get_free_niov(ifq->areas[area_idx]);
> -		if (niov) {
> -			page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
> -			return niov;
> +retry:
> +	scoped_guard(spinlock_bh, &ifq->alloc_lock) {
> +		for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
> +			niov = zcrx_get_free_niov(ifq->areas[area_idx]);
> +			if (niov) {
> +				page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
> +				return niov;
> +			}
>  		}
>  	}
>  
> +	if (!reclaimed) {
> +		io_zcrx_flush_rq(ifq);
> +		reclaimed = true;
> +		goto retry;
> +	}
> +
>  	return NULL;
>  }
>  
> 
> ---
> base-commit: 0659e44ce739ecd856164c75a5325b7959a2921d
> change-id: 20261120-b4-zcrx-fallback-reclaim-39d7a99f71dd
> 
> Best regards,
> -- 
> Juanlu Herrero
> 

Hi Jens, Pavel,

A gentle ping on this patch. Is there any additional testing or info I
can give to help with the review?

-- 
Juanlu Herrero
