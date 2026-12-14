Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=LhYWdffkuNOu/1NPTQVGswcUk7HeZW/mmcmXtQFrzekPg2p4113XjTe95eOelW5atEiP
	 MpOLjkiP/EYsBRD/UfDvD12g4ghryI0m9YbkGOnxHYsi/9jYDkXowulLlJnINb8y9vsnG
	 2bPnTjDHcYpQFsVbPtg/kJXJOEsiGZTWdelW596JF04lxYodjqJdhQpSTndM/TrxrIiwc
	 fys2xUFpyN4ZH0++QXhh8MXVFPT9qS0lsEW7rbLtoAFyOdCLJSACNHd2nmqG4mfgkmBHA
	 vPPswUiPmwsWEhufvlYguT8xL79+by24knU5fy61ohuYLzqCE15kPuZiwvfKcXHjAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DbK0UcyaN/vv9DIBbZIakoEOqBkGyaVjlP1yr38Px5w=;
	b=d1pMfKq/xvTBc3spy+Q2wRzv46DWwet6f7HJtTf4UHupTVaHoK/Dkd8SIoh0lNxaaiYD
	 oDxj6lL9xGFYRIrpMp4NGEqjV8TTc8vdocLSbRimQ5tS0jndF0mA1DtpSqrc++WK30zKw
	 QqJLnGEFTHr/9XOpIgpXmzTEl7iqGUUvEbSLQ4DvI/qlMmXgTohv52Y8JOfu4LHMeDmnX
	 43rqcAeDDZvFu/oFN15j6dMdYvgZn7zf12A82UARgOS6nXgQEv668rGGo3OjmVwlJCu2g
	 qgm76RJ+tZ5RrVnYJdn/k9QdBUS/BVz14JhCbwSkeRvyNaSJE5PESjcgBSq/vf7BcfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="na/q8hcX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F566075CC8;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na/q8hcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D991F0180F;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239287;
	bh=DbK0UcyaN/vv9DIBbZIakoEOqBkGyaVjlP1yr38Px5w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=na/q8hcXosdmSKKN4wE2u8HBCWRgWIm5eJBo1zm4LJ3+4ZJQYLEr0Nm3hSPIp+xzD
	 mM8VnS28FQKmqZyx7BXLOtoQ8SQCAwG2EBp7hL4Fe0tG/dhq/HEXc9THb1RC084eng
	 fRRaNoBgDDQn20LIMT59SMizFtE0LB9BLz3hn4Hl20Q2iGIwPjwNaL7TNRgNICdKi9
	 iAFleMeZk9Dy5AkxslCZNXJmqtWzW57dWijmMcgqUUTqcZGSQMID18VPJPtSOS/EvQ
	 rye903qOZ/qVt3cceYyDIkl1hVUrCemq7XJwCIVwVX7pmPoJxzxtkkd5UU+ASLusFw
	 nueq9bT1n8cmg==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Fei Li <fei1.li@intel.com>, Shuo Liu <shuo.a.liu@intel.com>
Subject: Re: [PATCH] virt: acrn: set up the ioreq handler before /dev/acrn_hsm
Message-ID: <20261214-mellow-rose-hare-71b1d0@quoll>
References: <20261209214304.1045803-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261209214304.1045803-1-yuanfuxie@stu.pku.edu.cn>


On Thu, 10 Dec 2026 05:43:03 +0800, Yuanfu Xie wrote:
> hsm_init() publishes /dev/acrn_hsm with misc_register() and only then
> calls acrn_ioreq_intr_setup(), which registers the hypervisor upcall
> handler (acrn_setup_intr_handler()) and allocates the ioreq_wq
> workqueue.  ioreq_wq is a file-scope static in drivers/virt/acrn/ioreq.c
> and stays NULL in between.
> 
> Once misc_register() has added the device, a process on another CPU can
> open /dev/acrn_hsm and run the ioctl sequence ACRN_IOCTL_CREATE_VM,
> ACRN_IOCTL_CREATE_IOREQ_CLIENT, ACRN_IOCTL_DESTROY_IOREQ_CLIENT while
> hsm_init() is still between the two calls.  ACRN_IOCTL_DESTROY_IOREQ_CLIENT
> reaches ioreq_pause(), which calls drain_workqueue(ioreq_wq); with
> ioreq_wq still NULL, mutex_lock(&wq->mutex) dereferences the NULL
> workqueue and oopses, killing the task that called the ioctl.
> 
> Trace from the v7.3 KASAN test kernel with an unmodified acrn module; a
> test module holds hsm_init() for 2 s right after misc_register() and
> fakes the hypercall returns, so a program on a second CPU can run the
> ioctl sequence inside the window:
> 
>   BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>   Read of size 8 at addr 0000000000000078 by task repro/81
>   CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1
>   Call Trace:
>    <TASK>
>    __mutex_lock+0x109/0x1500
>    drain_workqueue+0x28/0x1c0
>    acrn_ioreq_client_destroy+0x38/0x260 [acrn]
>    acrn_dev_ioctl+0x9b9/0xed0 [acrn]
>    __x64_sys_ioctl+0xc6/0x110
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>   BUG: kernel NULL pointer dereference, address: 0000000000000078
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x78 is &wq->mutex + 0x58 with wq == NULL: the mutex_lock() at the top
> of drain_workqueue().  On a kernel without KASAN the same call
> faults and the ioctl task is killed by the oops.
> 
> Move acrn_ioreq_intr_setup() before misc_register() so the upcall
> handler and the workqueue exist before the device node appears.  The
> failure paths stay correct: when the workqueue allocation fails,
> acrn_ioreq_intr_setup() releases the upcall handler itself, and a
> failing misc_register() now rolls both back through
> acrn_ioreq_intr_remove(), whose destroy_workqueue() is skipped while
> ioreq_wq is NULL.
> 
> Fixes: 72f293de3ff4 ("virt: acrn: Introduce I/O request management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/virt/acrn/hsm.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU/KVM guest on a v7.3 test kernel with KASAN and lockdep,
> with the acrn module built from the unmodified v7.3 sources (the two
> hypervisor upcall helpers the guest kernel does not provide are supplied
> verbatim from arch/x86/kernel/cpu/acrn.c, since CONFIG_ACRN_GUEST is
> off).  A test module holds hsm_init() for 2 s right after misc_register()
> and fakes the hypercall returns, so a program on a second CPU can run
> the open/ioctl sequence inside the window: the report above came out in
> 3/3 runs with the unmodified module.  With this patch applied the same
> test gave no report in 1/1 run and the test program exited normally.
> The module builds with no warnings before and after the patch (extra
> kbuild warnings enabled); checkpatch --strict is clean.  The hsm_init()
> order is the same on master b83b037f934e, where the patch applies.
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




