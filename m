Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=Tp/XWhX/DZ9vEm6kwiwfTzH9i+JSOMqzWGG0w0pbkj7UrowI1kBu84JU/ozQKF330p4Z
	 otmbAOMQkq3k9oeo5U8xV6i7xOnTG5TwLGqV3Fy+PH/Ww3Nf4g9XjmYtjp0aJjQcY4pLA
	 3w1/M8U8J2nA0M6sRgLzyfJGZZbUiBqwk0drprmpYJceXqH7uq+xJ5N076fkKD56IiQ+c
	 p5RNHJArPm1t01zPiRkffdcT3b9UGoQMqVgfVrJ/On0VSbof0wEK0PY8I5gi39cW0Wi+q
	 brlMdJWOqRqPU5CcvIxrPdajTw2KsPJDJV7OTUbI3peHZG2iVEpBtXIvMuQLynKu1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Us/NSAgV3Qvo9zZlIj6/cv60z1y/HjfBW0127SnOh18=;
	b=Y7wcaZ4bQ5W5/Wl610odYvXYT2nEylK6mNqz/+Mz5Xa2WEWPtA5PRlmocISz1pQ+asl2
	 Uk3P40fcEiRsV2T3zQg5pzfbJIV0mjqUrRmr1pTmjo338qFZDpmhyZl6TcIIwDv88yzVB
	 vvAspvnWura4py+vFBjn84e9KDFilkHZANBvkZ5AVQSjkUpC+XGsYJDwftIYUuq6Xw9jT
	 uM077Uwafu31w0GEQcD2EpTsVyhAWSiGDgduHRoYRH7lLtMgMVrVSBtM9wjl/6fjEE22M
	 GSQandkY/k2TyJ5noeSdIp+j6j2d+fy05g1RMRoWLrR3WudzMlZ3xkuQxTeptqCW5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvya7FMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2284F606DDB3;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvya7FMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530041F02803;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=Us/NSAgV3Qvo9zZlIj6/cv60z1y/HjfBW0127SnOh18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pvya7FMyN+1tCmGWe9HWN5+jM6BpMjAnlkjR3AbYNMXsk5IboWOP4Er3n4Ns0U4MU
	 8Qd36Jxg8hgmHJOS2nWs+QMf4keH45lkCOM+Ip6xafBbgGgjEQllinAg8tuvqf9+3f
	 t8YF8nWfkF6as+lGe8bKbTvWZ2kg36www4e9JUJcO+wjR+Vc1MrLpr0L4vUrMsW+ZV
	 7bRW2X6BI6H0QYBycn7Z0H5oeLCURkWwOvlIZfnFxbzkRBBVZUAjvVRemW0/aaZZAg
	 E88faIFy7aFTSr5y85eDbFQF6/BTer7u3Btr/kpCglZZ+h7rXvAYlx5G/9dzKSodMN
	 A8Wlq886LRpag==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Frank Li <Frank.Li@kernel.org>, stable@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH] dmaengine: txx9dmac: initialize registers and lists
 before request_irq()
Message-ID: <20261214-jolly-chubby-anaconda-13c13c@quoll>
References: <20261212144613.3793540-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212144613.3793540-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:46:12 +0800, Yuanfu Xie wrote:
> txx9dmac_chan_probe() registers the per-channel interrupt while
> dc->ch_regs is still NULL: the register base, the lock, the list heads
> and the channel reset are set up only after devm_request_irq() returns.
> The controller is already enabled (TXX9_DMA_MCR_MSTEN) and the interrupt
> handler schedules dc->tasklet unconditionally.  The tasklet reads the
> channel CSR through ch_regs before taking dc->lock, so a channel
> interrupt in that window dereferences NULL:
> 
>  BUG: kernel NULL pointer dereference, address: 000000000000001c
>  #PF: supervisor read access in kernel mode
>  RIP: txx9dmac_chan_tasklet+0x70/0x90
>  Call Trace:
>   <IRQ>
>   tasklet_action_common
>   handle_softirqs
>   __irq_exit_rcu
>   sysvec_irq_work
>   </IRQ>
> 
> Move the ch_regs assignment, the lock/list initialization and
> txx9dmac_reset_chan() ahead of the interrupt request.
> 
> Fixes: ea76f0b37592 ("DMA: TXx9 Soc DMA Controller driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/txx9dmac.c | 25 +++++++++++++------------
>  1 file changed, 13 insertions(+), 12 deletions(-)
> 
> Tested on a v7.3 KASAN+LOCKDEP x86_64 kernel with the driver built as a
> module.  Two virtual platform devices and an IRQ injected right after
> devm_request_irq() returns reproduce the window: the unpatched driver
> faults at address 0x1c in txx9dmac_chan_tasklet() 3/3 times; with this
> patch applied the same injection produces no warning and probe completes
> 1/1.  drivers/dma/txx9dmac.o builds with W=1 without new warnings and
> checkpatch --strict is clean.  Applies to b3b75d4f18c4; not tested on
> hardware.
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




