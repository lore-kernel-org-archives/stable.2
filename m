Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=wJVBlHCOAzO4V0RVSprWe6Qqv5JvPm/+AdWGIqa3vSAVKMDrwNg6/2LOjlMtVk69iI4s
	 e4SuIaSA3MDDZ+xgl/n+bA8LaJgbvUxZvwb4FKWMnPebmwhH3MpQF5GM+rXIoW9MiPaS6
	 c/ShPYCxm5irIxJQebdLKF86X41CVhSI0qlM4itiCxwbsD7lOe+aFoSOUzkWHJUucJyQ/
	 6wok2YKM6J67KKemcGY4hQVC3aQ2jTYmNoqXVoDzUYZbt/pkay6xR4HME5CE0AGrfbuiU
	 tMBp4Gry7q4UZWRYQK3Qdyf8aLq8hhvw09FqY0UH791IU3bzDkyuRFmJwpzDBEwVECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LxU+YvpRgIMLHc3NY2BhjPukSFEdbWafqAA9i64Keps=;
	b=NZMhysG2b5I3znAbs0DHK2n2ywln50Zdk5Q1rO9dYOGTyrxZODSa8xoJwFgvO+FMLCR3
	 ntJB0DgnN5O8wXq5iHk3Q5VZzJQ+CJwc7Jn713aQR9dywlQpd98I8mfgEneMAy1OcFma6
	 D/HDJz7njTP0SZxxiKmECmM6/dsksn5ZZc3fmxA1YgVkz1idI8gOhArEEam6JcauTJI+N
	 cCHPP9f4+do1LSZ8BFEGpNjm2qJJVddWMg6u+qK/MpW6oXyOh8CqEDmaC6IxE8MCg8hDm
	 nQvfqZ4HQlPA8YF+ix0hVLB9ZsSGPyxRynCkUVxD+kamQDgDsfxuCsKtGV5LqFNMukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEm5drYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DC56073946;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mEm5drYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71F6B1F01566;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=LxU+YvpRgIMLHc3NY2BhjPukSFEdbWafqAA9i64Keps=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mEm5drYQeD9LNBrBOULajDjZ7/DnOSYiBXuBggRnGKzKLG/oFVg8yBH9o7eShE+7V
	 erFL8NrhFlgIhO5rI4sx/43H4CjUQj6PC+T9Oz4373IL69x65wE269KGkyBNnOZpX/
	 H25H5fwA7mK6D4iJr3H5jUeZeirQZdQEmN1iVOYFfMXmgDAJ2F+YW1Bzfz9QBJyITJ
	 RpKcXB7hnHd+ULJ0+ZV693jgulnGjDwDNS3TynIJcFUATX9fGKa118SnarE1cACO2Z
	 kj3yPJ7T8Ia4ZD2wD9makWOlOI80ujNXtA6UoOASHDUpLwArung4WYiJa8JER+2U3M
	 jlpVivFKnJOqg==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Frank Li <Frank.Li@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	Patrice Chotard <patrice.chotard@foss.st.com>, linux-arm-kernel@lists.infradead.org, 
	Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH] dmaengine: st_fdma: request the IRQ after slim_rproc init
Message-ID: <20261214-opalescent-flawless-lionfish-3aeeb9@quoll>
References: <20261212034656.2882414-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034656.2882414-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:46:55 +0800, Yuanfu Xie wrote:
> st_fdma_probe() publishes the interrupt handler before the state that the
> handler reads exists.  devm_request_irq() is called at
> drivers/dma/st_fdma.c:772, while fdev->slim_rproc is assigned at :779 and
> each fchan->fdev in the loop starting at :791.  fdev comes from
> devm_kzalloc_obj() (:749) and stays zeroed until then.
> 
> No IRQF_NO_AUTOEN is passed, so __setup_irq() starts the interrupt line
> and installs the action before request_threaded_irq() returns
> (kernel/irq/manage.c:1773 irq_startup(), :1796 *old_ptr = new).  An
> interrupt that arrives in that window runs st_fdma_irq_handler() against
> the zeroed device.  Its first access is
> fdma_read(fdev, FDMA_INT_STA_OFST), which drivers/dma/st_fdma.h:166
> expands to readl((fdev)->slim_rproc->peri + 0xFD0), so the handler
> dereferences slim_rproc before looking at anything else.  An interrupt
> that arrives after :779 but before :791 reaches the same kind of
> dereference through fchan->fdev in fchan_read().  Either way the fault is
> in interrupt context and panics the machine.
> 
> Trace from the unmodified driver on a v7.3 KASAN test kernel:
> 
>  BUG: KASAN: null-ptr-deref in st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
>  Read of size 8 at addr 0000000000000040 by task repro/80
>  Call Trace:
>   <IRQ>
>   st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   irq_sim_handle_irq+0x165/0x170
>   </IRQ>
>  BUG: kernel NULL pointer dereference, address: 0000000000000040
>  RIP: 0010:st_fdma_irq_handler+0x56/0x4e0 [st_fdma]
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> 0x40 is the offset of peri in struct st_slim_rproc, and the faulting
> instruction reads that field first (mov 0x40(%rbx),%rax with rbx zero)
> before it loads FDMA_INT_STA_OFST from the result.
> 
> Move platform_get_irq() and devm_request_irq() after the slim rproc
> allocation and the channel loop, so the handler is only published once
> everything it dereferences is set up.  Both new failure paths jump to
> err_rproc, which releases the slim rproc and the channels; the channel
> list and the vchan state have been initialised by then, so st_fdma_free()
> only acts on set-up objects.
> 
> A reproducer is available privately on request.
> 
> Fixes: 6b4cd727eaf1 ("dmaengine: st_fdma: Add STMicroelectronics FDMA engine driver support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/st_fdma.c | 24 +++++++++++++-----------
>  1 file changed, 13 insertions(+), 11 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> st_fdma built as a module from the unmodified v7.3 source.  A kprobe held
> the probe thread for 3 s right after request_threaded_irq() and an
> interrupt was injected into that window: the handler dereferenced the
> zeroed fdev->slim_rproc in 3/3 runs, RIP st_fdma_irq_handler+0x56, CR2
> 0x40, ending in "Fatal exception in interrupt".  With this patch applied
> the same injection ran 28 times inside the window and the driver probed to
> completion in 1/1 run, with no warning and no panic.  The test kernel has
> CONFIG_REMOTEPROC unset, so the module was linked against a small stub
> providing st_slim_rproc_alloc(), st_slim_rproc_put(), rproc_boot() and
> rproc_shutdown(), and the device was provided by a test module; the driver
> source itself was not modified.  On master only git am and checkpatch
> --strict were run.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




