Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239278;
	b=dOJXZCjC9To3W6U+ZnjkYmgntZKJEw3dlf7zunU+D/4pBQ6ojdlyvPQaApACyABV6oN4
	 JFO3iI/8m704rmUWOOvLJcpdx2bfVBUvt7B9qhQxQiSBeBJygPQkvrTvyH3pYFdLmBNgn
	 jYOEkl7h8mTMbGqvu0d9HAgfeCvxtHjXsdsbRFBcLjuTrmLke8ejj63QoA55uh36Zdwnj
	 byfYlAiyjK0QOZ5D1w/QahkEbp9NLFLc9CtIjz/pa8oiTr8k4jDsARlzZEHy38BXQutQu
	 dypXhzLO2OGTlmcBesS7vemPXkJZpuPJhFVZhQTyHmQweXd600HjDuG+vtGokzV2OCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jHCRQa5NGgDCglvL0Q/xNM9B0MqA9U3fxiqcbKfXCRQ=;
	b=cvfKcy3gREVbQZPHC8A0HDB7NySbPqTUu8RCmDMmNbvdQkPsZAV4dqXi2l/lj2xvDb5h
	 qmdnEs8JMWhsyK5JYJSzoDJJupqjw8oh86gwmr8cHnZ5rOo7GhHE7IBcwkid5P6pDTZ1q
	 e3TFNXr7xjKst8ostsrgFPW/jmQFPXZ2f8wJ+oNCIcrCN6tQp3uBXqJ2wT5M4TLbCQ7AK
	 EKDdcHBH4Qm2m/H+jQFhmNwcFT+MMsqUflz53L3PpRjoC3pFn+Og+GrK2hyX6M0eyjXvt
	 YGG1Eillg9j/6GyY6HXb3AgjiRFs4qQVgm+oNCNrmEpTiIBSGQDx+Vathe9XCqmiJjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDrlJCF2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1604C606D226;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDrlJCF2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD301F01576;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=jHCRQa5NGgDCglvL0Q/xNM9B0MqA9U3fxiqcbKfXCRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CDrlJCF2Iwq9xEc19FQoCwoL3g01v/ql9D6r3UElQnysNNsuARIudwJYv0+BzOAJX
	 ebRYehBubpEE7fS/u/ndp5lLf1/DUnaarVxdOpgChEUKKZl5i+z9ikOKXo0AulptfS
	 rO51rYFUoBwoL2lZHVYXBs0H3emxcJwGiMdCws125plLHd9fKmeKozoYjoZg84ZHiS
	 mmzA9cYLyUCowo+euPocp0/p9XuTbnNDF4qc8D3t4SuoJHBT4eLGDr/O5Nf0b9Xu3H
	 CXV3JiqkRhdmd6i9cHtRjsqO2WH+PknRVgIYL0OADho0wt3uBRZy/3NQVlYKf9g4PE
	 RMfJhu9NR5Bmg==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Kees Cook <kees@kernel.org>
Subject: Re: [PATCH] virt: fsl_hypervisor: initialize lists before
 misc_register()
Message-ID: <20261214-terrific-meerkat-of-downpour-ccc999@quoll>
References: <20261212150540.3853554-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212150540.3853554-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 23:05:40 +0800, Yuanfu Xie wrote:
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




