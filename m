Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=Vywx+Ymc7ZKde6k2pQz/UerLSTv3482MKqT4z4kXcvitEGfNhe3yQhK22Lr5FIedZUK2
	 bEw/AgfQlFLl92d5ngPF2GyWYgKrXttednaFPXvmj2LZ4ZoTz4g2ArS+zH/gY+9YH1/w2
	 Bve7V69jIIBLRGThGt/YEp8la2EWbaxPBGqw0LSxR1z7TKrw/7s4iSfyIU7/EH1ABtqVV
	 IPHtGvIsQbYOnjGXb4Q5r4lGLFT4da82KxI+Eh/I863HUdb5nf+3fwqL3xqsEZK6pcDE8
	 whanV2mCRODhPJV4lU129Dh/OsbJbqVGJwL3B30ykP9/9NxKNB99I5n79cYL37QvzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0t4DkNSCAgKt3dYlV1F8/WlxJT7pMMOFskTWSK7FmtA=;
	b=CZZX612qSyLD0tkRe+HWx5uXdxQVBLnHM+8nYLCpO78fpdg+ygTha2jBx3Ve19T6XD2J
	 azFBI5cnXstL3c3yLWvdBaO7PEHz5OaurPCwK2CSDmVVJDwcxTYs5b2UwiiqIZe5LOIa9
	 3Qcy9qgrp5nAWSgE7k2zr0Jci6YnTb/SMSMyXxmqrCIhe19HWYny8LVy5ZfDB0NgLO6Q/
	 5gp5pLE8xFSKa+bJIg3HV7qMnIRY+7h5HUHm9eBHiX3K1gTGTrWWRuE7UDwQjILcUlJtn
	 EBieoP8lraqC+gRmq2T2oULNGk4TYTZOxczxnm0xWJnvEtrLHGEwBzRr6bNgmE7cSXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsX5fjwm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E71D6072CB5;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsX5fjwm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2964D1F02828;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=0t4DkNSCAgKt3dYlV1F8/WlxJT7pMMOFskTWSK7FmtA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SsX5fjwmK/3bFre9M+9azArqyzxQC4cDG/2gVyhh8Wt31x58YmHVl+HFLRPGijZ3P
	 vqrGhgXVErFIa/Y+hwvKNOEdMuvZsX3Z3CqDsZp1+BZ3c3fcNXt1kAHy9M2tEM89LH
	 JtE9Roau0Ge6pIHI+g5tyzMHZfzjzNF8MkZmNc+R2KjxcYVkgfcoNFzxMMsggrw9dH
	 JA08c/R2mvMd9kOwE6wa0dXZuUgJR5y5EbpBVhj2Wz486gQYe+79g/BRUU3vrkixss
	 stqOrLWZhtTXoCiOfA2OocuwtFsEYKTxX4E3ZuHg+BeqjCa/asASLGez+kA6SjnUpt
	 pxqrLETbsj4Lw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: =?utf-8?B?U3TDqXBoYW5l?= Grosjean <s.grosjean@peak-system.fr>, 
	stable@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>, Kees Cook <kees+treewide@kernel.org>, linux-can@vger.kernel.org
Subject: Re: [PATCH] can: peak_canfd: initialize tx_lock before
 register_candev()
Message-ID: <20261214-infallible-formidable-raccoon-9eecf0@quoll>
References: <20261212044036.2934315-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044036.2934315-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:40:36 +0800, Yuanfu Xie wrote:
> pciefd_can_probe() calls register_candev() before spin_lock_init() on
> priv->tx_lock. register_netdev() completes the registration of the netdev
> by the time it returns, so once register_candev() returns the interface
> can already be brought up and used, while priv->tx_lock is still the
> zero-filled value from alloc_candev(). In that window a user who sets a
> bitrate, brings the interface up and transmits reaches
> pciefd_alloc_tx_msg(), which locks tx_lock under spin_lock_irqsave().
> 
> With CONFIG_PROVE_LOCKING=y (or CONFIG_DEBUG_SPINLOCK=y) the kernel
> reports the uninitialized lock:
> 
>   INFO: trying to register non-static key.
>   CPU: 1 UID: 0 PID: 99 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    lock_acquire+0x187/0x2f0
>    _raw_spin_lock_irqsave+0x3b/0x60
>    pciefd_alloc_tx_msg+0x66/0x220 [peak_pciefd]
>    peak_canfd_start_xmit+0x189/0x640 [peak_pciefd]
>    dev_hard_start_xmit+0xd0/0x3a0
>    sch_direct_xmit+0x17d/0x420
>    __dev_queue_xmit+0xaa2/0x1d00
>    </TASK>
> 
> Without lock class debugging the bug is silent: locking an all-zero
> spinlock does not dereference anything invalid, it just works on an
> uninitialized lock.
> 
> Move spin_lock_init(&priv->tx_lock) ahead of register_candev(). The
> statement has no failure path and does not depend on anything set after
> register_candev().
> 
> Found by a static analysis of probe() ordering in CAN drivers.
> 
> Fixes: 8ac8321e4a79 ("can: peak: add support for PEAK PCAN-PCIe FD CAN-FD boards")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on a v7.3 forensic kernel (commit c03c1a14507d, CONFIG_PROVE_LOCKING=y,
> CONFIG_DEBUG_SPINLOCK=y) in QEMU with a PCI stand-in device (e1000, 8086:100e)
> bound to the unmodified driver via driver_override; the window was widened by
> a kretprobe on register_candev() busy-waiting 4000 ms after it returns (the
> natural window was not tried). Bringing can0 up and sending on it inside the
> widened window reported "INFO: trying to register non-static key" in
> pciefd_alloc_tx_msg() with the unmodified driver in 7 of 7 runs; with the
> module rebuilt with only this change, the same trigger completed with no
> report in 3 of 3 runs.
> On torvalds/master b83b037f934ea2bc the patch was only applied ("git am") and
> checked with checkpatch --strict; it was not compiled there.
> 
>  drivers/net/can/peak_canfd/peak_pciefd_main.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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




