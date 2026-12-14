Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239284;
	b=p+dYn6n5Cjcx9khSOOOGQxHt3ZZ8WcN2p5OznW7YV4nYFhC6uK20qLtAFo/6eZcTorec
	 SfZj9bwapHyzps7yvDYBcTiGeIyYwA7Fwe4rWx5DGz0PmfW2x0lNVrdbozMdqOgrZrbyk
	 kApXJ082DlcYmYCx0nwR56E8PnpzIRubf5zFOpZeS+8AMvpabUrCldqhS8nyPTfpimzLk
	 6UwtiRBn93Ok/dHt6siepnqgvS7fHDF1U8Xtnmqg/6kToYCN+bimJ1+E3HfNrgUdx3CN5
	 i0K4zz/K/A4bxmzEdJKzg/jwRf8gLcVOsRmNfjKNOp8gFctolGvLf/FPMPiFhHNVbRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vk5KuLYOIJuBBL6D5KbnP3A1aT0ti2rBvbQHCknmglw=;
	b=2aYz1R6JRhkf/he7WAzacvtyciJoUcTXQMtnfFbcMjkHuWVtMfUWewhIzWGUAq0FNu5n
	 M1SbafgmmlfX98WpAWOwlKBuC8qe+7jKy5iN0+c/DSAF3oircIp8v9S/en21F6s/i9zj1
	 SLa/Dxj6fpfZoSPoqaaEzb1RcX5re63HKwOMI+UDVkY7aL11vJRljeulr/JjzxGsyqTAn
	 venF29lF7bbEbPcsiJlBAEHiyOtIlR5wnASflPpIwSkHS9BCRHsiPuzI4zglttZ1euJdq
	 F9DN6Ti2RoN9d/cFLvH1T51xCiTdRj39Ep4Jn+SCMKcTQQ4ddyYpvO9M6dKFX7Wzx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+duZa7m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A70607396D;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+duZa7m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C87251F031C6;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=vk5KuLYOIJuBBL6D5KbnP3A1aT0ti2rBvbQHCknmglw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M+duZa7mg2432BVdxjf5VgWvyxqXWTPgQtqoRdXmdgrKhkSwaEA+3qhk2sFkn8dp+
	 JhjUBeXYVovkPdQ/NfUA8U1tdunPpC4sD5n6vAUN8x+jdHwoJ7UKdfZRvKcbz1p9/a
	 GCQpOJUpkCGH5ZQ+uKuavLkc4qv7Hbg35kGL6ZpwlxcnWG3r138oVtcYhWBNGMVuvh
	 SQPX69GKgCCsy3aSq4kvRvbPZp6bT/v/HyUv+m5nrZQlc3DbYE47o+P+Yqlr5GDjTP
	 uWjGRKUgI4Y4EJoRsBcH3IXkxF+qQTZcNJhmDELVXZX2neV2D+84GdlGMUURonL5f8
	 +rgKWebVw88Rg==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: stable@vger.kernel.org, dmaengine@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>, linux-kernel@vger.kernel.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: pl08x: allocate phy_chans before request_irq
Message-ID: <20261214-lovely-jovial-beagle-a21e09@quoll>
References: <20261212034313.2877586-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034313.2877586-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:43:12 +0800, Yuanfu Xie wrote:
> pl08x_probe() requests the interrupt before it allocates the array the
> handler dereferences.  It calls request_irq() at :2848:
> 
>   ret = request_irq(adev->irq[0], pl08x_irq, 0, DRIVER_NAME, pl08x);
> 
> and allocates the array eight lines later, at :2856:
> 
>   pl08x->phy_chans = kzalloc_objs(*pl08x->phy_chans, vd->channels);
> 
> pl08x comes from kzalloc_obj() (:2710), so phy_chans is NULL when
> request_irq() returns.  The controller is already enabled by
> pl08x_ensure_on() (:2837) and probe only clears the global status
> registers (:2842-2845); it does not stop the channels.  A channel still
> running at this point, for instance one left active by firmware, raises
> TC or ERR, and the handler runs with the array unset.
> 
> With a non-zero status pl08x_irq() does not return early (:2300-2301):
> it loops over the channels (:2303), forms &pl08x->phy_chans[i] (:2306)
> and reads phychan->serving (:2307) through the NULL pointer.  The fault
> happens in interrupt context, so the kernel panics with "Fatal exception
> in interrupt".  From a KASAN v7.3 kernel with an unmodified driver:
> 
>   BUG: KASAN: null-ptr-deref in pl08x_irq+0x2e2/0x4a0 [pl08x_mod]
>   Read of size 8 at addr 0000000000000080 by task insmod/78
>   Call Trace:
>     <IRQ>
>     pl08x_irq+0x2e2/0x4a0 [pl08x_mod]
>     __handle_irq_event_percpu+0x115/0x430
>     handle_irq_event+0x59/0xc0
>     handle_simple_irq+0xdf/0x100
>     irq_work_single+0x94/0x110
>     irq_work_run_list+0x46/0x60
>     irq_work_run+0x18/0x30
>     __sysvec_irq_work+0x51/0x210
>     </IRQ>
>   BUG: kernel NULL pointer dereference, address: 0000000000000080
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> 0x80 is the offset of serving in struct pl08x_phy_chan.
> 
> Allocate phy_chans and initialise the per-channel fields before
> request_irq(), so the handler always finds them.  Reorder the failure
> exits to match: a failed request_irq() now reaches out_no_irq, which
> frees phy_chans, and a failed phy_chans allocation reaches
> out_no_phychans, which no longer calls free_irq() for an IRQ that was
> never requested.
> 
> Fixes: e8689e63d4d2 ("dmaengine: driver for the ARM PL080/PL081 PrimeCells v5")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/amba-pl08x.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)
> 
> Tested in a QEMU guest on v7.3 (c03c1a14507d) with KASAN and lockdep.
> CONFIG_AMBA_PL08X is a bool and that kernel has no CONFIG_ARM_AMBA, so
> drivers/dma/amba-pl08x.c and drivers/amba/bus.c were built unchanged out
> of tree as modules (only module metadata and initcall wrappers were added
> around them), and a stub module registered an AMBA device with periphid
> 0x00041080 plus a synthetic IRQ.  A timer's irq_work raised TC status
> while a kretprobe held pl08x_probe() for 3 s after request_irq() had
> returned, as a channel still running from firmware would.  The report
> above appeared in 4/4 runs.  With this patch applied the same test ran
> 1/1 without a report: the probe completed and the handler logged
> "TC interrupt on unused channel" instead of dereferencing the array.
> checkpatch --strict is clean, and the patch applies to master
> b3b75d4f18c4, where the order is unchanged (request_irq() at :2848,
> phy_chans at :2856).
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




