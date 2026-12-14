Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=eX9Y9hZdDlPIrKqj3TaNaytT52P3LaWXG9uIp74gtERYgbE6IAf1B2DFGdn1n2tSB28V
	 Ix3r/cID/KImxzGr91Svb6/tHx8Wg9wNbq+ZHJNxW5pz6RINyzuCmqXzfP/KFJcGPawuA
	 aSPOXXE9C046n5Tinf8VdfzVdgpQOXUXXB31UKBh7NV1+dsRSQ0HYv8am9FZuZkMuyYr/
	 SwBbtYsh+BVyQwvubQ3lYoC/0sc3vHuMjaAGBfe5fG7xqK4dJtYD3hjqpqtRl1XtpAG40
	 Ag/3ckU79q022BofbRZXrKuWo9SNU9w+iFZ+90zWVcxdZH26kXXbHTb/frhNgbWuF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lKpDP7EN3jyegOJ7FYuFtq0zCUzB3qssqpCHKUqCAvM=;
	b=LiXAo/K8uIh1DpMafktHzmm+OiYNF1se5nyLVy4RJK0XUwqNplSj5QtfXDDprG4700rN
	 Yc2qKjHZdUXKL7LXrdLWt3ACl+8cB0bYSjMDo9Se1/4mx4a784ti9s7UllALM6ZrqnGaz
	 8WGyji7q2i9XMm8t2A408h6qAV8IZ4j21HkdF3YVu8kUvMmZkdwKmQibK+aKblR5OJ4YM
	 Qm31CsOgW/jvFagPFxRQq9RWDEWu+cmUicHOrToyGgaLwvCNf0rTWA5CByWjFz3XIOMMP
	 w2xfd6rwW6wUN2VcO9EA2a9GrfLjqtTBJslf/rej+eS7A57xKvtkonVPHowiPA7A7UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxmK9tku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE746074AAD;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxmK9tku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B368F1F0280B;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=lKpDP7EN3jyegOJ7FYuFtq0zCUzB3qssqpCHKUqCAvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oxmK9tku0gC5zArqONSHVnmqVgfUpgu0XVEsQTFG2aXGpKjJD1Y+h5rqwqK3yZ09s
	 wPSr6xIKDL8JLTwo1GEuESqDpVT1gcLMET3zPFu3wnDehcuummDlIToTqJK6QAghC+
	 4MjFNxW9VyaTGZ4sMF5bYvgAk2gL1HEqQeUxZ76QE2kLDMbWXRZ9EGRJk+M2byoAxV
	 lanVylCAjbTYYxxv7WPDAZLXgeF/fqGdpPYJeFtf/BooGw5gYYDE42KjPN3zEXLP1g
	 3K5TzUJ4uRE45a/8arMGML+eXWs8/uDpNNFN9x7hIqKr+vZHmxxLY2xrpsegWGsvy/
	 M5H6VXAkk/5XQ==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: yangbo.lu@nxp.com, netdev@vger.kernel.org, richardcochran@gmail.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH] ptp: qoriq: request IRQ after driver state is initialized
Message-ID: <20261214-abiding-mammoth-of-infinity-d2aa7c@quoll>
References: <20261211150033.1661866-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211150033.1661866-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:00:32 +0800, Yuanfu Xie wrote:
> ptp_qoriq_probe() publishes ptp_qoriq_isr() on a shared IRQ line before
> ptp_qoriq_init() has run.  The ISR unconditionally takes
> ptp_qoriq->lock and calls the ptp_qoriq->read function pointer, but
> spin_lock_init(&ptp_qoriq->lock) and the ->read/->write assignments
> happen inside ptp_qoriq_init(), which is only called later in the same
> probe.  At the moment request_irq() returns, the kzalloc'ed
> ptp_qoriq struct is still all zeroes, so any interrupt on the shared
> line (or the fake handler invocation that free_irq() performs for
> shared IRQs under CONFIG_DEBUG_SHIRQ) runs the ISR against an
> uninitialized lock and a NULL ->read, leading to a lockdep warning
> followed by a NULL function-pointer oops (RIP: 0x0).  On a v7.3 kernel
> with CONFIG_DEBUG_SHIRQ=y, triggering the probe error path after a
> successful request_irq() gives:
> 
>   INFO: trying to register non-static key.
>   CPU: 1 UID: 0 PID: 76 Comm: insmod Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    _raw_spin_lock+0x31/0x40
>    ptp_qoriq_isr+0x82/0x210 [ptp_qoriq]
>    free_irq+0x34e/0x4c0
>    ptp_qoriq_probe+0x1e1/0x240 [ptp_qoriq]
>    platform_probe+0x63/0xc0
>    really_probe+0x12c/0x3b0
>    </TASK>
>   ...
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   #PF: supervisor instruction fetch in kernel mode
>   RIP: 0010:0x0
>   Call Trace:
>    <TASK>
>    ptp_qoriq_isr+0xa6/0x210 [ptp_qoriq]
>    free_irq+0x34e/0x4c0
>    ptp_qoriq_probe+0x1e1/0x240 [ptp_qoriq]
>    </TASK>
> 
> Found by static analysis of probe() ordering in ptp_qoriq_probe().
> 
> Move the request_irq() call after the ptp_qoriq_init() success path,
> and route the two no-resource error exits to no_node (nothing has been
> requested yet).  A new no_irq label unregisters the PTP clock when
> request_irq() itself fails; the remove path is unchanged.
> 
> Fixes: c78275f366c6 ("ptp: Added a clock that uses the eTSEC found on the MPC85xx.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested on Linux v7.3 with the driver built out of tree, and a QEMU
> platform-device stub that registers a device named "ptp_qoriq" with only an
> IORESOURCE_IRQ resource: without this patch the probe error path hits the
> free_irq() DEBUG_SHIRQ fake handler call and the kernel reports the lockdep
> warning and the oops below in 3/3 boots; with this patch the same test
> completes with no warnings or oops.  Built with W=1, no new warnings, on the
> same tree; on torvalds/master b83b037f934e the patch was verified with
> checkpatch --strict only.  A standalone reproducer is available on request.
> 
>  drivers/ptp/ptp_qoriq.c | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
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




