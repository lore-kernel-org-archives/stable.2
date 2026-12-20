Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776106;
	b=0u4hN0t1HX+SpbIF3AMweSn1+Ae3kYPMAPs609N2m4+cvzF3WP3tOZ+3L8lZCkDY5PMU
	 e8oQEMl1xxSuhju1L+cyj0nrokIgpcNMt7kt8FFwNpO9JPym+ga8vUFtQHNeQAd5+z+8J
	 VJ8/MLAf0QR2XH3LFuX+V9aYrij27hi8mZzqGFfLttMEieFvZa+4W4ETf0SWBTcre3VVj
	 mplj2OGQtJ6Xp5e9CODXeDwmA3lwRNtdNqiuiXwr3J5fsvwITQqPruOhGf1wPMGHpzciR
	 upTETMeQzySfJGN2pHQ8XP8LQ0AMj5Wttdgg+H6toUb5vq7oWLyYzCBZer/bNMPqUYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776106;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PgLEtZ2gAI5VZTR5mP+llyuOOYbCTlye2orhPJYk9AY=;
	b=k+Q7N/NF0E9Gss+gUnQ2LJm/tzwdSuAS6A2stdW9st4fm8XhDOY4Ur4JEedVYnij5ZGW
	 +O9N1XnibIbyvFeJhRA65zPM+LlFtfiWKVmq+pVnddxEnQUePfxDGzP/Km8aW47uvz3xL
	 xUZUkTcdluzqUrmkohEhSvVuEB6XXUJymTHPASCSeVj3E0KBWT0LzhgePyVbHcKdJpacg
	 XlRlHwnMKj8OIopDjkmyaNzDxV4HLI7/N0ZmJlQSmv01l+rim9tS49RbMrQMyZI3OtCEE
	 xSchBwD4G+pG0wSS4lTfjaKeQm8sNYBLFWzaRtTdZMTgfPlVWcMeIw1b3JqMU5hIjqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ohHOQPWD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QLB8UyoM;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9603B606A334
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9603B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=ohHOQPWD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QLB8UyoM
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C2E281400421
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:15:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 09:15:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797776104;
	 x=1797862504; bh=PgLEtZ2gAI5VZTR5mP+llyuOOYbCTlye2orhPJYk9AY=; b=
	ohHOQPWDWIStnWg0aIKEjrwpfo64LKacgK9SWJ0gpip+BAQLFnehof4OYIp6Bc6z
	hHlgZYoa/z2MKfIrGySygPu6oq5E42kPTEIE/z5Ssygi+kWmPI2tfjVzSO2eUzem
	rLOH3BYccb1UipWLlQcfr1rqmN8Mz2VmyolpFy7pg1Cye1AOWwIN2dSbnSe6GVJk
	tGM9Q74T+zFMdilaQG1OzJybyUkNvWZ9b85CvLY184wQOKMgVJNVMqt0VqNKRryi
	CH5CHOqYDtjkCkCc0oXjRedIdJ0t2op/95Ib5YQr0NkNoxR2RvbS7dLwoFLjEVOD
	/+2OhtC8Zk1VyaLQ4jaY2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797776104; x=
	1797862504; bh=PgLEtZ2gAI5VZTR5mP+llyuOOYbCTlye2orhPJYk9AY=; b=Q
	LB8UyoMg4QkJR85J9YHpinu1hARe4vVVbDNA5wMG3PwM1gzA+tghIw2XC/tf83OB
	x5stnO9JShZ2P+e3XVQhGJm+r7IuMazQ0v/G7idHEQrNPpBMY45E2b5LNijtKyh1
	Gpwtwxq9LJeBlOdMKCiBRBY3xLLulxCGJNzMNdU42FeNUjc1OaPQQbIHT06rUWAI
	q2p5jXWEpIxqmoHmyx7kJDjVprbpwqs0PteQnXR7KDx54Xxv6n96mKWpWelk1d7u
	2AbMeW1PB/BtA1b9+rLbPFuXuntEsiCBvxshUyiSOCf2Enjkts+kEWiyZ/nU/mkl
	8neoUGvavvfhko1cjBtWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797776104; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:wGZP02y24WNb/B8ZbhIy9EJVRKBh9w9pBXM3F0N+LIxMsIP
	gby3XiEp1Cp9h9hPKdP99t04LEu77OSx2KJRMuG6ZsPudmXPhR7AX0ReqaDb9Xvd
	igkbHTZQUUqLIjmVuqJHfRwPK/MRK20fX+hLiDTB8m1Xnicdsgy2Gm4XJDqMQ1fK
	KX/KJzQGiWdX2hlJ0yUU1QKSKKcxJngKCTOAPjikUDRXXrZffSQj9IrCWV+3GYWb
	Sl9Wsome68CBtp9qSzGpRYuKMcExaxIJ5m2QdStArNITRl/IWh8TJY/t/4BtU+Ex
	swl5cKklyegZHaJazOgP69ftzUaMYvNT/JR2Weg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GoaF+PVOXTOypnjpyeQrMfZKSuNWTdk0rpRZohXJ1rI=:iVm865DyrtjipiTEGOV5NkSVsGNk78SX8Ujj/eUwcS8=;
X-ME-Sender: <xms:6OIna0ZoxJdJUp2eC_1S1UjPJtZUXnbMzzNRlEyTWo9eIOBk7-D1KQ>
    <xme:6OIna8Qe9W--uQluO6Gk3EUcVZQNv3a3Xa4iCItvyjDNCWO3kGmY9LJCpXnxtHVSD
    vpDLvjZhOn42vbSLPRlGZhzIpo2z7ie5QZ87rOf5fmepRm94vESDq_9>
