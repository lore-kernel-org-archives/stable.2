Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427570;
	b=S3cH6lBZI7E/fUa1BuKGXiUVM3k96ybqbreCXFvwIwFM9+h1Ryj+wvRkIamVHHPdXkxr
	 e6Mt5D0moc0hkRXRPy8FwuGdqcd+kI+TshjfUAFFGsLvxhhHeiKivyMNdXPO906snTsZ7
	 HUmdtwBBYkDz1B2UuvfvDyv0lr4uwWwlo7EUzLPk0QlxuShWhcz58bmt7Fh625zyyKXy4
	 hVSTDt0fg+hNByyUezyaeeFPzyYx4+/N5mOQtotRQcxKQ9eJoMpmcgRZpHO/yqQf/OW+W
	 0uJAmcBkExnKPgwp3BjcIyU5sxca4/DdBFQcXuxDzGrYr8+4sEyGKnr7ynNbw8/PK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427570;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D21dGhweoXKoIc+1fh/1hf9sHtCJYmfT0h+DeLdCvPo=;
	b=Xhdz83wJ2ix6FnR8kKUR30Tl18OpjNxT/plhBnpDpCZrkzNdH5+lwWUhE5YucrJzsfSk
	 EiscXFAO6o6knpRlcsZPJeB5MRF2csLwWmxg8O12PFHrYB7NcIVxgyFvJA+XDhW8ymWWp
	 adGUIw6N3Td4QVDKtvzo3XVst/CE2zhhrQj7exVf4w1ihdcfM6wSfLAzOfS6RB8toETN7
	 6ODtMeXzaimU7ZcRk/50QXSTRFJi+6+UNvAp9fd6+I5R0np0xNKJugBpQmz6vxxd9cS5R
	 Q0Wjoowimv+Nqqz+NQz4ALH0y63TPXxGRsmPCqWsQEjK2+VfYzHJo44NJYoQog0ODkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMC33DLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C126606A320;
	Wed, 16 Dec 2026 13:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMC33DLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 456321F01569;
	Wed, 16 Dec 2026 13:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427570;
	bh=D21dGhweoXKoIc+1fh/1hf9sHtCJYmfT0h+DeLdCvPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lMC33DLrgNaQCjqnk3cQeij28EpepF4p7CL/xZ5GqbdW8rjqrI8AWepg7SZxmZD63
	 GGo/nwsf9EV4t/aV6EVRUSn6OC65YamYsgddoKk3KocmAm7t4YyWK6dXURUKhEcwkj
	 HY8g2rWBTHQymqABQlUfMSdqqjg4ld2L9lJjkJT+gMFNwG9IvGJUWwbHjyt1NjsJC8
	 hVssyC1h+ZU5vsQskxp8uTwEAqSSsfCcjixsazt6dcmukTAtfJGD3uxssGzjT0hZOE
	 5ytDQQzRqQTPCeaXk510NysQqnpcyxWdm0fzgueSuUCxEZk7EASoFm7SA2wMi0MBOq
	 jUnasTdkJTXsA==
Date: Wed, 16 Dec 2026 13:26:05 +0000
From: Lee Jones <lee@kernel.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
	Samuel Ortiz <sameo@linux.intel.com>, Milo Kim <Milo.Kim@ti.com>,
	jianhao.xu@seu.edu.cn, stable@vger.kernel.org,
	Siying Cheng <chengsiying@seu.edu.cn>,
	Xiaohan Li <xiaohan-li@foxmail.com>
Subject: Re: [PATCH] mfd: lp8788: Free IRQ with the registered dev_id
Message-ID: <20261216132605.GQ87716@kernel.org>
References: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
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
In-Reply-To: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>

On Thu, 10 Dec 2026, Runyu Xiao wrote:

> lp8788_irq_init() passes the struct lp8788_irq_data pointer (irqd) as
> the dev_id cookie to request_threaded_irq() and stores it as host_data
> on the IRQ domain. However, lp8788_irq_exit() calls free_irq(lp->irq,
> lp->irqdm), passing the struct irq_domain pointer instead of irqd.
> 
> Because the dev_id cookie does not match, free_irq() warns about freeing
> an already-free IRQ and leaves the threaded IRQ handler active while
> lp8788_remove() or the mfd_add_devices() error path in lp8788_probe()
> destroys the IRQ domain and devres frees irqd, regmap, and lp. A
> subsequent interrupt can then cause a use-after-free in
> lp8788_irq_handler().
> 
> Pass lp->irqdm->host_data (with a NULL check on lp->irqdm) to free_irq()
> so the handler is properly unregistered and synchronized before removing
> the IRQ domain.
> 
> Fixes: eea6b7cc53aa ("mfd: Add lp8788 mfd driver")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Siying Cheng <chengsiying@seu.edu.cn>
> Signed-off-by: Siying Cheng <chengsiying@seu.edu.cn>
> Co-developed-by: Xiaohan Li <xiaohan-li@foxmail.com>
> Signed-off-by: Xiaohan Li <xiaohan-li@foxmail.com>
> Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>

Wow!  Did it really take 3 people to create and submit this patch? :)

> ---
>  drivers/mfd/lp8788-irq.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mfd/lp8788-irq.c b/drivers/mfd/lp8788-irq.c
> index 476bda247ec5..359f4f445b0d 100644
> --- a/drivers/mfd/lp8788-irq.c
> +++ b/drivers/mfd/lp8788-irq.c
> @@ -187,8 +187,9 @@ int lp8788_irq_init(struct lp8788 *lp, int irq)
>  
>  void lp8788_irq_exit(struct lp8788 *lp)
>  {
> -	if (lp->irq)
> -		free_irq(lp->irq, lp->irqdm);
> +	/* The domain's host_data holds the dev_id used to request the IRQ. */
> +	if (lp->irq && lp->irqdm)
> +		free_irq(lp->irq, lp->irqdm->host_data);
>  	if (lp->irqdm)
>  		irq_domain_remove(lp->irqdm);
>  }
> -- 
> 2.34.1
> 

-- 
Lee Jones
