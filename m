Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295207;
	b=IWX4Dz+88FKOp/KXZ9ROJJsNKDAzY9x1wSjw2c6JIzl7fXkm5D1vdC+tWfu9yGo/mhXa
	 GD23/5MvN3MbF5jj+Na4SCdLkYTk7TgcJPEZKzUSvNRhpQCQJsFVVIBxFdNlzgAJPshVI
	 ZqnSUUn+eP8SjRNX80+SrAq7FiOfcFX7KsNpDRxKbJESBmYQZ3UHiVhrC4R6lGBJS2C/K
	 icWMSvF8WmxW+ItdfzIqepb7JH0DTRlISm62lt//OQWkgQS76Le1dVLIhpumBsnWzx8ZI
	 MApXPZ71MVJemWUfxnETmfXbhVWpBmrPjHQ244vUnX2UzlIJn6Csaa8q/e/c/vVkZbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iSV3tc8lWQzh+rPEG2tL+torv2+Iqe9oeLrPl6ZBshs=;
	b=JqJ4jt6aWoXHeEnVIcIoSc2zTan3B5r9g+1l9W/ZxuoHqG+OfsiXMuz5Tp87rwAZWlqA
	 8F/VnnhkLxlrk44p6j3J3yAk+6z3HC/QldZROi8ejNQ6MkGg5uO29/DvwowDuejUy1iZL
	 rN3rA4Lk8TBmrAsqWVoHNhnSG7xm6v+RDblSghUGFO4c2CB+qeejUvGV7U0sQXYku7DAx
	 wdpmaHMpnAHTSr26PNvHlwdeNYTIuiVdhDvfjxUss3sMYSzERNyvInvRWKJaKkAQqqwJQ
	 r9cdlxtdlEXpTmpIVJjIc5QAQpxLGcqMth127SZR3ohKcXwWoHP08UoKdaom2dHbptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuoTbLf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC971606A337;
	Tue, 15 Dec 2026 00:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuoTbLf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E951F01564;
	Tue, 15 Dec 2026 00:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295207;
	bh=iSV3tc8lWQzh+rPEG2tL+torv2+Iqe9oeLrPl6ZBshs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HuoTbLf8v5HFstmKUSNRVYmfpfOBv5fOh0GZrtwsh40PSlQ1F10n9iXOi7y4N0rVL
	 XSvw9c4VsmDmh1LHgHIq/zMxniB15KfM4Ov3FUra8ZOHRRK/JtLAy+N+ie/GsLqHYm
	 8qMNAFbJG+BuFgHWcXyM0B+AQCcz4zGg0IqO2wJ1WpRuuV4dffR/5e6nmVBn4f7oYQ
	 eqhTfiuNK8eXgSk4Fg2mcAVdEsfm0K5aRka3Ma9CfaPl8EtKj8MGpUfTyo/PSJO6pL
	 ifGVhRndqZwbD+YvVFdnmxLyZ9eXzwwx/ktHGG1g40XvJheelvvz+rvpIk5lyKOKxs
	 LniByBR6zC98A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599FB3805DAD;
	Tue, 15 Dec 2026 00:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: fix rate estimator use-after-free when
 clearing NOLOCK
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729520590.3760603.12359613187910213571.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:05 +0000
References: <20261208171230.2285426-2-bestswngs@gmail.com>
In-Reply-To: <20261208171230.2285426-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 cenzhang@linux.microsoft.com, xmei5@asu.edu, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 09:12:31 -0800 you wrote:
> qdisc_create() sets up the TCA_RATE estimator before qdisc_graft() runs.
> When a lockless qdisc with per-CPU stats (such as pfifo_fast) is
> attached under a locked classful parent, gen_new_estimator() saves
> sch->cpu_bstats in est->cpu_bstats and arms est->timer, after which
> qdisc_graft() calls qdisc_clear_nolock() and frees sch->cpu_bstats.
> 
> Creating the dangling estimator needs CAP_NET_ADMIN in a user/network
> namespace:
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: fix rate estimator use-after-free when clearing NOLOCK
    https://git.kernel.org/netdev/net/c/870e839194ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


