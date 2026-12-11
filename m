Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027021;
	b=sodts21KKxK2R5vQ/0JveynW/HSnYFn96D1dqDCx8VK/2x1ss4kw+41d7x4ChZOhbhlz
	 3iHrCTCK63L+fZ3XTnUyEBW9m71cEVWxXw5BjPeP1RZZ0tPGUmfPG1DQiSBS5p/II7sKj
	 7NLPSmPoae69iX1VorNv8B+29CuyeWNhLAb69Z64yVpJWFJJRpQ2kQvM1gjsrXFJdbSOd
	 WWZEXth6mqkACSOi+UeCNXjWwbiAKEftTHySVJd0SYt+ar4rxx6HU47+7qwDyBtSZda9A
	 YBfYiKoIvkF4iO+LQa437g1R6E5Ru3xCtttmNyXyjXSdzQikmknlMG26+VksdUxdfJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027021;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jx5MveBDa/iyGrj7wZOl1XE+bIDPQmWZeZCOu/MnDMs=;
	b=yZwtIl7KrWaSS9QB+ZiNs//JrtdMgv0+DZlZyo0APey8Q1ev6m8uJe3ES2GY0djgJbGZ
	 wd/gMFJdonG6+r+GAR88dVuymx+BVF5bD7sj/MyVzpdfVBGYYk3gd7wFqgGbFZdxydSYX
	 aweJvmwiiU0sLdJo7nw2pVhgDqA+ofrbw2HZvUGW5PfmpP8QsYBRd14qJyjnq4KrX8EyX
	 /8FtqFfBNVtuOUg3Zab6sVHd53GsWOoIlkBC4QRzDNZ8Ab3plW1S6fg/Vz638mIgFIpTj
	 J7kX2hxjZBFWUmPixN4pPmyIc7qHqRJQwD57iBt5uIr/QPr8/z0dpXRFrtGOKXbzLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9oGRWCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE16606A331;
	Fri, 11 Dec 2026 22:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9oGRWCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5C11F01568;
	Fri, 11 Dec 2026 22:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027020;
	bh=jx5MveBDa/iyGrj7wZOl1XE+bIDPQmWZeZCOu/MnDMs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=J9oGRWCGGHnXvqHnxh8N79B32qJ+QI3MON9QUth9nNMoeSTpymeXDaWYEC9zxoljU
	 HCk/ieLcqJX643Ap7G95ENQNTaxEDoyhmlg3sypq3UBmgKPqzkuyXv6hP+vlpaZT35
	 p838nnT/4RSRa5RKgXQo6JZcFgrPJmQQ0ylV5ikumVhNQqbzwENn1BYzMRaydmErhK
	 ETuwl3iPOq9Mp16guGNHISOXPtW9FLMEIeRSjfyuGDwtV/avFiGg4mgpiPJoWMdPJ8
	 6O3xUdvxsm7RYu8hcbbtabVgubrEnxe2UCmfyVWBPyZVa47yPQXH9J3A/0g5cWHX2b
	 wcm2Rep6jSjlQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CB53808236;
	Fri, 11 Dec 2026 22:10:20 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mvpp2: clear rxq->descs after
 dma_free_coherent() on
 init failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702701939.976783.10036615869282074891.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:19 +0000
References: <20261206030518.2273300-1-0xbeac@gmail.com>
In-Reply-To: <20261206030518.2273300-1-0xbeac@gmail.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: marcin.s.wojtas@gmail.com, linux@armlinux.org.uk, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 11:05:18 +0800 you wrote:
> In mvpp2_rxq_init(), if xdp_rxq_info_reg() or
> xdp_rxq_info_reg_mem_model() fails after dma_alloc_coherent() has
> succeeded, the err_free_dma unwind path calls dma_free_coherent() for
> rxq->descs without resetting rxq->descs to NULL or rxq->descs_dma to 0.
> 
> On error return from mvpp2_rxq_init(), mvpp2_setup_rxqs() jumps to
> err_cleanup and calls mvpp2_cleanup_rxqs() -> mvpp2_rxq_deinit(). Because
> rxq->descs is still non-NULL on the failing queue, mvpp2_rxq_deinit()
> invokes dma_free_coherent() a second time on the already-freed DMA
> allocation:
> 
> [...]

Here is the summary with links:
  - [net] net: mvpp2: clear rxq->descs after dma_free_coherent() on init failure
    https://git.kernel.org/netdev/net-next/c/a7aa07f13fea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