X-ME-Received: <xmr:6OIna-vmPkdRbP6Pp_lGYVXtKhfzNNcUj0eYesY4n0nAGg9ax4PfCGEi-r5AUsOb_8FG7ZS0uX7wjBO2ESxRt8yNxSouJPc>
X-ME-Proxy-Cause: dmFkZTEvDQ3hNvEAZiXZznqxwFK8JijZQeBYvbgvH+iVTRncI0ZL4cIGBf2SH/LTJC5rvV
    Xn+whDFLfIP1nbeQ0ZBsexayoEuJ5slKmRf/G0sOReqW0izHLPBKzv71NGAMdsVxY1nc++
    +TprInGfQK94NnL5wB4fxQelZ5CbgBtcUBYFwF1YhY99PHu4t1hv8OHQB3IPqApvinnj0I
    EtNXctu1YrKhJyDyzQrMbH/kEtTo/Gg18bi5PptBB0XfcaFFdNbNN8KFa81LZkhbvS7r0c
    PvmOn9DiU8FzRZ3tu5t735hOWhvnbmmExXOjwaYhmXrtcalkRXa8ULqL3wYuWKH6I3Y/gz
    ZCwhK7UANX+nAOb1BC2K0bO9OCMzU599ogx21mKelVf/IsbMcfpxEXz0xyYCKiibJj8wz7
    fAmR/gXiLcljwZgbrJ+eFYDjTP3Q44aT+BdZez/xH6HnGVkEg7L5tI/BqFyZbwXJ1VFyKT
    cV1kJu9RqhY/4JYLW1DgOjO9oaTqIRsPy4OIN+ssonPp9V0YChivG7Sx+HXclo8Sr5Txrn
    NUR2nUSqfAnKtHPF3dhkNwVP8JdacCaYiODz+gWJ+83q0pv0tr2WpNrDUTOPLkCnDPmxO7
    t3KfEBTaJHrRQ5w6yR0yu9THA9QpqyOqLgqvowX22YqqA16gzPBp9gFzCX6Q
X-ME-Proxy: <xmx:6OIna-GjYwXPSzMyNu93xBBaYnbFRqI64VB8suedUmprOAr7TgOMfA>
    <xmx:6OIna_yithOOx5U1qU-v0VMaEp5OIF9ZizzxUkhJwnEI2I0BB_-Lbw>
    <xmx:6OIna43JiAzWu13Qww7uj5kfSguiXZWgMwkDuti27e7PRbSEcbgUoA>
    <xmx:6OIna_plGsduyDzTNbEPF-4QQBPMn7LZlCwa8RGl_R53KMaLOG3MiA>
    <xmx:6OIna2G-uYYF-yHOG-Me1iqj1EvL96hsNVlZnMsfZwNH52ARY4ccFcnf>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 09:15:04 -0500 (EST)
Date: Sun, 20 Dec 2026 15:15:01 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: rcar-isp: Fail buffer preparation if the
 ConfigDMA buffer is full
Message-ID: <20261220141501.GP1104229@ragnatech.se>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
 <20261219184950.913310-4-hyeonjunhong330@gmail.com>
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
In-Reply-To: <20261219184950.913310-4-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your patch.

On 2026-12-20 03:49:50 +0900, Hyeonjun Hong wrote:
> risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
> full, but none of the rppx1 block handlers that call it checks the
> result of the write callback. rppx1_params() then returns 0, the
> remaining register writes are dropped without notice and the truncated
> configuration is queued.
> 
> Keep counting the pairs in the writer once the buffer is full, without
> storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
> the count is above the number of pairs that fit.
> 
> As the result of the write callback is not used by any caller, change
> rppx1_reg_write to return void to make that clear. The rcar-isp writer
> is its only implementation.
> 
> Not tested on hardware. Build tested for arm64 with W=1, and the writer
> and the prepare path were checked in a userspace model built with
> AddressSanitizer.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> ---
>  .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
>  include/media/rppx1.h                         |  2 +-
>  2 files changed, 14 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index 611dfbea52ad..1385d070f88e 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -503,20 +503,21 @@ struct risp_conf_dma_write_desc {
>  	unsigned int count;
>  };
>  
> -static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
> +static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
>  {
>  	struct risp_conf_dma_write_desc *desc = priv;
>  
> -	/* Bounds check */
> -	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
> -		return -ENOMEM;
> +	/*
> +	 * Increment the number of pairs but ignore the write if it would
> +	 * overflow the buffer. The count is checked before the buffer is
> +	 * used to detect the overflow.
> +	 */
> +	desc->count++;
> +	if (desc->count > RISP_IO_PARAMS_MAX_PAIRS)
> +		return;
>  
>  	(*desc->buf++) = desc->base | offset;
>  	(*desc->buf++) = value;
> -
> -	desc->count++;
> -
> -	return 0;
>  }
>  
>  static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
> @@ -541,6 +542,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	if (ret)
>  		return ret;
>  
> +	/* The writer can not fail, check that all pairs fit in the buffer. */
> +	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
> +		return -ENOMEM;
> +
>  	/* Fill params header. */
>  	cpu_addr[0] = desc.count;
>  	cpu_addr[1] = 0x0;
> diff --git a/include/media/rppx1.h b/include/media/rppx1.h
> index 2e761046db38..0ea4c7e41265 100644
> --- a/include/media/rppx1.h
> +++ b/include/media/rppx1.h
> @@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
>  
>  bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
>  
> -typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
> +typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
>  int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
>  		 rppx1_reg_write write, void *priv);
>  
> -- 
> 2.34.1
> 

-- 
Kind Regards,
Niklas Söderlund
