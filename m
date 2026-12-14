Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=ys8nnbEZM9d5XKk4VQkzzhDy/kB81Lr4J4uJ/jP6BouQFwK4SXtCT1zFc7HKtJCnLuLK
	 lmP9/WNRz23fRPEgaGAS6KVMtxpiAQv2fx604zYVfZWqzwiC1qe4b+doW1jHN3t83BxWi
	 ZmZbTHUjdIOvZ0jr4SID6Kkx4BoYYfZjmMjpRA1pzM+HK572FBWMEhDPXzDSdFFLCali7
	 3NicDBFk9I2LayKLpvkKLvrxTy+pz1PcaDueP6/y9+5kp/ROXouuhbALWS5QFIo0z6Lzl
	 lb6SnO4+pH2BTSd3wmqDC0jkL+Wyj5LtAvfh76ahBFvp4EFvxaWAlFLdf1VPJShxIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gC6maBNKBUG8biKyTDpCqMzyGtYVSHPRMv6bgWjDp/0=;
	b=ijr7pPPr8iNiQ3zhy798LP/998mVejYaN4DyN+NLXizWxQ4hd4tuvdQeMDQ0lZEJMRYY
	 bTr/tIvVQC6q03o7KoH+hLm8rLvk3qG9LIzyWfDLGg3Jp2R6Q6qjdatRx7jYyQ4f/gxyo
	 ple1rfMY4BEjGoakIfj3PrA6IbBpSyAVEwSCbHV1eK/NiYYu2krav0b6H4JneA7s3td2g
	 RsjTCBJ0hEJPRRbMO3VQsK4pkcjTQmaKTbqiBrCwTlt+qTi3ghzBSkeqJ8P89dSKzfybd
	 zm7R46JWAjpSR0KqPzA6sqhbWUxSE5RvEd+W8OxTqVWlIieU3HcUUgfOWilx/TydR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4n5MAU8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B196072CA8;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4n5MAU8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8A51F02838;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=gC6maBNKBUG8biKyTDpCqMzyGtYVSHPRMv6bgWjDp/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F4n5MAU8t236Ed09VJvQAJ4GO7bGsimK67BWQlKhcF14SjnADm9HXPYNNuYm0q/Uy
	 8X+7ISgVZ7gWKwHbNaUxKUElyydN7KIZslSBTUuxHMpklH8Zb4CDqUFjBd0ksr8lTN
	 f5zWQ2FqMEOwWBpzf5LIWjpCE5OYmqm7mdO6CObIjgv0uc0ez541kSh7aPdryfytLt
	 DGYlPCvnICoZJjb+WnmRJ/gC3t14U/5jbClBeRyGoLEAALZCAKQ+vAYW43yxgq+s1C
	 gmWP8zkr1Bg/ALLMpdNNWS7PojJ5uY8OBUgJ2ew18dy68NrqE3s+ORuSjl+35uSiP8
	 SdMqTtcFJpwhg==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org, 
	stable@vger.kernel.org, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-arm-kernel@lists.infradead.org, Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: uniphier-mdmac: init channel before
 requesting IRQ
Message-ID: <20261214-whimsical-marten-of-enhancement-3b7cd0@quoll>
References: <20261212044239.2937843-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044239.2937843-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:42:38 +0800, Yuanfu Xie wrote:
> uniphier_mdmac_chan_init() calls devm_request_irq() for the channel
> interrupt (drivers/dma/uniphier-mdmac.c:365, master 07aa4b02beee)
> before mc->reg_ch_base is assigned (:371) and before vchan_init()
> initializes mc->vc.lock (:375).  __setup_irq() puts the new action on
> the shared action chain and enables the interrupt line before it
> returns (kernel/irq/manage.c irq_startup() and *old_ptr = new), so an
> interrupt asserted on the line while devm_request_irq() is still in
> progress runs uniphier_mdmac_interrupt() with mc->vc.lock all zeros
> and mc->reg_ch_base == NULL.  The handler takes spin_lock(&mc->vc.lock)
> unconditionally (:182) and then reads mc->reg_ch_base +
> UNIPHIER_MDMAC_CH_IRQ_DET (:184), which dereferences address 0x1c.
> 
>  BUG: kernel NULL pointer dereference, address: 000000000000001c
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 83 Comm: sh Tainted: G           O        7.3.0
>  RIP: 0010:uniphier_mdmac_interrupt+0x3f/0x250 [uniphier_mdmac]
>  CR2: 000000000000001c
>  Call Trace:
>   <TASK>
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   ...
>   </TASK>
> 
> mc is one of the channels of mdev, which comes from
> devm_kzalloc_flex() and is zeroed, so both fields are zero during the
> window.  Some channels share a single interrupt line and every channel
> line is requested with IRQF_SHARED, so an interrupt asserted on such a
> line during probe hits the window.
> 
> uniphier_mdmac_chan_init() only depends on mdev, mdev->reg_base and
> mdev->ddev, all of which are ready before it is called, so initialize
> mc->mdev, mc->reg_ch_base, mc->chan_id, mc->vc.desc_free and call
> vchan_init() first, and request the IRQ last.  If devm_request_irq()
> fails after vchan_init(), the channel has not been registered with
> dma_async_device_register() yet, so no additional rollback is needed;
> irq and memory are released by devres as before.
> 
> Fixes: 32e74aabebc8 ("dmaengine: uniphier-mdmac: add UniPhier MIO DMAC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep,
> CONFIG_UNIPHIER_MDMAC=m, with the driver module built from unmodified
> sources.  The natural window is only the few microseconds between
> __setup_irq() and the assignments above, so the test widens it: a test
> module arms a kretprobe that busy-waits 3 s in register_irq_proc (the
> tail of devm_request_irq()), a stub module registers a platform device
> named "uniphier-mio-dmac" backed by a reserved RAM page so the driver
> probes, and another stub raises a private virtual IRQ from process
> context on a second CPU while the probe thread is held, as an asserted
> interrupt on the shared line would.  With the unmodified driver the
> handler crashed as shown above in 6/6 runs.  With this patch applied,
> the handler ran through the same window without an oops in 1/1 run;
> the injection stub itself produces two unrelated warnings in this
> setup (kernel/irq/handle.c:214 "handler enabled interrupts" and
> entry-common.h:292 "syscall left IRQs disabled"), which are absent
> without the stub.  The order is unchanged on master
> 07aa4b02beee, where the patch applies; checkpatch --strict is clean.
> 
> A reproducer is available privately on request.
> 
>  drivers/dma/uniphier-mdmac.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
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




