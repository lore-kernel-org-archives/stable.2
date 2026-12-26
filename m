Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326008;
	b=qbeqqDeez3ffMYhjmFJ7pLbIjgzfPgqIqCVsx7VrdbQB0JixGmHdPDztDxDSqSjnT3VQ
	 /Av1Qkf2HlHSH3iktQaRSZhX979TT9RpMh/4aZDTJeRfQo3jaRcElMV1ovCAskgvDB45Q
	 /PsTxXlqd7TomHesuNZFI3sNVZcwIJB3ya3eOPtUlNKr5AoFhmmrHzjVrbPbXERegOB2w
	 9j6qlV4CiSOvcf5o4/ZDxrekvIQB6FGlTmwKXEfrmqINXKqQSffZy9krOCSv7UJbZkAK3
	 QGkLO3zzT3u57IISsZ3DxDWCTpdkvifKmZCoY6gP1aXEuFD1XBTe5oNCD9Y/R5J3JGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GloawuHtbDsZZHnlALQIqAO1/Ct5HRebRBsoO7nKsAU=;
	b=aX2N/JP5IrVYeexXDP2D3uBIbddsGFlLq9N8wUFCJDrALPziswVsH6mKFxCxzLUrfe8H
	 GNbaM5CLvcoYdMPlGGszZGXD1UEfzJE3idRtOJwY5nJQjFvtVkL3kr2n2EzwFOUoFv5fA
	 Lt1s3z/UwDJFCtruZMvaSYNjWvgXjfXFaIeig98xrIYoLXjZmztuoV5gI5Hk3wIou9Dop
	 HtYtdT5qvW4Rhi/7+Ztl6Sh3mUv2s7teO6dX4Q5zPsyTNrOCeMSJECgInM2+qivOR6ouR
	 Yh3u4SGWppkVyWIl2w0lVJuUeOo3dG/pLvHfzncMbkLJmdaln7suaPCZue1YnDukuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZJ5vj6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF77606A31A;
	Sat, 26 Dec 2026 23:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZJ5vj6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C3A1F000D9;
	Sat, 26 Dec 2026 23:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326007;
	bh=GloawuHtbDsZZHnlALQIqAO1/Ct5HRebRBsoO7nKsAU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gZJ5vj6dkGzO9S+YvFFZhC15hoZ/ySs4CLTTWPxuoiDZF8SX9YejBS5g89j8m5/2C
	 Mj+J4jGhLoICv6F9B/Z7Eqt8QUTet3NNxm69gvfXaV0c10+y39ZyYMTWUt8c47TSa9
	 G+DGlOeurb6f47BhVKl6ZrRsKDFyHft85LKppH594ocAkH1DaXzKeJPGX6tQGOUzQ0
	 X2vodQiUYPpTOmM6nmafbEBN6miaPoEJ9kjpeDmArAYBQMZ57UXtbWnno4YEpb4Miw
	 /pAO+5VCh6+Al5EK9z14q+Wi56V4LH5pnrbtKu9xVegi1x2b5pgxGeeOkivy6yXVs4
	 zl7NDdSjqapHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BF5392653D;
	Sat, 26 Dec 2026 23:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: fddi: skfp: unmap RX buffers only once on queue
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832600630.1065663.8725907980272020585.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:00:06 +0000
References: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
In-Reply-To: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, 26031212453@stu.xidian.edu.cn,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 byu@xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:29:23 +0800 you wrote:
> When draining the RX queue, mac_drv_clear_rx_queue() calls
> dma_complete() for each descriptor. For an skb with a nonzero DMA
> address, dma_complete() unmaps the buffer and clears the address.
> mac_drv_clear_rxd() then calls dma_unmap_single() again with address
> zero, which does not match the original mapping.
> 
> Drop the dma_complete() loop from mac_drv_clear_rx_queue(). Unlike
> normal receive processing, draining the queue does not require access
> to the packet data. Let mac_drv_clear_rxd() unmap each buffer using
> its original DMA address before freeing the skb.
> 
> [...]

Here is the summary with links:
  - [net] net: fddi: skfp: unmap RX buffers only once on queue teardown
    https://git.kernel.org/netdev/net/c/09af181a5f47

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


