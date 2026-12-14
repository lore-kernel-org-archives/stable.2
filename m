Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=R+KERIYVR0tZJTiAs8mFkjDkvEfL5LZNtAqcIELlxxYXfOazvxcRtDIa9+wI6gRkuaRm
	 7P/k1vDH1mPnw1VPcpEPjdlShXpzcnnuFSGhLvX5VgKpL32yNQ7Zz3YRS5U8BpwPQxnxJ
	 kaML7fGXXgfAM4wqhwnU2s5mF4Eg8kuE3CsOM1KA3pNGtvc7slZwXkKOJvk6cx2Sv/y3o
	 2nbtwJarzITcNGxrbIVUk9kdoy9qHkfuFD6uaQ0Iep6Z0x1nKlIXuYKHEA06i+hYs2/OB
	 OlvqrnFTO2MY+ZPQVJho6U5BjdrO4g+3YMioT3PAkq5PCts9y3BkBR0+ICuGhyOn/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KRK4sDOIbH+vCNYk1840lUK/SIkQk6GpKIH+9y4q5hY=;
	b=rNcDV1DAF5Il/CEVF6RQDvqLrdfqQI1Sdws6PO4DFK8FE0lm0bV2Kbe07khGBfFl24JC
	 GqYUFpY4XOofUqnxZ0OtPqQCStJxbPBp+r0Xj1DulIbPSPmBK1kO1qhu+PGd6zHIdqWK3
	 cP52wF+1AkQoKWh6xmC//NpHFLbvjK8TW9w59MubB2oqPhn5EAIBOk7yorDXsJo2ew3+o
	 BNlQiz7gBIqRkzGd036YALFsysS58xFTc+MBXV6hYkD/cL4adsE6nEes2M8BrhCF6083f
	 iaZEenMnxeYw2bNXXtmjrlxwpvQ2M9UIDNzcfuJu82stxGAjK+xm/JohoRvxsNItQ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OF4SX0bf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE84C606F0E8;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OF4SX0bf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15261F01D64;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=KRK4sDOIbH+vCNYk1840lUK/SIkQk6GpKIH+9y4q5hY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OF4SX0bf6UetS4dzFYgcvONYa+9l1qBadesjvw8m+vJIhjbS7umCIHf/O73OnBmc6
	 rrcUI42xKd6lscbWcQTBjVTJz8+gAQ4hnbf/o2/8sBfMXyp2W2p/pTTGyvd9acDa8v
	 N+YDiPB23vcnpw1Zr13qdfJWAcgsj4WzfyecFv22DQt+w7qkaX8ggMIx2jBR2qVeUZ
	 mjrGLKeth0UGWqB0oZlatdWvWGyS1xExv9rXE+VDi4EfTzeb7S3sUXK25ktbLcJK91
	 q720c2aLB+GlhTgGOgN1/U+Q0uwVECmgnzGZxW0gLW5d36ZNMnnT9SC9SIjgdSV4qm
	 UQ/niotDMbN/A==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Sangyun Kim <sangyun.kim@snu.ac.kr>, 
	Kyungwook Boo <bookyungwook@gmail.com>, Frank Li <Frank.Li@kernel.org>, stable@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH] dmaengine: k3dma: set up the tasklet before requesting
 the IRQ
Message-ID: <20261214-hysterical-zebu-of-support-4ac97f@quoll>
References: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:16:20 +0800, Yuanfu Xie wrote:
> k3_dma_probe() requests the interrupt with devm_request_irq() at
> drivers/dma/k3dma.c:871, before it initializes what k3_dma_int_handler()
> and the tasklet it schedules use: d->phy (:885), d->chans (:919), and the
> tasklet, which is set up by tasklet_setup(&d->task, k3_dma_tasklet)
> (:953).  d comes from devm_kzalloc_obj() (:838), so d->task.func is still
> NULL at that point.
> 
> request_irq() unmasks the line before it returns, and the handler has no
> check for a half-initialized device.  If INT_STAT carries a completion
> bit when an interrupt arrives in the window, k3_dma_int_handler() sets
> irq_chan and calls tasklet_schedule(&d->task) (:254-255).  Scheduling
> succeeds on the zeroed tasklet, and the next softirq runs
> tasklet_action_common(), which loads t->func and calls it
> (kernel/softirq.c:999): a call through NULL.  The same window also
> reaches the handler with d->phy still NULL; the dereference is
> c = p->vchan at :227.
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   tasklet_action_common+0x187/0x200
>   handle_softirqs+0xf8/0x570
>   __irq_exit_rcu+0xf3/0x150
>   irq_exit_rcu+0xe/0x20
>   sysvec_irq_work+0x70/0x80
>   </IRQ>
> 
> +0x187 is the return address of the indirect call at +0x182, which
> dispatches t->func loaded from the zeroed tasklet.
> 
> Move the spinlock, the pending list and tasklet_setup() above
> devm_request_irq(), and move the request, d->irq and the LLI pool below
> the channel initialization, so that every field the handler and the
> tasklet touch is ready before the line is unmasked.  The failure paths
> are unchanged: a failed request still returns before the clock is
> enabled, and a failure after it releases the IRQ through devres as
> before.  The same window also covers the d->phy access at :226-227,
> which alone would still leave d->task.func NULL.
> 
> Fixes: 8e6152bc660e69f526c6bf163ff0ebfdab90f6cf ("dmaengine: Add hisilicon k3 DMA engine driver")
> Reported-by: Sangyun Kim <sangyun.kim@snu.ac.kr>
> Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
> Reported-by: Kyungwook Boo <bookyungwook@gmail.com>
> Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.kr/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/k3dma.c | 35 ++++++++++++++++++-----------------
>  1 file changed, 18 insertions(+), 17 deletions(-)
> 
> Tested on v7.3 with KASAN and lockdep: the module under test was built
> from the unmodified source, and a test module created the platform
> device and the interrupt controller and injected one completion
> interrupt while the probe was held after dma_async_device_register().
> Without this change the guest died in tasklet_action_common() calling
> through NULL in 4/4 runs; with this change the same injection produced
> no report and the probe completed, in 1/1 run.  checkpatch --strict
> reports no errors or warnings; the two alignment checks are on the moved
> statements, whose indentation was left as it was.  This patch is the same
> change as the version tested, applied to master b3b75d4f18c4; on master
> only git am and checkpatch were run.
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




