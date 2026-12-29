Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546574;
	b=UJCaLm8J+mAhQghN/L/BXletsDjspY8uFHoSEgDxmObjIy04Sfn9U1OUiyen4hwmTMU5
	 YQNMGq6wf8sF9GV4DVJP2ft6LRQLsNZKH4xRYpYPMebknt7qn92NXJVZ+FirjfErEGRL3
	 MszNJBLln0nS9FAXKers1NnGVFgH6Vjj2iXwBYcjAMCGkGdXCQj5p6rOnA1n8EW7tNX6k
	 ZaC1suSUWNZaZlCK8BYYrvLkqCBfRCSahnLKwvIVPxSdVTFrQ/A50fudnmnQEDbNnB22d
	 sd+dfsA1KjO3Et5gq8tCTeXBXYUCnex4yJE0sIOg/XGia0TW1fOutEYjKsdJIlw+yhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546574;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=k4CEa15tY85G4C3Hc/+5aC/x09/Z3RnvQIqr2VFrIrI=;
	b=at6Pcmh91sCYlqzm1K0CNL/+3KbTA3Vez9m+7DsvOpx5bP4qaWC1Y9/ijBkd7Gow945d
	 gVNnLOurggVC8MZzA7vW5w9hxQWeR27cAwDxrBHaA6mRQIJGmkBd3414uPkJOSxzY7Hp0
	 IQmlHKlnecpzCpMo2Gdwsks07cOserxCAUP4LJAJXSGq2zzV65SfV1dzfDELZofbIXTWK
	 SQtvSTEMTS8wSr7Y1VUVv7BzU5kd3qd7uu3iKfBef+kqB5ZRiP0bDyeD2WxdmwgvVN+VJ
	 5MvEKNvFuFqJI/wnKIz5JLiUnuYHzC2JhZM8njmHqcTAAFXLQakxThiQ6TNMc1fiSOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jzmz5jj0;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66855606A697
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66855606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Jzmz5jj0
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7gxRzIy; Tue, 29 Dec 2026 13:16:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546573; bh=YtswsJLpMC8MTLGdPFmOhPEZWV+Rso4+XxrV5g7eBQc=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=Jzmz5jj0Q7Sg8b8Yryb22EfE1iTjxiaxSS+7alxCbKet5u6ha2XT18UYnqcAqrRW9
	 jtr9zCRN9DEJpywhCoZ8cp1+7uYnR7qGinFhEbBA5RsIrFXDQJ3xI0gP0makqHpAU1
	 l59Z9jErwKrNTBWEOJO1V23moxXfjxD88hxl6IbWay6GGtkW4EGbEdkBXfcnG0t9mR
	 fuWAm8cIb6bUDI8Uf3+OXw488CxAbCZmFVYCqVGDjQm9uhbkIziS3fCWHJa926fnOi
	 8vedo8yA76Gy02smmGoQpYjwCDbJHENXsEADlZSeqyCcxB3R0AYG9g0nSiI63uUEeW
	 RgHpZ91cJzK+A==
Message-ID: <b01b8eab-1b16-415c-98d2-8ba3a6b9b277@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:12 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 4/5] pps: generators: cancel TIO timer outside spinlock
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-5-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-5-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfD8NHUC0VD8vO7ZLIjgQTVri3/ALcNG487j3hDs5YK7S8EzspKaPXyNe58vsypBZ1q1N8HigiQdiDzrSnwQwwntRl7l249Mvoepl/nZI4NwvzSa2Yc0C
 OzLaEjmIGHQwrLKo8XpMeXj0CstcR33DUyWWGbsJ1Fxt9/ygBHRNbXtr/WRqRl6bak0RtUzvY8nXdWsuvm5TZoVW8KMLXj9pzb+o9O1WmgIDrtqzM3GcRJNt
 2/DCFZLsr7i7zbfyRcUXFzsCM4UK4O4iC2IvUIPV/6T0OM2kkGj0T/B66FerZPzGlH/sZ4LCuwsATaLTkX2NE1TEFvrHs4FCzRdYl45E1CaZNxTax9T6Pgy5
 7cDhL7TgWb87SIguzaiXfE/iw8jcTcoRM+jscMiCELZqHkjZQ8N3WGMzBKSQcExN2NdSJJZrHLiQFm4y06suTsFGLmQkA+5evCvMxFEqWG7jnvStXNd75KGS
 0lDrr4gwqxLBjvcZf9L/zIvRrKfNXp4QJrFrbnje1NpISjKPd+l43EL1kstagIb10dfUGvBD6kH0rLPe9htbksCeol+QZJKl1d/fvA==

