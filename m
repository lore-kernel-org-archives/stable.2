Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229064;
	b=JIAAakqgIfCU4ndjeLW4odTZKTAL1iDFYCSPxgo0e4wNYVsBPOWckl5bcE7SNGKCEzP3
	 qYOh7WhYVpY2bISxnFH9J4cbKAk0InpkOTwG/+PTqQ7pqISXJGZ28QLZK1mAMkmsgv2Xf
	 jlM5/aJ8kK9dQ4Xjimt1FyBHUTaj7a8fqkVCFJZZbBBJM2uO4fUDEYDKgJDBv9kGZoV0r
	 I0bSdr+a5cRfUrF7gZEfdOsqgHXtohchzXf1HVjm02vL9F/3scxbfQOZ3U6oWo4RKgKDY
	 wMF8REhn36bW/ECEDdIv9b7OJvWP5BsWaV1b3sTIpVihFEhx5FvD+ZkBpGaGAuTT0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229064;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=;
	b=kx+Sq/8xeGaDRYhjfofNqz1yOyeoFGYhR0FqFUwZzuGQzjhuUXo0KzpqVS66K91q0Opd
	 OEc4v0nm4anGie0X/UjfnMMuihGbo0lvswBaDtuPUWru8HgyAbIC6k79HbZPW4ZEhVASx
	 B2DkLfZfbMZPl6AGGhrbheNwU1dHKvJqzBof47E5fdkvL2KdyQBNaK5HOPfVzZLQ5tQkS
	 puW3Dj4Xv0sDpBaUZqOu0kmHtGuPvuN43+Q3KMTN3f54xhBmrysvt2ffYnBrWttsZo9RB
	 kooR6MU3Fu/8TWIbD7L8olyeB4C3G0Ip9i6Fw/GVS13erbDWfyB8/vYTc5c8cAlt9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=uPY7EZA2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iPxIU2IF;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8315B606A333
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8315B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=uPY7EZA2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iPxIU2IF
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A202C1400113
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:31:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 02 Dec 2026 11:31:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796229062;
	 x=1796315462; bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=; b=
	uPY7EZA2F/VJpxQIWqEf0G9lMJkFhx/f8/KGXAqFC1NEc8ra/nBLeG1dL18X7bGX
	U5B4aMXKRP6I+iBPFFJ05QnabdMBKg0xsMq7cNbNeVhY7g/H1iDJMZvbu0jtC/QX
	y8BEizAlwfv/luJBXOIk2vdu+UDYEX+WhwKx5pDOfCB88gGkiajosKhl5kcmEhEb
	JRzoW779C1ptuRXcz+PldqGilmbdDPzZQ872PYxLbL6Y5AtL7gxt39UUicJgOreS
	96aXmqHhLRYAsQDIGesiIxYsvTytkrzuB9asSL9R3XnnplzsODjuxAalNKIHZkt3
	QwrO5lZCsLpQ4Ea5SgFU9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796229062; x=
	1796315462; bh=mj5PcI2WnTKT0/RvDmAwE3y4jWbZ5HCGfxXF25+HOTM=; b=i
	PxIU2IFYBiNMrRbUrMLYZaxJhV/kp/BGQxdrv+O0xycxNrUFJXM/JflbjhhSFo5I
	GBe9c2q8tF8AeFFkubU1gyK8SuU1iUg/LgLVCd0RsygVFCGGPXsTJG2Ax9/UOPuW
	PsppNF8Snwh+v64qYigiKy5ME0wmQn7cOvKrjD41yqXhFve9IHcNDLqMe+d/pw/R
	jDsQYWZWm/VgaWjUqlQtPyGd9P9RqIkdP8y2Tr4UPGZMfX/YfxJd+c6IlzBomGBH
	/XwwvbVveJoOmvmumTr5+nUrwN41sdOpT/G8NeZ3sArJA2UGQJ7uXK6KUOhPxKoz
	t6C00R/uMcR4tBS6JzBtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796229062; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:WeUyUbbJUktg2606AjK1l+vAUulbp/Rjbqm3bHfrV7Rdrpl
	HQnuLVRZN0f5wGBR80Z32jffO5hgUCPnMNm6TJ2+x2opCJwEt1BR5JxNPYpFpw0K
	Br3j9cV8oU0uJ0V3kh011sl248U0WTVuFZMi6QL9oDhNay4RSnwCG7pWP7dA44V1
	M5O8WJLvFcLKszsGLWekADen+V5deEPHOrlt7fkHOKy3f8Lz+KUFsmiKEZPwdSTT
	v/OufJ24/v/DKKpTu9Tm1k4EhW5GQvKNUACFhm4rc/ZQeEDerld1OiMn1SrdDCcc
	GrfzM/CHyx3jYaxBuYrjmqYoZhI7dFAMerQGFIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OH/l8e9oGeT+dgjdH3XCvs2o/cfLnqZETwGtO72DV48=:ExMo1GmGhxLOlzGEYU744yjRZIXCEqxUKSCdFP1c5hg=;
