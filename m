Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088262;
	b=uIb5cWLppT1wyptW+2VJ/enW+L5kZjXdvB+bpp+AenM146/Pay1gGNoExk53QLqlMCem
	 Fjc/w+GHLoa4V0/GZ4yt2poFIpU4YA7TAueLuy8YAZ3xm1/CZr/Rbb8YSSzs3KqXwRFmS
	 TfNG/tfqx2JCYtebnKb9ol26jWn7OOmokgrFVGSm2Ni00Nf00p8034bsgmzgmfdn0CVXN
	 zaBiq7/sdUKV8acucOY62bbuqLD7w2+tHPHH3qJfF+uZCkx7rA2dldVB1GnGCjCk7mz1t
	 /jvo8yAAh5XXcNKl3SQ8XpIOtrMNKo1stkemlLO/qUvxBhFpCf6eGKMppDR/zFREJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088262;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cY1VzCrdiSuDFF51WkY6WkwFJ0CAlwsCmAYgiiTCfoY=;
	b=CxtYAEcpCneyqX4Vtvo8wOZH62k4qWU7daHht9/2/dbHRuzN47Qlmi027xVM76/hiaLN
	 3plG7u3ogLvddwnAWNYAuf9O73UxEw6J3p63Mu4o8jElZgstJ4eeX1KB5TId9T/25w+e+
	 fo3I3FZkTfZh20FOkewr7NoqCRhYnSNaUiqz457aNY3RFeo+tPP/x6+R1K4dlMbRn3ksE
	 YzHgwgQRHRfVin6Vdqndwzxo2MRZ3jcKeIfMZ1oVcsR2oZuEEf7mpaQELKA/ZXpX9Tv8d
	 aHnzuTnWYGEnvB15our2NU2N25sErOturX7QeumcfmlhDgVymwovA4NGRqwI/IMueHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ewXIEaYC;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2C606A31A;
	Sat, 12 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ewXIEaYC
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 2FEB1C64;
	Sat, 12 Dec 2026 16:08:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797088087;
	bh=v/V9HJYTkQmtft0rqWYVxcRkVTz77WPdGyOJUiJvQzc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ewXIEaYC63C2psYBNJf0oxyxAYr6t3w0MYSEQHKRkSYdG0HuYR4MCxEi8yWc7zvlc
	 MsZwEBT89ihA5rdEtJSVW5JS/m31ZcM5sjCxM5W8BJUrpNtaLtVL0mbPdvqemidVFS
	 ogSB4ojArg9egNahUWu7+27IkQOHq0DwIEIV5Nug=
Date: Sun, 13 Dec 2026 00:10:46 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Xinyu Wang <xywang2018@pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michal Simek <michal.simek@amd.com>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: Re: [PATCH] media: xilinx-csi2rxss: free the IRQ before disabling
 the clocks
Message-ID: <20261212151046.GD2111496@killaraus.ideasonboard.com>
References: <34f7f447.412c7.1a26a6b61e3.Coremail.xywang2018@pku.edu.cn>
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
In-Reply-To: <34f7f447.412c7.1a26a6b61e3.Coremail.xywang2018@pku.edu.cn>

On Sat, Dec 12, 2026 at 09:22:32PM +0800, Xinyu Wang wrote:
> xcsi2rxss_remove() disables the clocks while the threaded interrupt requested
> by devm_request_threaded_irq() in xcsi2rxss_probe() is still installed.  The
> devres action runs only after remove() returns; an interrupt in that window
> runs xcsi2rxss_irq_handler() with the register window gated.  The handler also
> runs after mutex_destroy() on the same path.
> 
> On a real SoC the gated block aborts the access.  In the test environment the
> clock gate is modelled by making the driver's ioremap()ed register window
> non-present while the clock is disabled; the access then faults in the driver:
> 
>   BUG: unable to handle page fault for address: ffffc9000018d024
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:ioread32+0x32/0x60
>   Call Trace:
>    <TASK>
>    xcsi2rxss_irq_handler+0x74/0x520 [xilinx_csi2rxss]
>    ? __pfx_xcsi2rxss_irq_handler+0x10/0x10 [xilinx_csi2rxss]
>    irq_thread_fn+0x86/0x150
>    irq_thread+0x2da/0x580
>    ? __pfx_irq_thread_fn+0x10/0x10
>    ? __pfx_irq_thread+0x10/0x10
> 
> Free the interrupt before the clock is disabled, so the handler cannot run once
> the register window is gated.
> 
> Fixes: 993bfd14d200 ("media: xilinx-csi2rxss: Convert to platform remove callback")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Xinyu Wang <xywang2018@pku.edu.cn>
> ---
>  
> Tested on v7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_OBJECTS=y in QEMU.

No. Test on real hardware.

> The test module models the clock gate by marking the driver's ioremap()ed
> register window non-present when the clock is disabled and restoring it after
> a widened window.  Without this patch the page fault above appears in 3 of 3
> runs; with it applied the same trigger produces no fault (1 run).  The driver
> is unmodified.  The test module and reproducer can be provided privately.
> 
> diff --git a/drivers/media/platform/xilinx/xilinx-csi2rxss.c b/drivers/media/platform/xilinx/xilinx-csi2rxss.c
> --- a/drivers/media/platform/xilinx/xilinx-csi2rxss.c
> +++ b/drivers/media/platform/xilinx/xilinx-csi2rxss.c
> @@ -1010,6 +1010,8 @@
>  	struct v4l2_subdev *subdev = &xcsi2rxss->subdev;
>  	int num_clks = ARRAY_SIZE(xcsi2rxss_clks);
>  
> +	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), xcsi2rxss);
> +
>  	v4l2_async_unregister_subdev(subdev);
>  	media_entity_cleanup(&subdev->entity);
>  	mutex_destroy(&xcsi2rxss->lock);

-- 
Regards,

Laurent Pinchart
