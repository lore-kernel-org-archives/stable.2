Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=rsyLYXCJr6ufHiCvrPrA07A2nrbScQWPtXJfQC9FS2/FMn/dOCfTiPArJ7h3mNvA/Nex
	 e5HUtXLHke8eew69rZorBSir1hhdCnekRs0C2lgHxyzfafaIA+UA1B7n685wfDI4rOjfY
	 +pnx0qUVWiAj3iiGkBfd5fOw9jEtoDM3sUk8ToUOrHdtHDoNj62+xRpIXmjtQjf8vqhmC
	 6kaGdeANgD14lhBAEnyFLtg2HKA9XEltyCORnc9md1ySF7PPdbgEqf6s/jRu9cVyN8Pn7
	 MJVGyu4nolt3ZQ9x+bZfW1On+vl1SD1/J0t36tlHCFawn8AYd63AJnkV/FIlC6AIrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fUlI7iNjvCISKLTzqjbgrlzR9jj3wMWik/OBCz/Acg0=;
	b=hurrbRqUxuSE0IsFIfB+2mIW/7sDoIaRPvOFCFPGtO5hm0+2/V9LO0a4fTlMBz9HIy5N
	 3X8wC+nPMmRfMCYy/TJhVWCRTycULWaT/y1oK3BAL3HTp+WfmLwvzDxLj41mmw+BIcjx2
	 JnzGzm08TkCQtMSJplxRhKHWWxiSUZ44fBKgfFWYyeQSpjz48qSLniK+0k4nPNkr76pZS
	 KVaP0J2c543/nrVSFnXuCbd0CyEc8NuUXoVBOPusREdemRiILuhaWNuUFwjh5taT/MvaZ
	 c+WobIjOUrRTREEkPj0N2W+0jPCybkrqvT/iDUrI8dXycpdD4k4wA3iBDs+Xqk+U4UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ0ACT6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A20260753E3;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ0ACT6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4471F01811;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=fUlI7iNjvCISKLTzqjbgrlzR9jj3wMWik/OBCz/Acg0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NJ0ACT6OTNLVo5Q87TXQjX+jQdomq/v9fElsNa517DbnXcDHz7JD0djNeFjVrjDDn
	 Favo4yNR9yw77vDzd5Yhp7NgPJXfLDKTWBXqDZzmuxwVtNMhX7OUHVYm4tniH+tXIX
	 K6zC1P2X36yKbO9g08KW9xYmAlf9JRG2xTzPgw/96Yko+aBvlOPVk9zHEU3yMwONkO
	 6hx+DGJ+5PfIie3I1N3l7f5BgLjPaT0pIvx3KNXHSwsMOsXN2neClS7L+2ibDKdYyT
	 aR8bveG8kr+CG9LyKNeGt41WuSrD3qC9k9HZQdTxv7q/dn5Tj2O43BcriVfQVtudyf
	 hp1ZkAS28y5sg==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Dave Jiang <dave.jiang@intel.com>, 
	stable@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: idxd: initialize perfmon before setting up
 interrupts
Message-ID: <20261214-dynamic-agile-raccoon-67f3dc@quoll>
References: <20261211132534.1369608-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211132534.1369608-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 21:25:33 +0800, Yuanfu Xie wrote:
> idxd_probe() calls idxd_setup_interrupts() before perfmon_pmu_init().
> The former registers the MSI-X handler with request_threaded_irq(),
> which enables the interrupt immediately. idxd_misc_thread() calls
> perfmon_counter_overflow() when a performance-monitor overflow
> interrupt is reported, and that function dereferences idxd->idxd_pmu,
> which is only assigned by perfmon_pmu_init(). A pending perfmon
> overflow that survives a device reset, or any overflow reported
> during probe, crashes the kernel with a NULL pointer dereference in
> perfmon_counter_overflow().
> 
> Initialize the perfmon PMU before the interrupts are set up, and tear
> it down on the error path after that point.
> 
> The crash seen when the interrupt arrives during the window:
> 
>  BUG: KASAN: null-ptr-deref in perfmon_counter_overflow+0xb1/0x240 [idxd]
>  Read of size 4 at addr 0000000000000410 by task irq/24-idxd-mis/329
>  Call Trace:
>   <TASK>
>   perfmon_counter_overflow+0xb1/0x240 [idxd]
>   idxd_misc_thread+0x525/0xac0 [idxd]
>   irq_thread_fn+0x45/0xb0
>   irq_thread+0x275/0x470
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
> 
> Fixes: 0bde4444ec44 ("dmaengine: idxd: Enable IDXD performance monitor support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/idxd/init.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a QEMU virtio-serial-pci device through a dynamically
> added PCI ID and a stubbed register BAR. Injecting a perfmon overflow
> interrupt right after request_threaded_irq() dereferences the NULL
> idxd->idxd_pmu in perfmon_counter_overflow() (3/3 runs); with this
> change applied the same injection produces no warning. Both the
> unmodified and the patched module build with W=1 without new warnings;
> checkpatch --strict is clean.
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