X-ME-Sender: <xms:xkcQa2WSYl37iBHlvPsnjgSeqstvKtC5cFWuK__QGRm54jWTY4g33A>
    <xme:xkcQa_fnuGRPUlX_PVSB61eplcdeNe0H8C6GruVFVG7b8_xSl8dP3kHZTpEZFdtmM
    2sVLiy_Li8wHOkWFaYvbX6fq4ppAmX6KdXxEoBUKC8IHF-tDfUERr5a>
X-ME-Received: <xmr:xkcQa6JjYxphQKuMRO_YGC-9-gT6UlE4Xs-T1-yPPnQrQ1PtlCfFRHSBRVfEgsGC9OdCwtUnD0g_3yb0SMsbQkYO4tmvF7g>
X-ME-Proxy-Cause: dmFkZTGw/XewOeUkQeAJnXerRBTRFvNKu3gs08OF8omX2P4OzN/0wL0widKVoh8YTN86RQ
    VAv0C1XwkYpA4dqsG0yhIKSeE/132Xi7kK2fyZMgrm6yL698cUjw/EDYTdL/ZVICyNo91x
    VPI19loR34nvRosYFj5upJEslm6F+hGvMsdXBvzUxmtHDJroNzKNec0uJF1go3I8V7xeyq
    aFykd4iQRe4v2LQRDxp5uL52VLr7JGWOuy9p9CX1YbL4a2kqnkcx3rrTsiJXaXTJnhuAZx
    ynn8rBQhzprUwkDbpHb3VJBxopBHvj6Ys1vcrx70O/W7u85mOaFs4BVi7XCrlfGq5ssTcJ
    fM/0FJZuIq3fraJYg8MZjaNHhNSPpxfz1CFzbRTPiRZLd73ljTlRuspPgvvGMe1Akm1/Lm
    LSkZC8O/g88fjV/gZZ6ZkAwhruP7eQAM4DXzdOsbjBSOPqZdjjAjs6hwq1H30kioXdXklA
    DM3GjogKTkhoWqjhUgQ/ak5DAInY70iuLfgM06zRKKaincF7oyKV2RhR6s/HOr9G3VPn63
    ggAzUOjya5d46HWf63HKvnapPX5M8zIZvBlxxOZUVbdqH3GC5OYa00CsS08mxmimsp3z68
    CXQ5EaO40iTGRtPChxD+vANcZKWJmhNWBr/dn6fJmo8mZGsVrBk/GVyiOglA
X-ME-Proxy: <xmx:xkcQa8wnrV6HfbyFtEDO0kfvgWGFUOa34NApp8gUnx_8mavGUwb08g>
    <xmx:xkcQawvwLIsPmYpQerMex7stdPNYE_uca0omStws5jVMv1AXCvFYfw>
    <xmx:xkcQa_AS9z6oBcnEcDsZRsSniMhEUsPc2A0w1dt0h8QSwuYAFoSfaQ>
    <xmx:xkcQayGXQtdIZl7DI4UlC_q9r3H9e8TRdDAbXV6mBWjzxFo1tQL2qQ>
    <xmx:xkcQa9dp8kgwNadnEWnafUwoiqTWQkWA92b-G-iRKeYbKQJoNgQemzu->
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 11:31:01 -0500 (EST)
Date: Wed, 2 Dec 2026 17:31:00 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the
 ConfigDMA buffer is full
Message-ID: <20261202163100.GH3157946@ragnatech.se>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
 <20261202151718.694973-3-hyeonjunhong330@gmail.com>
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
In-Reply-To: <20261202151718.694973-3-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-03 00:17:18 +0900, Hyeonjun Hong wrote:
> risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
> full, but the rppx1 block handlers that call it do not check the result
> of the write callback. rppx1_params() then returns 0, the remaining
> register writes are dropped without notice and the truncated
> configuration is queued.
> 
> Record the condition in the write descriptor and fail
> risp_io_params_buffer_prepare() if it was hit, instead of adding error
> handling to every write in the rppx1 block handlers.
> 
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
>  drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index 5c6018491160..a5f18aeb1f28 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
>  	u32 *buf;
>  	u32 base;
>  	unsigned int count;
> +	bool overflow;

I don't like adding a flag for this, and it's not needed...

>  };
>  
>  static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
> @@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
>  	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
> -	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
> +	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {

... This check while also setting the new overflow flag will return 
-ENOMEM ...


> +		desc->overflow = true;
>  		return -ENOMEM;
> +	}
>  
>  	(*desc->buf++) = desc->base | offset;
>  	(*desc->buf++) = value;
> @@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	desc.buf = cpu_addr + 2;
>  	desc.base = io->core->rppaddr;
>  	desc.count = 0;
> +	desc.overflow = false;
>  
>  	/* Fill params body. */
>  	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
> @@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	if (ret)
>  		return ret;

... Which will be propagated and returned here ...


>  
> +	/* The block handlers do not check the result of the write callback. */
> +	if (desc.overflow)
> +		return -ENOMEM;


... So this check will never be reached.

> +
>  	/* Fill params header. */
>  	cpu_addr[0] = desc.count;
>  	cpu_addr[1] = 0x0;
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
