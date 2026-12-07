Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612646;
	b=tF9T/FuLgbgB2u+a5iUXil0rdW/DdNA5Xu9q9zU+hiwAnHnQwGpaw7iTwlqL94PWIxOW
	 tQYFy4g15QX/O8XTLML7/laYImtrcP87IkUW5zbRyN+GAb09gfifwhEYCTn9SzYojaQjN
	 yfXNuW3qrg97OlEt5OCZO+vaHhUUhXc7Ls2uTPyn68XCJncwme3TJ3O9IjxwmypfTc5JT
	 wDMULjB5YUXALXet6ZonFlkbJMo61nqUyw+iABJ8EebzpGisRYBz4vgYspS8eiOUF1c53
	 ssJ6lWzXD94tRRGo9tflAbmndV0Q5HmwC13QVXsMp7F9P0EjVDwrs9cqrypXT2o7HCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DeD7syo+HMHk5hGpsA9/ZkKk/13RAfxT5wTc8QsnaW8=;
	b=oKGODtSXlgzvhW2UyHmEAelSvirHeUoP+2zNoK48Y1kLmqvZFB2xrVd0OMCFqLBSCsQP
	 NsJ0ecLh0PMIrFM8wd3ftBVxSE3OBUK/8E8Lcb8OvgcMfVXO0PiQ4mySbnY9OrnvFKeZf
	 c2gbWbYS+E4Yq5M/6ytb21j/Q+sD+GAeRspJltsyag3DXYWEJOqjC51B96tkbwUSX2MzZ
	 oQoIbly06u8NvwwSZVcXoLlZUfUuG/zuZgiynDYduvgqIOQE09IlwA4mlta+hLA7zhvbc
	 F7sIS010ovYwj2FbJyq/2qPB+1l+X6E0pSLxv1sCR5Wwz4g8B0XLcpu939oHoW2+yYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iF6Wvgat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2026B606A31F;
	Mon,  7 Dec 2026 03:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iF6Wvgat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D85C1F00936;
	Mon,  7 Dec 2026 03:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796612645;
	bh=DeD7syo+HMHk5hGpsA9/ZkKk/13RAfxT5wTc8QsnaW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iF6WvgatE+y6ep10U7oHeBr1EvCl8ytvIYXeiiaTSUP7lACF2soYV5Fk7jO0gZBYM
	 Z5SNEjGVdjdrfp9SxwqJlwsOOAYJsb25vnO3heEp+b8Shko6y7Bbx4yfBw85crTbzK
	 UQM8MLXmZQ1nkoHLjhS5FataI+c1TAIB3gIjG9OA=
Date: Mon, 7 Dec 2026 12:00:22 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	linux-staging@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] staging: most: dim2: fix IRQ and release use-after-free
Message-ID: <2026120757-dividing-aspect-4765@gregkh>
References: <20261207020945.3094752-1-0xbeac@gmail.com>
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
In-Reply-To: <20261207020945.3094752-1-0xbeac@gmail.com>

On Mon, Dec 07, 2026 at 10:09:45AM +0800, Yuansheng Yang wrote:
> dim2_probe() allocates struct dim2_hdm with kzalloc_obj() and frees it
> either on probe error or in dim2_release(), yet it registers the AHB
> and MLB interrupt handlers with devm_request_threaded_irq() and
> devm_request_irq() against &pdev->dev alongside devm-managed I/O mappings
> and clocks.
> 
> Because devres_release_all(&pdev->dev) runs only after dim2_probe() or
> dim2_remove() returns, two lifetime inversions arise:
> 
> 1. On late dim2_probe() errors or during normal dim2_remove(),
>    dim_shutdown(), disable_platform(), and kfree(dev) execute before devres
>    unregisters dim2_ahb_isr/dim2_task_irq and dim2_mlb_isr, causing an IRQ
>    use-after-free if an interrupt arrives in that window:
> 
>      BUG: KASAN: slab-use-after-free in dim2_mlb_isr
>      Read of size 4
>      Call Trace:
>       dim2_mlb_isr
>       __handle_irq_event_percpu
>       handle_irq_event
> 
> 2. If a concurrent mostbus lookup (such as get_channel() calling
>    bus_find_device_by_name() on a configfs or sysfs write) holds a
>    transient reference on dev->dev across dim2_remove(), dim2_release()
>    runs after devres_release_all() has unmapped dev->io_base and freed
>    the platform clocks, and after driver core has cleared pdev's
>    drvdata, causing unmapped MMIO writes and NULL dereferences in
>    disable_platform().
> 
> Use non-devm request_threaded_irq()/request_irq() with matching probe
> error unwind, factor hardware/IRQ/kthread/platform teardown into an
> idempotent dim2_hw_cleanup() helper called synchronously in dim2_remove()
> while holding a temporary reference on &dev->dev across
> most_deregister_interface(), and retain dim2_hw_cleanup() in
> dim2_release() for early cleanup if most_register_interface() itself
> fails.
> 
> Fixes: d445aa402d60 ("staging: most: dim2: use device release method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
> ---
> Found by code review; not tested on MediaLB hardware.
> Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
> CONFIG_KASAN=y using an OF overlay and simulated IRQ fired on dim2_remove()
> return: pre-fix triggered slab-use-after-free in dim2_mlb_isr(); post-fix
> passed 10 unbind/overlay cycles with 0 errors or warnings.
>  drivers/staging/most/dim2/dim2.c | 43 ++++++++++++++++++++++++--------
>  1 file changed, 33 insertions(+), 10 deletions(-)

Please read:
	https://lore.kernel.org/r/2026080354-skater-urgent-31b2@gregkh
