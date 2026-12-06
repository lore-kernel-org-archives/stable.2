Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527206;
	b=3wSD6eTxZj3F3H9p/72F3JAxNQDaFFT9UyDXo9m063l2Dhj8RoaYnX03YZe9EBPho92v
	 4VzroWb+j8iBhX18J3TwxoW4aDLFA5PcCmyXgLSGCgJV2uyZW1EtfuggPv9NI+yBT1KR+
	 noN253tthKHSke4p7maS30rOyrvPp6ccKFnsLW+/bG1xeoymKBuvpZT18nIKpic+a8rBe
	 L1fpX0e27VCkpFYsm7ENvuhlsdeGQkYUBowj3Cy5ApLYTRWwBFDqKJqvp8H5CNKmCNMfs
	 +sHqQTVwJZlREqzFqSuNOIsMlf7VR7y92VCt2OKQo3SysfGP0VDa7SoZKUOP8XEHCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EFx1gpiokRRHkpkyBpXtJiUrP27AhMuyLIv1hGEr+hU=;
	b=GMIuRRSrqZF65r5hDEDynFKP5gNPX9ZfjBg55c0PeUexBvJhEOl0F5yKrH8MkmhouKTl
	 NEhFn5N9RGl3wHWxLO7py5zqjkjSiXM6z5onFQbhiF317P6BGAPgcKwNXO9/iHHfjJja/
	 yGLpyaeDPggfqg9GPZvJHVrxKMsCiyP6IySLJS4tvxTv1LMT8oaj6Hp4eqrr51PXQORcG
	 XmAWCqdWiYENWENnafoRVlNcd+WrSaTTODT08lcWKr/NSGlKy4YLwKh2IlljHT2KUwwZB
	 4flSy/YDtquBTZIRatOp13fjT1jjMQFK+DIug85zbX0T5Y/sPJB1aCiGk7knq/f31lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2gjMlqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFFE606A31F;
	Sun,  6 Dec 2026 03:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2gjMlqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280AA1F0092B;
	Sun,  6 Dec 2026 03:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796527206;
	bh=EFx1gpiokRRHkpkyBpXtJiUrP27AhMuyLIv1hGEr+hU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P2gjMlqTG+kNyaZ8WAqc/XCs3YMQ3Yxm31tYNO96N7PCdxTRsx/xqFCGyKHpxmjBJ
	 JpQtjJc0wRxVuO9UedIY2Ys7TTjmlEP9Q5YbpuCkTJPe1/Rw7/g3vSZgCPV7rl94pp
	 GjTd0twAu8Z690fyUM7IRGKuL0nSCHamu2o+hySaGVkxHhpqAewkOSeZVT1Ghj4WZE
	 fL/6MkDXWCXwWHzow45J5DHKH4fziB8Qy4RENXkRcQTxhwyF2Z3FJcCp8V8FNuq+vS
	 TTE0piAaDb8kXtEcoV/2QckG0M8zQezWqUmcGcr0fnVPIE7rqYlko6/ZZp4l7xt8Ru
	 TwdNkaM5P/uNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB733808236;
	Sun,  6 Dec 2026 03:20:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v5 0/2] net/sched: act_gate: bound the cycle time and
 start time arithmetic
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652720490.2462900.1017851875402459625.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 03:20:04 +0000
References: <ACT-WEXM.v5.r0.20261127063407@mojatatu.com>
In-Reply-To: <ACT-WEXM.v5.r0.20261127063407@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 ast@kernel.org, victor@mojatatu.com, stable@vger.kernel.org,
 syzbot+0054fed3dc9085390f51@syzkaller.appspotmail.com, shawnq1@163.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 06:43:33 -0500 you wrote:
> The cycle time and the base time are read from u64 attributes into a
> signed ktime_t, and the cycle arithmetic built on them wraps when either
> value is above S64_MAX.  With base_time = 1 and cycle_time = all ones the
> timer is armed in the past on every expiry, so the softirq never finishes
> and the installing task soft-locks the CPU.
> 
> Neither attribute has been bounded since the action was introduced, so one
> request is enough to stall a CPU on any kernel that has it.
> 
> [...]

Here is the summary with links:
  - [net,v5,1/2] net/sched: act_gate: bound the cycle time and start time arithmetic
    https://git.kernel.org/netdev/net/c/836cbd7b947f
  - [net,v5,2/2] selftests: tc-testing: act_gate: cover the cycle time and base time bounds
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


