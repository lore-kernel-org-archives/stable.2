Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=mF7FdLmefmpzaK76HxMo0JAihmuvCkXPdzyJIXH8w9flSEl1RGWwVpfyYq+ZkJ1NS4GD
	 a4qJjJMKHFu6RTX2T++LDovTa+z5NeHi+aY4iXLeli46XKcTqGtgi1vTseJvuOTz+i3LK
	 Fcjc9zGFy2EIhTh8/Bk71WhlaR51/R8OVeKbBjSH7AAKOlPWPLZlh7ZmgKgt0DaLRROO1
	 mvkkoPKVyXRYUiZBs9h7hpq5MVi5h92jeFNTPM8XsdxZ/EGUfXc7sULN04b7d39652rCk
	 bTBslaUeagRXWdOo96vujyTokg0cWwExCKX5/Q1aPgy6j1jSfwDnsgXwAIJ3LgtLJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7H3tla+O+dJflKNdNcqui087oKFHI4rOnYxokBAnPVc=;
	b=ZEPnAzdi5imQqdsrt5ZLikizwjBobuqdjUtvNw0TOJu0W9pU4ky6gpNeT9aRtJYDRQWz
	 +Jx7eyjBt8Vk8AgRzJ4IUqO9PIUYqbvZPwst6Wu8MwFqUhmM5S7Xj7DHG9sw5+HNRkzpb
	 oEL/6gneFbOlz+WL+BCHUoaD/OG+Kry6w1PTjgocHfXv/B3PCij18FDDZqofn/zqLomWw
	 tfZOnVnl8UYDYnAR3XU7Uzo7W5E0liJEnZi8YxR0/qYNMkOQP7P3KA6yoMJbI0yaoZ51I
	 Xy6qP0bWgID34GhSroF6isTGskidpS3OlbnE4XCh8O22dskuD1xdWORi7rquC8p7CjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouLjTuL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EBC606DD9E;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouLjTuL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F346D1F02808;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=7H3tla+O+dJflKNdNcqui087oKFHI4rOnYxokBAnPVc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ouLjTuL5KK425oC09yOcqvMu3Kz5fQTYv23ub9tUJDrsgB9JfNccx0xzrW51ZWRQg
	 6dQ5PA7hqCmS8aFw1F6pNm3duDj80EJYgI71Tet3A7KjR1fF7rFnUDuHEkuoLgI82Z
	 1wwoZuvN74Ks9+ByBKrskM51O/ngOWRzYnGh4CHqitFsOlRr0zwxbflxzMxp6rLEI0
	 6bD/cJ4B+2Y9qkObfwB4Oj8qql0vCr+Qc4QA/mSln2HgyeVR5PHLBBNOgFl+cBtih9
	 PhYKjqaMGbc8toyRCY2OF+jXpAsy3NtB7Me7nyv96K69VMaxlkJzFC+sbesQN/aOzy
	 ea+9wVIuDgpsg==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>, Kees Cook <kees@kernel.org>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] virt: fsl_hypervisor: initialize lists before
 misc_register()
Message-ID: <20261214-fascinating-chubby-albatross-fee41b@quoll>
References: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150033.3832595-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:00:32 +0800, Yuanfu Xie wrote:
> fsl_hypervisor_init() calls misc_register() before INIT_LIST_HEAD() on
> db_list and isr_list.  misc_register() creates /dev/fsl-hv, so the
> device can be opened while both lists are still zeroed .bss.  The
> first open runs fsl_hv_open(), whose list_add() on db_list trips the
> NULL next pointer:
> 
>  list_add corruption. next is NULL.
>  kernel BUG at lib/list_debug.c:27!
>  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>  Call Trace:
>   <TASK>
>   fsl_hv_open+0x9b/0x110 [fsl_hypervisor]
>   misc_open+0x1a0/0x1f0
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   do_syscall_64+0x116/0x5f0
>   </TASK>
> 
> Without CONFIG_DEBUG_LIST the same list_add() writes through the NULL
> list head and faults as well.  Move both INIT_LIST_HEAD() calls before
> misc_register(); they have no failure path and no other initialization
> depends on their position.
> 
> Fixes: 6db7199407ca56f55bc0832fb124e1ad216ea57b ("drivers/virt: introduce Freescale hypervisor management driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/virt/fsl_hypervisor.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> Tested with a QEMU guest on a v7.3 kernel with KASAN and lockdep.  The
> driver was built out of tree from the unmodified v7.3 source, with
> asm/fsl_hcalls.h supplied as a stub and a test module installing a
> /hypervisor device tree into of_root; a kretprobe on misc_register()
> held the load for 1.5 s, and a process on the second CPU opened
> /dev/fsl-hv in that window:
> 
> - unmodified driver: list_add corruption and the BUG above, 3/3 runs
> - with this patch applied: open succeeded, no report, 1/1 run
> 
> The source builds with no warnings before and after the patch (powerpc
> cross build with W=1 V=1, mpc85xx_smp_defconfig, gcc 13.3).
> checkpatch --strict is clean.  On master b3b75d4f18c4 the order is
> unchanged and the patch applies.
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




