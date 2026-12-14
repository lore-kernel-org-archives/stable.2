Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239287;
	b=qFLVxzpi9Q7gSG0ylhJZLyvemroPxZDQsL2ProUbrpXd+81E9yjHQronlhIY4gLtlEEZ
	 yzay9WEgeNkVT1VqKZ059BRtjWP3XhEOny+nO1rWqrnw90INCfqO+kfYbzK5/UTwBeOMC
	 dJ8CZ19D1JQKZQrVo6r346e4IoXzsN2oCNbVImdGyM8zQfEOvclzeD94HqqHOmhkGsrom
	 CbuN8WQzKEJV2R1md/BcRb0GxQSnMJ3jMFqK3nBnWXqpmuYka26cA9P14JHpF2T8lIiA3
	 fqkXaqfDO8YZqEmwxuGgbNEdTQo5V1NPhKhIO9MS89reMaasI5DA2dXoSIGqzNW/zCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xSZ4jzS1av0AmjVswYtAJsR0RndB2oMDV12aqydsOOQ=;
	b=y0jw6PrkuXKGjYathpTgVkafX+u5F8/yAWrPyzMlswDc0RLcRYVh30e2zLAoTlvX1TPk
	 twSNEMNSB4qK5e+ZlGPSbO3CdiL8ELqAR6bPoQ2iGo5AO9aEzCYJZ65D33vuh3GI+lUjM
	 JusBdB/RxFOsmpcxs6CUhTNmOYXmQ3E0P6rSaOa6tpb6NFYQEwkdoc3DgjZsTg263kKRV
	 14qXuSUzJl8CDJHvMqfpj1rwN+UTh+BUqtKo5NEYSnPfmIWtI2lwEUyLP3rquyPyE9uoO
	 n3D9TCWiwseBY4KQjlCpaGJmJjFse+GweoLF1B4sJRX/pOqlRUTIor2PQxNrQL/baVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSFf1052;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2959060753E2;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSFf1052
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FBCA1F01D7A;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=xSZ4jzS1av0AmjVswYtAJsR0RndB2oMDV12aqydsOOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KSFf1052WCHI4N2ma9EONeFYRaJnGArGlmdo+ecbl5TFoO5/R8vU6g6DBm0j0h60S
	 /zEWVCftnof3y8EP1MkihCYOTWOAPB5aVa2mALZf1kK900bddbphmSbDmM/pGb8t9z
	 DCYvKv4AzkZp2hRwqdCEBXmacJYWToYwRonLR3z679giOqSGZh9FzZtfeH+u6uNOVn
	 N1xryluR/Ysm2LpWUvMFALYpEMuiuK/znWEUAmDfvsbbHTs0el3KBgvKs3KmtYODIu
	 8rxTzscHHK1hvN+DJeBwcU78oRPVJC7IPnMHBpehW2+UX/2m+9tmkxkcDDAHiRRtpl
	 RV1sbKMkCLoQw==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-mediatek@lists.infradead.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Vinod Koul <vkoul@kernel.org>, stable@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: mtk-cqdma: initialize channels before
 enabling interrupts
Message-ID: <20261214-whimsical-super-chimera-cfdfde@quoll>
References: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 21:26:07 +0800, Yuanfu Xie wrote:
> mtk_cqdma_probe() requests the IRQ of each PC inside the channel
> allocation loop. When the first devm_request_irq() returns, the
> remaining PCs have not been allocated yet and the tasklets are only
> set up at the end of the probe. If the interrupt fires in that
> window, mtk_cqdma_irq() dereferences a NULL cqdma->pc[i], or
> schedules a tasklet whose function pointer is still NULL.
> 
> Allocate all the PCs and initialize their tasklets first, then request
> the interrupts in a second loop.
> 
> The crash seen when the interrupt arrives during the window:
> 
>  BUG: KASAN: null-ptr-deref in range [0x60-0x67]
>  Call Trace:
>   <IRQ>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock+0x31/0x40
>   mtk_cqdma_irq+0xb0/0x1d0 [mtk_cqdma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
> 
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a stub platform device (hand-built OF node, virtual
> IRQs, memmap register page). Injecting the interrupt right after the
> first devm_request_irq() dereferences a NULL cqdma->pc[i] in
> mtk_cqdma_irq() (3/3 runs); with this change applied the same
> injection produces no warning and the driver registers. Both the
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




