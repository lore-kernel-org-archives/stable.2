Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=xuMWBxtrzqLMYz3zm5pRJgZfeGz8J0YJwy5oDlxV19HUNP4N4Wew2LBk0NyveY/F4bhX
	 gHM38rbHOWRj8AFk45NHHu+p8RJ01TpBx9B+gYpzWafwW3D/yuzwDUApMsf9Im0p+aBr0
	 VM4eJZOR/oXaKGUgk1pU+38af/8eGBMQEMsZJVf7/qovE85FI9MXoLdrl2T6uPOkZQs4U
	 piBGZwyaEZoy8RZ8bSCe8rJTZxFjwdzF82GVu4fcgVy6m6dw01UpTrf7CCv5iMjkgA5P/
	 d8++Tx1NLV9Rl4H+Z2+xiy7YsdGmnvAmUfi6WBGZ3SH6PigdKc/3LzsvvczHp+1wk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MnMebi42bLzzUgDZbI6jsVgjA/4go0uc0nvUjyZoFHs=;
	b=ZBpVQdkFBvVJoI4l7ApipZBPOdOXKgPzTcyWZsOIQ76YeD612Upw7uifSOTSG0H9c/gd
	 xGTbTEKVeR9bznq8t6q/5DdQKoLJbDIkDP9jZETeeqksxAMkdHrdtvz0FBr+Y2/AnzWKU
	 7kso+MCRuMWgcfZ1a5Q4BmTl+FJzmCclfsa6V/75ZJO7ItDOV0sBsMHmNto2f6zVlpR3M
	 DJu/g3qb3FkBXWuFI3/mksyxjYXDfn/SX+eZJW/2mFASSen+tIDwf+V7F/fiYGo3AQ4x1
	 M4DqQZhAxzB7PwdKo5WcaRV4WRC6NHtschSpwKLznBYNyDQT9zoXuINa2SldcwfYm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I89Xrtx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD526073948;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I89Xrtx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6991C1F0283E;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=MnMebi42bLzzUgDZbI6jsVgjA/4go0uc0nvUjyZoFHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I89Xrtx091ZdmxP6zXIiBeJGJEX/CZdIos4FtXY9aZOYr9/HNwL3PNTPHESfoUhBO
	 6xrkzzxYyefh6MlMSomMR4RHvGq8ilcbCeDki2FbrAOrVqCREmgDJ2eQcwJQ0WQlEr
	 8ySt81sElkHcHaXOk1dxVgyhxlrX5dTAXUHf3NlwPcbY42v+Je2O0c47U7CtHk5BAe
	 azzx7z6yTLfIBbDmy02jLVGs0e0ydRG6h/iYr0mMowDiFNfWTfN5CcZgRF4Ch6IV6T
	 TE09h0/b5NBz1ipAk6TIEj1coPvF/SUuAsvhNVuV3YhaNd0voK4mrXh1TjuN7DX6AJ
	 qrbgOInYDUJ4g==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Yemike Abhilash Chandra <y-abhilashchandra@ti.com>, 
	linux-media@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] media: ti: vpe: request IRQ after the slice is
 initialized
Message-ID: <20261214-zippy-powerful-bull-4e3abf@quoll>
References: <20261212035030.2885262-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212035030.2885262-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:50:29 +0800, Yuanfu Xie wrote:
> vip_probe_slice() registers vip_irq() with devm_request_irq() before it
> fills in the slice data that the handler reads:
> 
> 	ret = devm_request_irq(&pdev->dev, dev->irq, vip_irq, 0, ...)  :3502
> 	...
> 	dev->shared = shared;                                          :3515
> 	vip_top_reset(dev);                                            :3518
> 	dev->parser = parser;                                          :3530
> 
> The IRQ is requested without IRQF_NO_AUTOEN, so __setup_irq() starts it
> and the handler can run on another CPU as soon as devm_request_irq()
> returns.  vip_irq() only checks dev->shared (:1189), which is set at
> :3515, so between :3515 and :3530 the handler passes that check while
> dev->parser is still NULL.  If the slice status register has the parser
> interrupt bit set, vip_irq() calls handle_parser_irqs() (:1203), which
> does reg_read(parser, VIP_PARSER_FIQ_STATUS) at :1090 and dereferences
> the NULL dev->parser:
> 
>  BUG: KASAN: null-ptr-deref in vip_irq+0x239/0xe80 [ti_vip]
>  Read of size 8 at addr 0000000000000000 by task vip_irq_fire/80
> 
>  Call Trace:
>   <TASK>
>   vip_irq+0x239/0xe80 [ti_vip]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   </TASK>
> 
> Nothing in vip_probe_slice() disables the slice interrupt source or
> clears its status word, so the handler sees whatever the reset default or
> the bootloader left enabled and pending.  A parser interrupt that is both
> pending and enabled when devm_request_irq() returns is delivered to the
> handler inside the window above.
> 
> Request the IRQ at the end of vip_probe_slice(), after the parser,
> scaler and CSC blocks of the slice have been allocated and published, so
> that the handler cannot run before those are set and the 200-250 us wait
> in vip_top_reset() no longer overlaps a live handler.  dev->ports[] is
> filled later, from vip_probe_complete() through alloc_port(), and is not
> covered by this change.  Earlier allocation failures now happen before
> the IRQ exists, so probe has nothing extra to unwind; a failing
> devm_request_irq() returns the error and the driver core releases the
> devres allocations as before.
> 
> Line numbers above are v7.3 line numbers; the same statements sit at the
> same line numbers on master b3b75d4f18c4.
> 
> Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> ti-vip.ko built out of tree from the unmodified v7.3 sources.  The device
> is synthetic: a reserved MMIO page (memmap=64K$0x10000000) holding the
> VIP PID and a latched parser status bit, two virtual IRQs from
> irq_alloc_descs(), and a CPU1 kthread raising the slice-0 IRQ through
> generic_handle_irq().  The stub never writes VIP_INT0_ENABLE0, so the
> line stands for a source that is both pending and enabled.  The
> unmodified module produced the report above in 4/4 runs.
> 
> Those runs also loaded a 2000 ms kretprobe (max_hits=2) on
> usleep_range_state().  Hit #1 is the return of its call in
> vip_top_vpdma_reset() (vip.c:524), before any slice is probed; hit #2 is
> the return of its call in vip_top_reset() (vip.c:502) inside the window.
> In all four runs the report came after hit #1 resumed and before hit #2
> fired, i.e. from the natural 200-250 us wait with no stall active; no run
> without kprobe_widen.ko was made.
> 
> With this patch applied, the same test ran the full IRQ storm with no
> report in 1/1 run, and hit #2 did fire and stall the rest of the window.
> Both builds are warning-free with W=1.  On master b3b75d4f18c4 the patch
> applies cleanly and checkpatch --strict reports nothing for the diff.
> 
> A reproducer is available privately on request.
> 
>  drivers/media/platform/ti/vpe/vip.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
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




