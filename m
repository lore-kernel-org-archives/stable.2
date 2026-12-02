Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221876;
	b=nifOt5Pf88X/J8ydaeEooN69WlxwtR/pi9pR7PMYzi3Rpo+YEI2H83qFsFbz+7x5EXj5
	 kBHIjokFnJwtKQJxP7PKTwCwXDmD0Xw+DDTtR2w2tqsaSTwol5g92ou4D/MgZHolR0Zuq
	 Bwaw1x5a457UZVREN/usZGYroYVIiDEHP2WrcYwPdunlCOp3UYX5NQVN2XVaz6zMUP6yC
	 YgTYb9iFS77ejTRqOfNYkgz6VDHbfFqSYqMTaArjdoBQRROKVjciV57vjUmPyIcIXWS/E
	 y3hAe6tB7cgT+xvLeXGduGuhipa0hEI7Ig5s7wDYtQ4YHjvy+Y1YZdBK1gStBiTvSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221876;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SwdYFd+zYkqK7tDoymGoJ3dfDUamgrGZqJF7Y80gOQI=;
	b=WOg7clJF+N3OtVv2WiDpKn/mFHiGEZcNB93ubrb+QXNQ3lu7gCfaHNGtZ748bQu7FbyS
	 O5FcKkhrrK8tUX9EMe1VW/UMAEcv/VbA1oC8+cZgzCP7cLw0pCFD7OgJa32d8a7zZRViA
	 8LHNjsDxbr9lrYbz1lYwf9AFq/VgzkH5f2UJUc1GgCc8xyDYnJ9Jt8psqxnFLYj/C7Smi
	 JadgmXNIJ+7GSaMXfU+iP5wwj+P9qqgZxTIj8tWRYTpzg1FvAoI7o+YSvBrle1V6azxZ/
	 ZXWlPzpmPV6turng7cbIj11RTVRmIiB5yQ5q/uAgq4pRLCO4eArgLP+w6rzRdGNTNGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FH8PJnM3;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB83606A322;
	Wed,  2 Dec 2026 14:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FH8PJnM3
Received: from ideasonboard.com (93-46-82-201.ip106.fastwebnet.it [93.46.82.201])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 915E43A4;
	Wed,  2 Dec 2026 15:28:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796221714;
	bh=BZi0Q6IhposKzVAl788o1fR8/QaVKDUav9b7xGCJh6s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FH8PJnM3xgxPfF0S8Wv3Gj4tjYVXJHbmHqGoRdEdbHC+bI1FobKtS30AjYSJ1I39a
	 Y952oWL9Ax8zU0rBNIjmjHOFFMLH4VCDW/hNGOEHk89fx09gKZ18oSpUInloYKNA6H
	 tWgWn+WwHrybWUrrO0oJLHMlf55l1KM6pPPrXQIc=
Date: Wed, 2 Dec 2026 15:31:10 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Li Youhong <dayou5941@163.com>, 
	Daniel Scally <dan.scally@ideasonboard.com>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, linux-media@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] media: mali-c55: Keep IRQ requested during suspend
Message-ID: <axArDhcm7k4WfU7x@zed>
References: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org>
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
In-Reply-To: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org>

Hi Linus

