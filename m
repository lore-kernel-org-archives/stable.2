Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=3a0Zd5TJlxi2HkW7Obv9RJ5KbHxg7t5yF2gpS4jcdg6lwLDPtkb9cdURVp4U1qvJtb68
	 tIzX2HOhhkVDXsicHLECJhHSkYHv8/Ej1GCyXFGGru6LzC4r3xpTxzkoqA0QmKv7N/oXu
	 /liE0iAfPzQTQCq0EXWfdEIDXf1iYrzawMHP4/ELUvzCshLHXEncod1ILNCfZKEaGwQNf
	 Ulhwxjb2uZW8KmTgI5IMTaUKn4VtSt6X0+UtFdRKDuqAc5inuoi6631ZxFwKIqWEwvvBd
	 yROhgHA3Yl2BdUL2IL+VO3Yn3kuWzx+XU7UY6WsxrkrxB77+o+slBKJjOFSdjNbXAfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/WuW+JJMidF3LXzXBZPwiPfVUteg1WjD8akjySmnu0k=;
	b=0sY8LJafzsSExRjamXDj7MyjVBBrQz7yaNeiaKadANpj5/k1ubPXLza841sULOMT5mTs
	 4lKp44EiVwx7iwBjFttxK9ACCbTuH+GGHaFhSNCc0PcC+VxOmxGxY9rGboe77pUNQT/uA
	 QYJCtg/iOsewI788+apfP+Hi2M89zUyNcd/PqnU/huQYanuf4y40wUGcEDD34orfknpVJ
	 veCm63eV2tisZCHlKuuFbLoYGHSwavItU1djQKkIy2I5RO5p576Cw/N029f88YYAqQvoK
	 PK3pCyf6RWJOHxSBjKDTJmO0RTvE+qneAYE9TJMx1nr+AfByA4U+Dk2I9EW0kUULrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSE5itpw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5C76072C98;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSE5itpw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CD31F01D63;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=/WuW+JJMidF3LXzXBZPwiPfVUteg1WjD8akjySmnu0k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YSE5itpwngA+EurEZ0yuQuMVsb5kunFYXtTXpVAa+Zn7k4plztuDPTpd79QECmJT9
	 a2x0E0Z0ZLEppkaeqxnUvaapILM2bT9WVE1KrACasHTSfzcGpbR0GOey9p0TaQ7ckm
	 3qpPwDNO+TCLZJ3VU98YAoJXeU8EcUF2c0VKBve2G8aMOtRwHxDEimhbkoVWuKPeD6
	 okPARDX+u0XO5cGiDjnAOuzEmIBh4b0kShUaIgClN5A56i3DZtntlN6zP6HNfi9Ifw
	 y8BYL5zTxaeQskxt7HZQf+gCbj9GgMz8vThQVcIPAGaz02A56eRVpHdl3qWce7tHOl
	 MLsWKpzRzRhWQ==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: pl330: initialize the DMAC before the IRQ
 request
Message-ID: <20261214-influential-honorable-dolphin-434aff@quoll>
References: <20261212073342.3130174-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073342.3130174-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:33:41 +0800, Yuanfu Xie wrote:
> pl330_probe() requests the interrupt before it initializes the parts of
> the DMAC that the handler uses.  The IRQs are requested at
> drivers/dma/pl330.c:3074 and pl330_add() is only called at :3087; it is
> the function that does spin_lock_init(&pl330->lock) (:1967) and
> tasklet_setup(&pl330->tasks, pl330_dotask) (:1986).  pl330 itself comes
> from devm_kzalloc_obj() at :3027, so until pl330_add() runs the lock is a
> zeroed spinlock_t and the tasklet has func == NULL.
> 
> The IRQs are enabled as soon as devm_request_irq() returns (flags 0, no
> IRQF_NO_AUTOEN), so an interrupt delivered in that window reaches
> pl330_irq_handler().  pl330_update() takes pl330->lock before it looks
> at anything (:1650).  With pl330->pcfg.num_events still 0, the check at
> :1676 reduces to "any set ES bit", so a set event bit sets
> dmac_tbd.reset_dmac and jumps to updt_exit; :1736 then calls
> tasklet_schedule(&pl330->tasks) on a tasklet that was never set up.
> When the softirq runs, tasklet_action_common() takes the !use_callback
> path and calls t->func(t->data), which is NULL (kernel/softirq.c:999).
> 
> On a v7.3 test kernel a DMAC that still reports an event bit at probe
> time gives:
> 
>  INFO: trying to register non-static key.
>  ...
>   register_lock_class+0x6ae/0x7a0
>   lock_acquire+0x187/0x2f0
>   _raw_spin_lock_irqsave+0x40/0x60
>   pl330_irq_handler+0x41/0x510 [pl330]
>  ...
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0xf8/0x570
>   __irq_exit_rcu+0xf3/0x150
>   sysvec_apic_timer_interrupt+0x70/0x80
>   </IRQ>
> 
> Before f6f2421c0a1c, pl330_update() returned early while pi->pl330_data
> was NULL (it is assigned in pl330_add()); that commit removed the early
> return together with the struct merge and left the handler running
> against a half-initialized DMAC.
> 
> Move the pcfg->periph_id assignment and pl330_add() ahead of the IRQ
> loop so the handler always finds the lock and the tasklet set up.
> pl330_add() only needs pl330->base and pl330->ddma.dev, both set before
> this point.  On a failed request, free the IRQs already requested and
> then call pl330_del() to undo pl330_add().
> 
> Fixes: f6f2421c0a1c ("dmaengine: pl330: Merge dma_pl330_dmac and pl330_dmac structs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on a v7.3 x86_64 QEMU guest with KASAN, lockdep and CONFIG_DEBUG_LIST.
> The test kernel has no CONFIG_ARM_AMBA, so drivers/amba/bus.c was built as a
> module (its two initcalls folded into one, three symbols stubbed) and a test
> module registered an amba_device for periphid 0x00041330 backed by a reserved
> 4 KiB page and a fake IRQ line.  drivers/dma/pl330.c was built from the
> unmodified tree source (sha256 7241bf8e4258), with -DCONFIG_ARM_AMBA only to
> work around the #ifdef in include/linux/amba/bus.h on x86_64.  A kretprobe on
> devm_request_threaded_irq held probe for 1500 ms after the handler was
> published, and the fake IRQ was raised from a timer/irq_work in hardirq
> context throughout: 3/3 runs gave the two reports above, and with this patch
> the same setup completed probe ("Loaded driver for PL330 DMAC-41330 ...
> Num_Events-1") and powered down in 1/1 run.  Build with W=1 on the same
> kernel: no new warnings before or after.  checkpatch --strict is clean.  The
> order in pl330_probe() is unchanged on master, where the patch applies.
> 
> A reproducer is available privately on request.
> 
>  drivers/dma/pl330.c | 23 +++++++++++++++--------
>  1 file changed, 15 insertions(+), 8 deletions(-)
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




