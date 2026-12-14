Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=NNvplGZwI/Rc9bZpDml0bDylWI7Rjz5imI0hlJcuYEf5uVfc8CYlRTXcF9VK3xE/dHDT
	 F9Pqg0fnJUUJjSnVxMYl6o95Cs8Enm3//J30t1kXhV15V1o2wDkgPkDPP9UXxWn2UE4A/
	 LX33gqPTyAYCFPbfsXu/j2tpaBN5w2PInL7d6QJjyB0HaZJJdYEDZAu9/IWGLXD37SPEk
	 Tcvh155orgQD2fXc5qzaoNkwya/9HbI2bubk8R89TmNDkMoT4cGLcIa/AesXqrfDsztHP
	 5/lPLYA00qs7ItN68pU+rnGXcrQmMo0glbq3rjWK8GjCq/D6YvZoli1iW3XhRMX+k2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2zobsXFRpILVQUPLDSzqrUB+Q7bbf4NwZyWtSqj4dY=;
	b=xlq9e1sKr/zxyE6RFtkl2h8SfcGheFMggNwdoZ/axYklyPAYm8fug1qxqoPXFLpCnbgg
	 wNVL+fjUOfZq8FfachvoOxdZCcQy1QFf+up3eRzCmE64QwTg90z9wQlxooA7ynVChpzqY
	 UvzPQLzA77G/IfFfEzbzA1bAbYm0WW97XX9ZXngOz+1SUnPtp65WH+FVqUqcj/lIXgSN7
	 yOdx+xUwztPCJV/vz3pbVAr1iAzY+ajeOl0Ct0rlpRlLQHwsquoJToOUTQD5HoznP8wUz
	 RF8QVAoQYOf8gjvy/3H+D32KgcO/Lyf3b4ohS9xGjx/BpAqozSwvON0ssMktC9W+BbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZOeyViT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9396074041;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZOeyViT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58151F01D69;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=B2zobsXFRpILVQUPLDSzqrUB+Q7bbf4NwZyWtSqj4dY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QZOeyViTa4R5IwnZ0/vzC+ky7C9UGxE4BMtjd0A0sX60KUcYQxyDArWNmaN+XrJiJ
	 Mi5IPEYlk04Zl5CRisCKyUh78UDFwvRdTOsvvanK4Zu9VACciXB0xb6aBLerU89QgI
	 yKwFcElF2ypJjOW9xtZHMS2uXWiEn+Ly+Bx3aZ8oY2q/NkIlSvL/ZGKvurOAHWMxO5
	 P5HICH9flYghLToqsTYjxeEi6TRZ2ihZY/f5istP0ur5zkm3/w6AX03NAzdkopBAqw
	 gDx1Ke1+2DXmWHfqFjOF0k1cVFYSSYVvVDZpuXfJogZ7zstuLNOyfn9/t1eCXW6BPL
	 WzTDlXhMXfkFw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-wireless@vger.kernel.org, Jeff Johnson <jjohnson@kernel.org>, 
	ath12k@lists.infradead.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: init userpd completions before enabling
 IRQs
Message-ID: <20261214-subtle-thoughtful-chupacabra-7f2cbf@quoll>
References: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 03:20:14 +0800, Yuanfu Xie wrote:
> ath12k_ahb_config_rproc_irq() requests the three UserPD threaded
> interrupts in a loop and initializes ab_ahb->userpd_spawned,
> userpd_ready and userpd_stopped only after the loop. The interrupt is
> enabled from inside devm_request_threaded_irq(), before it returns, and
> ath12k_userpd_irq_handler() calls complete() on these completions. The
> ath12k_ahb object is zeroed by kzalloc(), so an interrupt that arrives in
> that window calls complete() on a completion whose wait.lock and
> task_list have not been initialized. That reports a non-static lockdep
> key and then dereferences an invalid list entry through
> swake_up_locked().
> 
> Move the three init_completion() calls ahead of the request loop so the
> completions are initialized before the handler can run.
> 
> A reproducer is available privately on request.
> 
> Fixes: f73e089745a000b6eb99457f71b47dc862ab221a ("wifi: ath12k: Register various userPD interrupts and save SMEM entries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 ath12k
> sources built out of tree. The window was widened with a kretprobe
> that holds each devm_request_threaded_irq() return for one second,
> and the interrupt was injected with generic_handle_irq(): the
> unmodified module then reports a non-static lockdep key and a KASAN
> out-of-bounds read in complete(); with this patch applied, the same
> run shows neither. The changed object builds with no new warnings
> (default and W=1) and checkpatch --strict is clean. On master the
> patch applies and passes checkpatch; it was not built there.
> 
>  drivers/net/wireless/ath/ath12k/ahb.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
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




