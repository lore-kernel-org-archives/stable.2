Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505409;
	b=Qz8v5+16BWGWVH/ZUEV5rR0RL1UHkWy6yf3+WX23lqDb3ISUNVEeFL9OVlpPR1H8lifX
	 IXBNGOqFBRDY+uEProavBHyVUcjFRrEN2K5seplYnj1UVyfTMlf0b4//FLumT18RXtx9L
	 tctJN84s8AeOXb0alMhDtW98Pil8lGIOnWwBzY5Gy1WtWuZCfyyRsFVPCKp/S7J/za4T2
	 dA5VAgXz+nGHddOK4wCwt9GU4K1Yx2aGt4v15jclMei1NJD0AMTzrDUb2wCWVlTppFmDB
	 jKbQvV3XYHhrACLLSaSaRlOjx83AesxjMV5UPjA2pykY88nfebCkMDzp15fpcEyayxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=98urrrcOdKMGD2RxPeOzKQSLhn/MjzBOZgN7ICZPv4A=;
	b=Y6sqmK4/xTGCxzlA1egXC3+jACUwm31Rh3q49jp8D83q1lCmaUCArsjqspSrmH5qGXTK
	 QNOMfMERu9WCkyOl3kqcvSyHCYyvI0mDTRrUtoaqXnLmfDeeyFQokOrdLR5wixvFW6kos
	 0qFDeoP1O5H5Hb544XK6bxNdNjDRLhsefQgDH8FsQX5DdeWYv9GqiDc0f1NLPipoqV3rp
	 B6kcKwGtSR2XzEYdoty5eEos4VkRUapvkzaaTsk0Pgn70IwXVYt63Ao9Ysnxr/AzSdbn4
	 wt0Gi3PQB+FyMaVk2tRADy8BwCnCV/4KiZu/1FqcvFRWsW/yhcXgJeDvntVOSAJqo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLmct7SM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE53F606A68A;
	Tue, 29 Dec 2026 00:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLmct7SM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847C31F000DA;
	Tue, 29 Dec 2026 00:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505409;
	bh=98urrrcOdKMGD2RxPeOzKQSLhn/MjzBOZgN7ICZPv4A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DLmct7SMTmu6EqnuD8eVo6ZfNa49Xb6OQzgoBjMOK4oPgxH28DQ1zE1Wb3zjCYw/e
	 YFB/GsAgEyWaM/UbWNnxxkf0qdlk2vI+Vpa/hcHV3xowjjWILTjsqao8iTQDeB2uKD
	 v5hNuGSZS9H82yup15TKvp3X/yDSAsaBwEVhoT1Xeesht2u0oZQDcaX3GFHJdX8xKG
	 XcgKzDsNPktd6WxzmC5LzybL9TB2Z1DC4nmGai+oIYVrZhCsncUgIqoZJahex+1mdh
	 kUObG49scBxezzvWyeCFmmZlVBVya1qa+DW7Ce0Cb4dXcgnRnJb1BmCipN+bCFYkrT
	 u/XubCGTYxq4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BE5393106A;
	Tue, 29 Dec 2026 00:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net/packet: clamp macoff to the frame size for
 TPACKET_V1/V2
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850540804.2088784.4453557342802264695.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 00:50:08 +0000
References: <20261217045418.3747867-1-xmei5@asu.edu>
In-Reply-To: <20261217045418.3747867-1-xmei5@asu.edu>
To: Xiang Mei <xmei5@asu.edu>
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, co+8a042b878f695f2b@bugs.sh

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 21:54:18 -0700 you wrote:
> tpacket_rcv() places the packet at macoff, which includes alignment
> and a 16 byte gap that packet_set_ring() does not account for when it
> validates tp_frame_size. So macoff can point past the end of the frame.
> TPACKET_V1/V2 then set snaplen to 0 but keep macoff, and the dcache
> flush loop walks h.raw + macoff beyond the ring block, handing a bogus
> page to flush_dcache_page().
> 
> [...]

Here is the summary with links:
  - [net] net/packet: clamp macoff to the frame size for TPACKET_V1/V2
    https://git.kernel.org/netdev/net/c/9cde7d8602e3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


