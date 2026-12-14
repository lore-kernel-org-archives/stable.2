Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=gg32IgXLEn4QoS3Jx4Z8Eaj4x73zpt9ql+fcx9iGGbgVWT0aCoRY9+IjNB4o8Xz+hZr8
	 64M18VG7MwqVyGBxiSjTHab8D3l6/nrirZojXxx/6AwQ2/jjQTR5K4yyjxU3uWtS7IARe
	 H0TVjuNi/IZzjM8kVzdLNbgoZysAO3Ap34P4JZp8fQskGSIiVodOyA4QxgxJUHf3mTiDa
	 U1FTtg9aogatRTPyltw5YcVRNCrdHiCYJnnjtR8+BTDjzKpxxNmxgqWfQWbA8DZRvisJt
	 WLQcm3YfqV3fMcEL2qBEwAFTzMeGCCJYXPvuvKMGtqYfMHccVzNmP8Lzo2Hv1+IOUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1SCrYoSif9bcAdQt2mv+uYALAj7KsVa0ZAKOVNP2pgY=;
	b=IvHHjSMVXtgkJxFmDsKCuSr3ZWYD/ojX9o9odDOgRWx+0VoQ1j4S2tdAwoARFiIIkTg0
	 iFIfZbdTIr6FR5Ilm1q2yGWUKcnsXC46g8ri8J2ZxJ117kRLZmrasUOcfubjtFqKjLSg9
	 EcsU6Tfc+m77eidf8t6+sQqGPbd3fqhLSJJQGVFbimW8AsnSmJtqCl22XA0S5tcXaYMs6
	 ShOUc/nvFUvJVsSDLYfcgTLUmd1C5FijWQLeB169p88cPLkt2pUsM3Z7AvyZmmByoWuwe
	 zGxbWOrHDiFAGt5vfykAMvM+cHp3ZBNfYAMCRW08sRRziNH9x2oo0TOQoAUtG58Lb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5smvQ7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A4D606A68D;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5smvQ7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6771F01568;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=1SCrYoSif9bcAdQt2mv+uYALAj7KsVa0ZAKOVNP2pgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M5smvQ7pTgAxFMGm5Q7kI6xhuBMp69Im3/ipb8qd1+sNpZbyRuSuz16U14kByaQBe
	 Bzf2sj0RNgBRCjeCFK/fNQhYpKO0kwIvFY2MlHbGmczi6ojUdci1luPq9ZbKu0uRds
	 EgT4SOGrUaCV9DeLGMv+xXSECuYjV75Iqfo3tESvxS8RM+qaWyDjfv9xy3jh/2YahH
	 06d42EcvjsZNAtcDDjVEoPia7dCQsLs9lenS16f5YFiy+47qPuq11T7zj8ZRxADmTw
	 1ngcbU6P6NpzPn0g3PrBYRCrJUk/2bO8y3hn+pxXcrSmuoxvObbDu9Hyw3QuRSlGeu
	 OYfoYThnzinbQ==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	stable@vger.kernel.org, netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Lorenzo Bianconi <lorenzo@kernel.org>
Subject: Re: [PATCH net] net: ethernet: mtk_wed: init queues before
 requesting IRQ
Message-ID: <20261214-unbiased-majestic-puma-58d8c5@quoll>
References: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:42 +0800, Yuanfu Xie wrote:
> mtk_wed_wo_hardware_init() requests the level-triggered CCIF interrupt
> before mtk_wed_wo_queue_alloc() fills in wo->q_rx.n_desc and the queue
> buffers.  If an RX-channel interrupt is already pending when
> devm_request_irq() returns, the tasklet runs mtk_wed_wo_dequeue(), which
> computes (q->tail + 1) % q->n_desc with n_desc == 0 and dies with a
> divide error.  Allocate the TX/RX queues before requesting the
> interrupt.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 799684448e3e ("net: ethernet: mtk_wed: introduce wed wo support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
> configurations: no new warnings.  The patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the driver needs an
> MT7988 device tree and the WED/WLAN attach path, which this test
> environment cannot provide.
> 
>  drivers/net/ethernet/mediatek/mtk_wed_wo.c | 18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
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




