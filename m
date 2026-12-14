Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=ZP/I+lRAPd3rOe9zPzfAZ+mtNwwKfCV8GJIZIEG1vRlTlZ4MrRAsovSRE9lf3kxtuM8H
	 cvi+KJct5bkU6twA3hmIwhjf3OQgLm7kT7I+Fq+M9x7K3gk7Viz1rylhDPdNewPxtP1l9
	 8DJOBGkHfrdPHWsb1Np/IrkP1rZVqoWwQdogXZ3pnavcLH65SCocEeIk6Wm+zafpO2OX0
	 Rw7vvYZ4hMmHqg5Wc6sY01fD2pvfamZeHrZF5nIth4L74lr8oki6Vnebb+/J9oznBmsml
	 YrqTts1UKkM+OA4V9ToV6QovG+MxEK51aSLabnY0JYOBpaUnypCv7UoAPzY5+c+SVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=je7N7z6vZz5s6Xc+LIVkG7FVwhlPLT+6Z+xcnqMd2fg=;
	b=j3PAAhiieXoqiOe/o2j79NvWzDG4kky36CnCAjnXvGZprWCs58QMz570rNLPfwuLPhXs
	 HX7PZsRym2U3T9tl/v2BuTLKiV9dWVyRRBmI4dv813eRe2zP8WWf//ZmPG3U0jLn0CSGW
	 BJsqaoNO4XB7A49QpBvMNwerwghhyrmZlvsfzFdUNfdGMcEZ0EpDPf+NadAQyfHYlRQD/
	 qcgQpAwR5w0rOTMpqvWkQYAi/9rOdjovQcaqz0QAjqamAOe5Ro8M20mLs0HHng/T9ZlRT
	 GzX5smEi//2+EIIwHrRcWygw1lb5ujR1wuObFo18zfO80iXU7Vs4GtNPZd92J5fQr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QRew/tMM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E286072C96;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRew/tMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C646F1F0283A;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239283;
	bh=je7N7z6vZz5s6Xc+LIVkG7FVwhlPLT+6Z+xcnqMd2fg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QRew/tMMqYyW4Q+TPqrQTaq65feK1AC7oov+1Z1fP18tvQfpjisgE7M+oqQC8joz0
	 /hScsf/cHSo9JUMnrS8m/DGTb8674TCtxWThhFdz8T/Ys4sJhZZMyETnofO658DzQy
	 0/kY3aarUUssm6bx1/c9+NGNoKF3m+a8lcgmLXutGFJE0XLC2V0WMDiK34ibq+GCxX
	 8RHjhadCMMjZ9WkeiC9liLVPkYYitXUd0+zmeHKT6aJPrgkpZWQxuT2JtSYlToTr0F
	 KpcHsSf+2fq35KFTtlTT9qvLDNWvF0RbpQmbGTm7lBEKqn/r805OUkQJHrUKpbhn+T
	 VYaTtUy84YexA==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: richard@nod.at, vigneshr@ti.com, linux-kernel@vger.kernel.org, 
	miquel.raynal@bootlin.com, stable@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste IRQ
 handler
Message-ID: <20261214-gracious-kraken-of-drama-ebffe6@quoll>
References: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:42:21 +0800, Yuanfu Xie wrote:
> flctl_probe() registers flctl_handle_flste() as a shared interrupt
> handler before flctl->pdev has been assigned.  The handler dereferences
> flctl->pdev on its first line:
> 
>     dev_err(&flctl->pdev->dev, "flste irq: %x\n",
>             readl(FLINTDMACR(flctl)));
> 
> flctl comes from a zero-initialized devm allocation, so flctl->pdev is
> NULL until the assignment near the end of the probe function.  If an
> interrupt arrives on the shared line during that window, or if probe
> fails before the assignment and devm tears the IRQ action down
> (CONFIG_DEBUG_SHIRQ=y makes __free_irq() invoke shared handlers once
> unconditionally), the handler passes &NULL->dev (0x10) to dev_err(),
> and dev_name() then reads dev->init_name at offset 0x60, causing a
> kernel oops:
> 
>     BUG: kernel NULL pointer dereference, address: 0000000000000060
>     RIP: 0010:__dev_printk+0x2a/0xf0
>     Call Trace:
>      _dev_err+0xd1/0x110
>      flctl_handle_flste+0x50/0x90 [sh_flctl]
>      free_irq+0x34e/0x4c0
>      release_nodes+0x5a/0x90
>      devres_release_all+0xec/0x140
>      really_probe+0x234/0x3b0
> 
> Move the flctl->pdev assignment before devm_request_irq().  The
> assignment only uses the function argument pdev and has no dependency
> on the pdata/nand setup done later in the probe, so no other failure
> path needs adjusting.
> 
> Fixes: 3c7ea4eccfd2 ("mtd: sh_flctl: Add support for error IRQ")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/mtd/nand/raw/sh_flctl.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> Tested on the shared forensic kernel (Linux 7.3.0, KASAN + LOCKDEP,
> CONFIG_DEBUG_SHIRQ=y).  Trigger: a stub module registers a platform
> device named "sh_flctl" (4K MMIO at 0x10000000, IRQ 5) with no
> platform_data, so flctl_probe() fails with -EINVAL and devm tears the
> requested IRQ down; the DEBUG_SHIRQ self-test then invokes the handler.
> With the unmodified driver this oopsed in 3/3 runs; with this patch
> applied the same trigger ran 2/2 with no crash, the handler being
> invoked safely both times.  On torvalds/master b83b037f934ea2bc the
> patch was only git-am'ed and run through scripts/checkpatch.pl
> --strict; no build or run was done there.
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