On 24/12/2026 17:59, KhaiWenTan wrote:
> From: Voon Weifeng <weifeng.voon@intel.com>
> 
> Disabling the TIO PPS generator through sysfs or PPS_GEN_SETENABLE
> can hang if the timer callback is running on another CPU.
> 
> pps_tio_gen_enable() calls hrtimer_cancel() while holding tio->lock.
> If the callback is waiting for that lock, hrtimer_cancel() waits for
> the callback to finish, but the callback cannot proceed until the
> caller releases the lock.
> 
> Cancel the timer before taking tio->lock in pps_tio_gen_enable().
> Use the same ordering in pps_gen_tio_remove() by taking the lock
> around pps_tio_disable() after cancelling the timer.
> 
> Fixes: c89755d1111f ("pps: generators: Add PPS Generator TIO Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
> ---
>  drivers/pps/generators/pps_gen_tio.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pps/generators/pps_gen_tio.c b/drivers/pps/generators/pps_gen_tio.c
> index c6d41fb2105f4..30b5682642053 100644
> --- a/drivers/pps/generators/pps_gen_tio.c
> +++ b/drivers/pps/generators/pps_gen_tio.c
> @@ -167,20 +167,24 @@ static enum hrtimer_restart hrtimer_callback(struct hrtimer *timer)
>  static int pps_tio_gen_enable(struct pps_gen_device *pps_gen, bool enable)
>  {
>  	struct pps_tio *tio = container_of(pps_gen->info, struct pps_tio, gen_info);
> +	unsigned long flags;
>  
>  	if (!timekeeping_clocksource_has_base(CSID_X86_ART)) {
>  		dev_err_once(tio->dev, "PPS cannot be used as clock is not related to ART");
>  		return -ENODEV;
>  	}
>  
> -	guard(spinlock_irqsave)(&tio->lock);
> +	if (!enable)
> +		hrtimer_cancel(&tio->timer);
> +
> +	spin_lock_irqsave(&tio->lock, flags);

Can you keep guard() here? The diff would be smaller, which is better
for stable. Something like this:

	if (!enable)
		hrtimer_cancel(&tio->timer);

	guard(spinlock_irqsave)(&tio->lock);
	if (enable && !pps_gen->enabled) {

>  	if (enable && !pps_gen->enabled) {
>  		pps_tio_direction_output(tio);
>  		hrtimer_start(&tio->timer, first_event(tio), HRTIMER_MODE_ABS);
>  	} else if (!enable && pps_gen->enabled) {
> -		hrtimer_cancel(&tio->timer);
>  		pps_tio_disable(tio);
>  	}
> +	spin_unlock_irqrestore(&tio->lock, flags);
>  
>  	return 0;
>  }
> @@ -233,9 +237,12 @@ static int pps_gen_tio_probe(struct platform_device *pdev)
>  static void pps_gen_tio_remove(struct platform_device *pdev)
>  {
>  	struct pps_tio *tio = platform_get_drvdata(pdev);
> +	unsigned long flags;
>  
>  	hrtimer_cancel(&tio->timer);
> +	spin_lock_irqsave(&tio->lock, flags);
>  	pps_tio_disable(tio);
> +	spin_unlock_irqrestore(&tio->lock, flags);

And here:

	hrtimer_cancel(&tio->timer);
	scoped_guard(spinlock_irqsave, &tio->lock)
		pps_tio_disable(tio);

>  	pps_gen_unregister_source(tio->pps_gen);
>  }
>

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
