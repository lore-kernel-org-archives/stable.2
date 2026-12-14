Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=D5By3Yax8ANhs7UOXH/E+DY/zmydJkDCMadRbTTIc+bZAFQ18+St2Br/FYu6xS8u1y6k
	 d9JH9xEuPc/HtkUtS5rjK/pFj0tHa1BYLYvgUEEoGgA12AH2InFzmh0DT+o7Ae0b0IENj
	 O9Ov693RQbXyYfyxSvuqbLXoqbzVRCcGRHeE4F5/xe70/Vx/uj8e8RMag50KTzB4sCmcD
	 8RyQYGpo6LACFTAIIC+of7l6eBH+xvhtgMaN1iAix+2rsrDN4ZIqdOX0/tnKLtgQ0MUt5
	 iectWY0hBdeVpZIS/u7xKqM3fh4duZJQntcB66/IRiVlwFJhd/9+ZMvvnmT+GAsO/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZeQqajB8gRj6X+YV+AgfEpQTCyJNp9cO+aaDt+eegeU=;
	b=E16GgwneVZXEIWDZc0d/0+dhOqhx4lwAYSUIriZ8yVg4NMK0aiWYGr6xGPgTcgPG8Cae
	 q/Z8XbDUWZq2rCm/PMlNYYevpgss/2soAxhs+1/Hm2ixrHWpaPqDuAH8Azlgmtn8/VPGM
	 /0vyOkUzaU2CVwayGyHwB4JxsFABUBRq9C8JZKoVWch4vfAJpBmg9Gi6oK6sB5eyzecDj
	 aS187Twwa6Q1dE7Bvseqbw350DzCNDuJs2DfZvIwW9tQl6Wdigzum3WrKWepOOW5i2TXZ
	 +jMIyId8Nd2hTGbn6PSa01nACWW38DOER7J8m6faa7Q+r8Q8GCMDi1Yj8dZXxrnZUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=margVekt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A25A606DDB0;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=margVekt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49CF61F0156D;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=ZeQqajB8gRj6X+YV+AgfEpQTCyJNp9cO+aaDt+eegeU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=margVekt9hsSRwPqSEWI1TeHnaNYnwjjrtyb/1M/EHqNEVgqD99KZ+bdhFv7ghMul
	 vSPECvTSlxkIPwE40Ugm10pY9Et+F9SSAJKAnEkOQgrS4DjSP28aKMLWYSCK64ICeh
	 k8z9agbTYCiX9JbfV6RqCa3VdZXTrv0LKXaV0Zw+t+TorzIXYb2FGAKQlS7HfvsQUH
	 4LKG1A9z9hM07++MrdiUh+T3ycNtkOcFAQOYkFI/pvuBunYVOdl74M7192w/uomCln
	 kbZY3Vyg50BSYpHlJPdTk2xEt60jsWobDh6wc/B1riUcLznzXdiX47lq+xaXIWspyi
	 1CbrVk4SG8d5Q==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vinod Koul <vkoul@kernel.org>, stable@vger.kernel.org, 
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: mv_xor: initialize locks and lists before
 request_irq()
Message-ID: <20261214-loose-wisteria-boar-1baabb@quoll>
References: <20261212144555.3793122-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212144555.3793122-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:45:54 +0800, Yuanfu Xie wrote:
> mv_xor_channel_add() requests the channel IRQ and unmasks the XOR engine
> interrupt before it initializes the spinlock and the descriptor lists
> that the interrupt path uses.  mv_xor_interrupt_handler() schedules
> irq_tasklet unconditionally, and mv_xor_tasklet() takes chan->lock and
> walks completed_slots.  If an interrupt is delivered in that window,
> lockdep reports the zeroed spinlock and the list walk dereferences the
> zeroed completed_slots head:
> 
>  BUG: KASAN: null-ptr-deref in mv_chan_slot_cleanup+0xff
>  Read of size 8 at addr 0000000000000000 by task sh/81
>  Call Trace:
>   <IRQ>
>   mv_chan_slot_cleanup
>   mv_xor_tasklet
>   tasklet_action_common
>   handle_softirqs
>   </IRQ>
> 
> Initialize the lock, the list heads, the channel device pointer and the
> dma cookie before the IRQ is requested and the hardware interrupt is
> unmasked.
> 
> Fixes: ff7b04796d98 ("dmaengine: DMA engine driver for Marvell XOR engine")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/mv_xor.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> Tested on a v7.3 KASAN+LOCKDEP x86_64 kernel with the driver built as a
> module.  A virtual platform device and an IRQ injected right after
> request_irq() returns reproduce the window: the unpatched driver reports
> "INFO: trying to register non-static key." and a KASAN null-ptr-deref in
> mv_chan_slot_cleanup() from mv_xor_tasklet() 3/3 times; with this patch
> applied the same injection produces no warning and probe completes 1/1.
> drivers/dma/mv_xor.o builds with W=1 without new warnings and
> checkpatch --strict is clean.  Applies to b3b75d4f18c4; not tested on
> hardware, where the interrupt must come from the XOR engine.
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




