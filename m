Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=hVd8C997s2Cw6sxiAXQL3QuM8fC/espJyvpG/Uv3ZASElG5rn/Lh1RuSsT0VBJNz9RN/
	 SZvcV7dUoBUEYsXcR8WxYetpf+D1MFebOaWC43vfhFaGJfoGDecxPdhnGDyl4gyD5aWR+
	 ooh8D07hm7CN6G7kvtwC51NO2CFYS4Eq5cLATrAvWOKcc9ZE0W5/Z0MFY6BwQxxaMNoiE
	 4o/MJCKJd3e9IxO/HYwvT77uZGKklI8x8H7GNitwVSy3b0ynQHvZ9IxWbgcuqaAoP/1Vh
	 z7p2Z3yZI1krmw0FTJvfOVIss990Q7le33987yqie7BFkPklBBtqbFAF/RHzF4IZr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KVWFHdlPFGMTnTXBqNNN3SAaZzO0+b3dnW9GZXz/DJE=;
	b=YCDf305sx+1wGJC70GVLhLeU0sCByscwE1PeJj8vcv3dKL/pNN6a49+ybNAUF5lFEEhR
	 bn8wBhzVmP/mpLsS0LIP8ZkB+vl2JEu0IAcwGJW66eHUKJRMZvgLs57ezrE4mu9pJIPdo
	 OuQaumReg5zDsl87QW3nSWllt7VQ6YC99poTPVw22YS0QmitcinWoJOZ5DxNuQQu9dUe8
	 h95CbsbAegwsCZr7gB0XMhMnOdnHi4rQ0u1bBpAkT1AQI4rBAUgPPbTMRcF3YkhH5BKqa
	 EAwM+Qi5lc4QSI7dCRkWjYiv91Ic+XJgs1Uoc+3+BRfAuEKdn5VVQSAmglxmMVoDaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbLjTdBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE829606F0E7;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbLjTdBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCF551F01808;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=KVWFHdlPFGMTnTXBqNNN3SAaZzO0+b3dnW9GZXz/DJE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nbLjTdBUDUhnKrkx7cT1YwCXgotcjgKUG+F8spRtrdh9O74B94Ux0CV5wnLcW3PCT
	 siaycAHvgEfZE1M70u7q8N4J1okSd2O/64kaWv3GZtxp8kUEcIZhLA9dBRCOA/n0cr
	 brRdENYZHWMzEt/rR43ySI/GEIZohJWEuxABht/0or/ojGH7VX11nfQ0oqjwxWYsAB
	 w16jJl4Ka5Q7fN2fDEaYMDlKoILi2yUXLCw9VSUdu3EQBsRWpR+tAQPeYOMw128KiJ
	 R/5EQ1JILBmyXBGo3XEUWGml0kH0RmPnDgTfhw2LBnvKzUTOXb4TPtNK2gtXFutYej
	 NktzwsUhw50zA==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: mv_xor_v2: fix NULL tasklet on early interrupt
Message-ID: <20261214-striped-paper-lemming-2c8de6@quoll>
References: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:22:47 +0800, Yuanfu Xie wrote:
> mv_xor_v2_probe() requests the interrupt at drivers/dma/mv_xor_v2.c:757
> and only then sets up the tasklet the handler schedules at :763.
> devm_request_irq() activates and starts the MSI line, so the handler can
> run on another CPU as soon as the call returns, while irq_tasklet is
> still all zeroes from the devm_kzalloc_obj() at :724.  Nothing in the
> driver quiesces the engine before that point.
> 
> mv_xor_v2_interrupt_handler() reads DESQ_DONE and calls
> tasklet_schedule() at :294 when the engine reports pending descriptors;
> it consults no software state.  A zeroed tasklet passes both the
> TASKLET_STATE_SCHED test in tasklet_schedule() and the count test in
> tasklet_action_common(), whose use_callback is also false, so the
> softirq calls the NULL func pointer and faults on instruction fetch.
> The fault happens in interrupt context, so the kernel panics with
> "Fatal exception in interrupt".
> 
> Request the IRQ after the tasklet, the descriptor rings, the lock, the
> free list and the channel have been set up, right before the engine's
> interrupt messaging and descriptor queue are enabled.  A failed
> devm_request_irq() now takes the free_hw_desq path, which frees the
> coherent descriptor ring and then falls through to free the MSI
> interrupts; the tasklet has not been scheduled at that point.
> 
> Fixes: 19a340b1a820 ("dmaengine: mv_xor_v2: new driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/mv_xor_v2.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> Tested on a v7.3 kernel with KASAN and lockdep, using the driver built
> from an unmodified v7.3 source as an out-of-tree module (CONFIG_MV_XOR_V2
> is bool and depends on ARM64) on an x86_64 QEMU guest.  A fake MSI parent
> domain and a platform device named mv_xor_v2 were used to reach probe();
> its two register windows are pages of reserved RAM, and the test module
> preset DESQ_DONE to pending = 1 before probe() ran.  A kretprobe held
> the probe thread for 3 s right after devm_request_threaded_irq()
> returned and an irq_work injected the interrupt in that window:
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0xf8/0x570
>   __irq_exit_rcu+0xf3/0x150
>   irq_exit_rcu+0xe/0x20
>   sysvec_irq_work+0x70/0x80
>   </IRQ>
>  Kernel panic - not syncing: Fatal exception in interrupt
> 
> This reproduced in 3/3 runs on the unmodified driver.  With this patch
> applied the same test completed all 60 injections in 1/1 run, the driver
> bound and probe finished, and the guest shut down cleanly.  The patched
> driver builds with no new warnings with W=1 and with the default options.
> The patch applies to master b3b75d4f18c4 and checkpatch --strict is
> clean; it was not booted on that tree.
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




