Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185213;
	b=LQxUKHs+W0BnrhkDcHayBtaWVTI1M/pMInp9y+I592mpvssDjIaae1uLK8p+bKMcKDPJ
	 w63MxWKfXD0QmQdW7LmeIa9RUZrlyAUQf8tGAz9Xdgant9t1W9X+3+zMOIUII1znjVHOn
	 sCcSxvoOEArbKS5FdPYSsrC4kdyzPvYWJdA/DyUGG+Adv13gag0zBn/teC1OUxNACvHYc
	 hhmX18qoXnHqs6AsVGkg4UJT4xGaxzp+qq6udQqe1Az2EZBVB+3NKFEH327CqumaVazvr
	 vIrzBXdLSELwxe3iFL4IIFDBAxJ9LMFXHNKTm7D0oYsmFy2Gu/k1IQV3UqwJoDRHObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8EzHpbUa6z4TjCc5i6lQ3A7xSOK9QEydSc8CTgn6WaQ=;
	b=EyLDes41BDEDJWZhKq6Lju3TdoSwZd0oK1UtmBza7TyDILQx97e1gVDtueT1m1GLZlyc
	 nHIoCBXXK1BauLxMMbeOAPFHeDdartTvoH6AFIDQ+N2iGg/KRRQs3099R0pId/qFrUmon
	 yniP+GgFmmpLEjqOKZLidfHYCvXEZSmMWDq+fyhno64Zk41O0cm/c/zc0RoDP+pJYl1qz
	 tPMcoLCWqv4FYUVBFXeArI2PMkE7BPdyNYJre3pVsrIkO5JwdQme7lZMql0q8kuzfN7xa
	 ALvcsIa3apINUkIQkb6uBofFtk+gn9rdsGs/WVjDLcL0Q9ysdGy3vZt4eSFKaanItyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXyKchA+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29000606A335;
	Wed,  2 Dec 2026 04:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXyKchA+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0841F0089C;
	Wed,  2 Dec 2026 04:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185212;
	bh=8EzHpbUa6z4TjCc5i6lQ3A7xSOK9QEydSc8CTgn6WaQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JXyKchA+3hpZujV01SX+GcZnS9kF8a7ZtzQwJ66EKBbdJEp7pDMx7Jg5EC7sU33zN
	 yNGFQO8eTBZaOuP74OXSb0ehSc+CjLBPxVaOl/GW38qLm0XlqTS3jGLnsd9T0SireB
	 OMA2AZAU0du17HtU3piMlFsh4+cz+HHC/STkqgKHayXXq3rgtKuKtkr0hoeYNakODC
	 EpCLXRyZdgifoifGHIrr6+BKr7Umr2DjgGsZ22V2qLzMro9YyQV2BIX8frHBSPEPbi
	 zCJePHgydIdUIfZuXGllkQ1EtoMr7tyAZ/t3IycGhJxusbOp70oMUeIn6hDnxvRDuo
	 Cg+iFDCPQHVTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE769380821E;
	Wed,  2 Dec 2026 04:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: dualpi2: refresh head timestamps after
 trimming
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618521124.1177297.5839472737520817866.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:11 +0000
References: 
 <d6273ba14831fb2e63413a0c532ccc716512de78.1795573222.git.zhiqizhangg@gmail.com>
In-Reply-To: 
 <d6273ba14831fb2e63413a0c532ccc716512de78.1795573222.git.zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: netdev@vger.kernel.org, willemb@google.com, jhs@mojatatu.com,
 jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, koen0607@gmail.com,
 chia-yu.chang@nokia-bell-labs.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 10:27:55 +0800 you wrote:
> Reducing limit or memory_limit in dualpi2_change() removes packets with
> qdisc_dequeue_internal(), bypassing the timestamp refresh performed by
> dequeue_packet(). The cached c_head_ts and l_head_ts can therefore refer
> to a packet that has already been removed. A drained queue keeps a
> nonzero timestamp and reports an increasing delay; a partially trimmed
> queue reports the delay of its old head. These stale delays are also
> used by the PI2 controller.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: dualpi2: refresh head timestamps after trimming
    https://git.kernel.org/netdev/net/c/ba7511b9196f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


