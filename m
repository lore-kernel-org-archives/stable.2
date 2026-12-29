Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505411;
	b=avE7DKgJgRRrA6JZaXpX2mXdKddEVF//OpYWm3PocwcOnTwfST/r3MMq2s+lpusHPh74
	 Fsr2jNsSAC6F7ZPdT1BIh91SQUfPNmAMqwZVr2lZa+FG0x1wVRT4F/T7+bjpbblvwYKRA
	 Kkp2DpO3S4IX4TpSz3l1xH8j/5ciq5Rh2KJoN9RYP8ZGQSY5rSlobyahFVCFbiMhUoksf
	 rM5KUC3hv6RKLhKsVVOTD5sD8wKk8GlPXi2Zq8lXXuPFWec2tiUEiU/EbQtjx7gwGkhjT
	 VB69VDi9AYkgUegAZwdK++SSyKQcXwDewvFgnCAfNXm/kgdD7aoMofSpZUqxbL9+e+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qAvwI6HrtWc1DN8S6ZkNI09bAIFmFtJ7eWL98VrK8dY=;
	b=2mNXD7ueuexhYJ8dSGdpkyJW6ptFysRemko9iDTchuuFXzG6Jz1XeTQHENQ9ZL2pSN/u
	 x660VAYyw02efkV/m5FBwlOSUUNDXjvK0/GKLwcJU8Jbl0/adcaT/kyX6hQsV9d4Z0won
	 XhwlctJ1b2GUJBLMPBNsIOz9wcv9LWmyVNjwrLfMRgq83VbVIxVBsKUVRuFoEKBsw4nlw
	 g3gTEwB4sx4QSqcFV5N6Ipx9RR49ZowY15dNch31VGXchEPWGiWJ3iwPFmEk6eRKfVpZo
	 UI6HflB68FTQYlkGrTbBrJSVDKwNI3DoWsvhoaXgDSoCENG3CDXqKtYaC77/l/PUKLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeLYBJSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63299606A31F;
	Tue, 29 Dec 2026 00:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeLYBJSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD6F1F000D9;
	Tue, 29 Dec 2026 00:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505411;
	bh=qAvwI6HrtWc1DN8S6ZkNI09bAIFmFtJ7eWL98VrK8dY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KeLYBJSFT7XbAo/IGCLw7bGtYCdt6N066f+t+7FvYFLTIae6dGa9WF/ePRlxUheTD
	 mdEX7PnC4fy0ZTLt14PuPHh04xjvHXm0PvRfHPJMF9MiM/fMmAW1lEy1B0zVImwEbM
	 0iqG7/5ouVkN3xOxkI/pEM3uubAdnu+UkAWSaLcAXtBcig7j2cYdyq2srflSE/j1Z8
	 +fxMuBAoGBbmL/u1fPyz6K4fxcRkFwUPDfzkBhWTr14XCdGtfbUMBM8VZKUd0oVpCM
	 Gng0F111H0H8G+O/JCAcR76m6iEFbgRMFnAHorAwbTXS6uzoWfu8J7l2L4eWq2S5rF
	 pWKuCUQ0gGJpg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3EDB393106A;
	Tue, 29 Dec 2026 00:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: reject oversized heads in
 alloc_skb_with_frags()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850540953.2088784.12141560647470567488.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 00:50:09 +0000
References: <20261216134050.9165-1-zhaogongyi@bytedance.com>
In-Reply-To: <20261216134050.9165-1-zhaogongyi@bytedance.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: netdev@vger.kernel.org, willemb@google.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 yanhaishuang@cmss.chinamobile.com, narcisav.kernel@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 21:40:50 +0800 you wrote:
> alloc_skb_with_frags() checks the page-fragment capacity but does not
> bound the size of the linear head. An oversized head can reach
> kmalloc_reserve(), whose pfmemalloc retry does not set __GFP_NOWARN.
> This can trigger an allocator warning and panic with panic_on_warn.
> The original TUN warning was found with syzkaller:
> 
>   WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
>   Call Trace:
>    kmalloc_reserve
>    __alloc_skb
>    alloc_skb_with_frags
>    sock_alloc_send_pskb
>    tun_get_user
>    tun_chr_write_iter
> 
> [...]

Here is the summary with links:
  - [net,v3] net: reject oversized heads in alloc_skb_with_frags()
    https://git.kernel.org/netdev/net/c/14ff4df73f23

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