On Wed, Dec 02, 2026 at 12:51:59PM +0100, Linus Walleij wrote:
> The interrupt is currently freed on every runtime suspend and requested
> again on runtime resume. Apart from tying interrupt ownership to the
> power state rather than to the driver lifetime, this leaves remove to
> guess whether an action is installed for the IRQ.
>
> Request the interrupt once during probe and free it during remove.
>
> Disable and synchronize the IRQ before powering the ISP off, and enable
> it only after a successful power-on.
>
> Hold a runtime PM reference during probe until the IRQ is installed,
> and stop runtime PM and drain the IRQ before unregistering the media
> entities during remove.
>
> Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> This is essentially my reply with the "proper fix" for:
> https://lore.kernel.org/linux-media/20260903025526.2657105-1-dayou5941@163.com/
>
> Keep the Mali-C55 interrupt requested for the driver's lifetime instead
> of changing interrupt ownership along with the runtime power state.
> Synchronize and disable the IRQ before power-off, and enable it after
> power-on. Hold a PM reference until probe installs the IRQ, and stop
> runtime PM and drain the IRQ before removing the media entities.
>
> Tested on the Renesas RZ/V2H board with the other in-flight patches
> (DTS changes and the TPG enablement) doing full suspend/resume cycles
> with wakeup from RTC and NMI and capturing images before and after
> the test.
>
> This patch was authored with the assistance of an LLM.
> ---
> Changes in v4:
> - Clarify the probe PM reference and why power-off follows media teardown.
> - Link to v3: https://patch.msgid.link/20261123-mali-c55-irq-supend-resume-v3-1-8a933864e7aa@kernel.org
>
> Changes in v3:
> - Explain the probe PM reference and drop the threaded IRQ comment.
> - Link to v2: https://patch.msgid.link/20261027-mali-c55-irq-supend-resume-v2-1-759b3f5b2cfd@kernel.org
>
> Changes in v2:
> - Drop the wakeup-source binding patch and all ISP wakeup handling.
> - Drop the patch retaining ISP power for wakeup; keep the IRQ lifetime fix.
> - Link to v1: https://patch.msgid.link/20260929-mali-c55-irq-supend-resume-v1-0-e3af34afff12@kernel.org
> ---
>  .../media/platform/arm/mali-c55/mali-c55-core.c    | 45 ++++++++++++----------
>  1 file changed, 25 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-core.c b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
> index f28e9f4354ac..5e270d37fbe9 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-core.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
> @@ -675,8 +675,7 @@ static int __maybe_unused mali_c55_runtime_suspend(struct device *dev)
>  {
>  	struct mali_c55 *mali_c55 = dev_get_drvdata(dev);
>
> -	if (irq_has_action(mali_c55->irqnum))
> -		free_irq(mali_c55->irqnum, dev);
> +	disable_irq(mali_c55->irqnum);
>  	__mali_c55_power_off(mali_c55);
>
>  	return 0;
> @@ -745,20 +744,9 @@ static int __maybe_unused mali_c55_runtime_resume(struct device *dev)
>  	if (ret)
>  		return ret;
>
> -	/*
> -	 * The driver needs to transfer large amounts of register settings to
> -	 * the ISP each frame, using either a DMA transfer or memcpy. We use a
> -	 * threaded IRQ to avoid disabling interrupts the entire time that's
> -	 * happening.
> -	 */
> -	ret = request_threaded_irq(mali_c55->irqnum, NULL, mali_c55_isr,
> -				   IRQF_ONESHOT, dev_driver_string(dev), dev);
> -	if (ret) {
> -		__mali_c55_power_off(mali_c55);
> -		dev_err(dev, "failed to request irq\n");
> -	}
> +	enable_irq(mali_c55->irqnum);
>
> -	return ret;
> +	return 0;
>  }
>
>  static const struct dev_pm_ops mali_c55_pm_ops = {
> @@ -825,27 +813,41 @@ static int mali_c55_probe(struct platform_device *pdev)
>  	pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
>  	pm_runtime_use_autosuspend(&pdev->dev);
>  	pm_runtime_set_active(&pdev->dev);
> +
> +	/*
> +	 * Media registration exposes video nodes before the IRQ is installed.
> +	 * Keep the ISP active so runtime PM cannot touch the IRQ yet.
> +	 */
> +	pm_runtime_get_noresume(dev);
>  	pm_runtime_enable(&pdev->dev);
>
>  	ret = mali_c55_media_frameworks_init(mali_c55);
>  	if (ret)
>  		goto err_pm_runtime_disable;
>
> -	pm_runtime_idle(&pdev->dev);
> -
>  	mali_c55->irqnum = platform_get_irq(pdev, 0);
>  	if (mali_c55->irqnum < 0) {
>  		ret = mali_c55->irqnum;
>  		goto err_deinit_media_frameworks;
>  	}
>
> +	ret = request_threaded_irq(mali_c55->irqnum, NULL, mali_c55_isr,
> +				   IRQF_ONESHOT, dev_driver_string(dev), dev);
> +	if (ret) {
> +		dev_err(dev, "failed to request irq\n");
> +		goto err_deinit_media_frameworks;
> +	}
> +
> +	pm_runtime_put_autosuspend(dev);
> +
>  	return 0;
>
>  err_deinit_media_frameworks:
>  	mali_c55_media_frameworks_deinit(mali_c55);
>  err_pm_runtime_disable:
> -	pm_runtime_set_suspended(&pdev->dev);
>  	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_put_noidle(dev);
> +	pm_runtime_set_suspended(&pdev->dev);
>  	kfree(mali_c55->context.registers);
>  err_power_off:
>  	__mali_c55_power_off(mali_c55);
> @@ -859,12 +861,15 @@ static void mali_c55_remove(struct platform_device *pdev)
>  {
>  	struct mali_c55 *mali_c55 = platform_get_drvdata(pdev);
>
> +	pm_runtime_disable(&pdev->dev);
> +	free_irq(mali_c55->irqnum, &pdev->dev);
> +
> +	/* Unregistering an active capture queue can still access the ISP. */
>  	mali_c55_media_frameworks_deinit(mali_c55);
> -	if (!pm_runtime_suspended(&pdev->dev)) {
> +	if (!pm_runtime_status_suspended(&pdev->dev)) {
>  		__mali_c55_power_off(mali_c55);
>  		pm_runtime_set_suspended(&pdev->dev);
>  	}
> -	pm_runtime_disable(&pdev->dev);

Ack, I feel this version is easier to grasp, thanks!

Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

I already sent the PR for v7.5 but maybe there still is a little time
to sneak this one in ?

>  	kfree(mali_c55->context.registers);
>  	of_reserved_mem_device_release(&pdev->dev);
>  }
>
> ---
> base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
> change-id: 20260918-mali-c55-irq-supend-resume-30b507a20011
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>
