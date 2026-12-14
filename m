Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=vYS8RM16xa2qPwbiSnsfXCcLMRUTACT27UZ44xnw4sY5YY0mgEV1wKP3DNz/3ogFs2x4
	 O+5/3Q8AVdbHABDkgBTOVFLLK3ObMytk5hcSbuJfXC/jUS/P3LA9AhypFKHsccvvXk5+D
	 4fwvipPN63SZeP9FzySHDefy+0F8QUh0xjwsCLfPwTfz9C6i2QbDwAZeARye5nXgnabA7
	 1trpuj0t5kgUYn6J9DdFeGL/bniW1NdOy+fqMwiMo8/oHgtMvcvxbLyMOS0+1YEAp3meQ
	 cpvC7Eyt8OQTY7gybg7Ab5JovG7P6W6ucRkyjo7wbdUfyRTpJ9C75ukt87F9y2haMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GDP+o2XhJEQQ66sp75uXJno+wcdasmM7lc5kgbkVLVI=;
	b=NXjn5iPXxYJfHlI7cilL5D5QCQlTrfVKdpqAxb1my3EP7x2yyq6JOahvimBEZuqYXMEt
	 c2m+2ZaJwtSlC2KZIV5XVsvEvrgBOn09Bo7UAHhDWVEszdVLNxcaaV0x+IxSfHbcAE76n
	 h2QH0HDuNqfPVw+wSYYMXRgeBhgo3UHw9UCJ/xU3L8YhuS09mU6RvGm3yuxrnf8Yb1Da4
	 Elra4DxPDOQpPuHNJ4DdrpLJJAmvkypVVKjHOO/ExjfJbQmJXHii3+s3vPN06eJOzny2r
	 dvUzLgdvqUz/nRmZVWEcgXzlLL8p+UKdJaJeMUE8yRrVJcHlgDclJXD6lPkN37SwiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbp1Qk5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A0060A3812;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbp1Qk5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26ED1F0283A;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=GDP+o2XhJEQQ66sp75uXJno+wcdasmM7lc5kgbkVLVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mbp1Qk5V/j7nCsne2hN+5wgRLmRyAO5nt8IQ2ga6Wy8bnS0DxFxhidp9Dp59nddXi
	 Yu2wnCTMwwzdPHhjruWUCnFl803k+G2jastoa0Zh2SgHmLQeLWDXL6B4qYJgKcTWS6
	 tl1iCrVUJ4yPVAoFnfSxaIesBgaMeqr2KOb7Y2VPSffkC2O70QLPbM7EEz/ZqxhUm3
	 KHkBENDNB9Yg14TBOETDF2kJfFsRy7clTdhKqZejZdvSfs+7kjX/gqcHszKqo0oY1L
	 fz/OexdekAGduHqWy5Tn8vEGrL15vCmqhqpQp/084uvOWNKkY+VsyTM6MiZh1z9uNT
	 lmO57hM5DNMJw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Mark Brown <broonie@kernel.org>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Takashi Iwai <tiwai@suse.com>, 
	Michal Simek <michal.simek@amd.com>, linux-sound@vger.kernel.org, Jaroslav Kysela <perex@perex.cz>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ
Message-ID: <20261214-rampant-humble-hamster-001aca@quoll>
References: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:42:45 +0800, Yuanfu Xie wrote:
> xlnx_spdif_probe() requests the receive interrupt handler before it
> initializes the wait queue that handler wakes:
> 
> 	ret = devm_request_irq(dev, ret, xlnx_spdifrx_irq_handler, 0,
> 			       "XLNX_SPDIF_RX", ctx);
> 	if (ret)
> 		return ret;
> 	init_waitqueue_head(&ctx->chsts_q);
> 
> ctx comes from devm_kzalloc_obj(), so chsts_q is all zero until
> init_waitqueue_head() runs.  Once devm_request_irq() has returned the
> action is installed and unmasked, so an interrupt arriving in that
> window runs xlnx_spdifrx_irq_handler() with an uninitialized queue.
> The handler calls wake_up_interruptible(&ctx->chsts_q) when the device
> reports a channel-status change, and __wake_up_common() dereferences
> chsts_q.head.next, which is still NULL, at address 0.
> 
> A device that reports a channel-status change right after probe starts,
> for example because its interrupt enable and status were left set by
> the bootloader or a previous kernel, turns this into a NULL pointer
> dereference in interrupt context.
> 
> Trace from a v7.3 KASAN test kernel, driver module built from unmodified
> v7.3 source.  A test module registers the platform device, keeps the status
> register reporting a channel-status change, and delivers the interrupt
> through the IRQ core while probe is held after devm_request_irq().  The
> interrupt is raised from a kernel thread in the test, so the frames below
> show the injection path; the same test run with the interrupt raised from
> hardirq context ends in "Kernel panic - not syncing: Fatal exception in
> interrupt":
> 
>   BUG: spinlock bad magic on CPU#1, repro/79
>    lock: 0xffff88800af7bd58, .magic: 00000000, .owner: <none>/-1...
>   Call Trace:
>    <TASK>
>    _raw_spin_lock_irqsave+0x48/0x60
>    __wake_up+0x21/0x60
>    xlnx_spdifrx_irq_handler+0x88/0xa0 [snd_soc_xlnx_spdif]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_simple_irq+0xdf/0x100
>    handle_irq_desc+0x60/0x80
>    generic_handle_irq_safe+0x4c/0x60
>    fire_fn+0xe1/0x180 [spdif_stim]
>    </TASK>
>   BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>   Read of size 8 at addr 0000000000000000 by task repro/79
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
> 
> chsts_q is at context + 32 and its head.next at context + 96; both are zero
> until init_waitqueue_head() runs.
> 
> Move init_waitqueue_head() before devm_request_irq().  The queue is the
> only state the handler touches that is not set up earlier; it does not
> depend on any later probe step, and the failure path needs no change
> because init_waitqueue_head() cannot fail.
> 
> Fixes: b1d2a4cca20c ("ASoC: xlnx: add SPDIF audio driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  sound/soc/xilinx/xlnx_spdif.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, the driver
> built from unmodified v7.3 source and a test module registering the platform
> device: the report above appeared in 4/4 runs.  With this patch applied, the
> same test produced no report in 1/1 run and the handler returned normally.
> On v7.3 the patched driver builds with no new warnings with W=1, checkpatch
> --strict is clean, and the patch applies to master b3b75d4f18c4.
> 
> A reproducer is available privately on request.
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




