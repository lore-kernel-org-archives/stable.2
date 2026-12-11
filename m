Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028812;
	b=bfTvlVbvDW7v/GkpppsJOMAY40guWskBhbotN5gMVC57BOXYWmf3rHTA6HqdBH/tVODS
	 7f2YCnUOTj+EsX2pUE0ES4+SwPbSMbE7spnXIDB3Vq4T+k2S3kGjWYGi/UFKQuK3qqJCm
	 39kYu/C+Bf+VrDvf2KA4Jn/LdZm0xSzdXrr73QhopOxVYt9i7N0R8Ji+PG6qtuMeqsIU2
	 U0gNdyFpWD35STtZhYQdTQkcLTwkJi2nT708X+ctLjs3lI8gIZa6IIxMxFGF+MmZxFlYr
	 TVo8ziwetDn2q2x6jsrdkWp+rC7c7blwNVWMB/J8urHpmwJGU+5B0fQsPuustye6voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xOf+lyNjJnlKUd6bxenKIjhkJk/qiOC1vHKCeKu5sdQ=;
	b=YQszdSnilM0VVZJI6gpMxxYdG2wz36Nc0MFfOHdhCQutyDqRPqoJobDaCVf6CMCyn6Wo
	 JsAZBQ19F6xIDEHQ+/Y+T6MRQxsI6+t55rZyLWF+LoSy6RlWdOGDAFNKAOYq3d1sOLncv
	 0RhLSiBhgRGA0T/cLAXlHXvHquV7nQbjITTyf1Jajif91ThxoCrE2qw4uTIOT7GAskxgT
	 s8/aW0yGsaCILzd+lT71sOcVbxGWx6vJ66fzPPrX3dtR2PZ4r4fBXXS7tCvVDlMLhXJ1Z
	 L6iHa9BrCkGOzSOhFHEohXo4aPrg1hUsxuSFqu7WFxHJGbqHyzeb6Y+u6PABYVoxcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvVwU8n6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08344606A684;
	Fri, 11 Dec 2026 22:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvVwU8n6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEFC1F01562;
	Fri, 11 Dec 2026 22:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028811;
	bh=xOf+lyNjJnlKUd6bxenKIjhkJk/qiOC1vHKCeKu5sdQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YvVwU8n6OscFO4dd/klqblZOWnf1nKBZo0hmyowofIOlh4qoYFRP13M6YGpGYQKzc
	 DYeYKih8QYEipr1gWxoIn5lacP2xaoWyDuUxxAxDc0pTDetOHa+dAU6qpP4015ngIT
	 pGme6oqdLAa46dueGOJDcHPFsLMBh9ixwpQOqJAhLdMHMjqtunTLpSzeGTR348s9Nk
	 Blce9K4KxNl+vYZFKSEj6Mc6EIIZ6NgMLaZ4T8apddnLRFizhwkcap/8cbMvW8iscW
	 eBjRsKKvB6cyjFZxCLMFIXQVHGYYhHRASEDF2Fc+JiW9UDvmRxq7UEcx5Tt1lEnmS2
	 tU4Q3fSPmJ3PQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B073808236;
	Fri, 11 Dec 2026 22:40:11 +0000 (UTC)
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
Subject: Re: [PATCH net] sfc: clear efx->xdp_tx_queues after freeing in
 efx_remove_channels()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702881014.989612.5748131969930700175.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:10 +0000
References: <20261208095227.288494-1-0xbeac@gmail.com>
In-Reply-To: <20261208095227.288494-1-0xbeac@gmail.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: alex.austin@amd.com, andy.moreton@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ecree.xilinx@gmail.com, netdev@vger.kernel.org, linux-net-drivers@amd.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 17:52:27 +0800 you wrote:
> efx_remove_channels() frees efx->xdp_tx_queues without clearing it to
> NULL, while efx->xdp_tx_queue_count remains num_possible_cpus() and is
> never cleared.
> 
> On EF100, ef100_net_stop() calls efx_remove_channels() on every
> interface down. After a single up/down cycle, any subsequent
> ETHTOOL_GSTATS query (ethtool -S, which does not require CAP_NET_ADMIN)
> enters efx_ethtool_get_stats(), observes efx->xdp_tx_queue_count as
> non-zero and efx->xdp_tx_queues as non-NULL, and dereferences the freed
> efx->xdp_tx_queues[xdp]->tx_packets pointers, causing a slab
> use-after-free.
> 
> [...]

Here is the summary with links:
  - [net] sfc: clear efx->xdp_tx_queues after freeing in efx_remove_channels()
    https://git.kernel.org/netdev/net-next/c/869f6ef3deff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


