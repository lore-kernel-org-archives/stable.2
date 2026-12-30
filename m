Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659012;
	b=G43MNaAY4pzqXCiAZhsIf9MHXuYFKVdCscNto5ChzNX15DDJchn4v+o7uOlU5DH71xvC
	 GLLCv4lgTmqby1izhHGpG/fw2E6FjAGlbDfPHaq/ggDcLWvrnOEv5kd4ASXM8nNrxn1Ba
	 PmsfccIHvcWbBkN1hYIfEt14obQxb+x50JhHWI3vd9qsOYEcO7TOkSyU62GLBYOEpOFyR
	 bIpydgb6hOt89ZKkxey8YmshoSISnXp5cU9Tw844PRYWphiE4NKA0FhEXcea52s7gzItA
	 OrTJm6bc+sF2RrIw+hqfoh4OyecnOHZ562Jt+DA7bBu1lDptOZorcshoA/nsDi2qBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jXlxTQAIZ0eP4sP4CpZHUqHHu9v3ok1N5FXn0gX/ZVg=;
	b=0Zw6tz9r+Ys/LGZAlUMLiP7/Zboi5Bmng7cV7rMhvNSa2Rbytub47Rm8DriQG0MvNR0y
	 urXSDx8nvn3NRs89emvhEpSw8PrO+NGJ5ecJkJxiv+wvHjL2LMdvVH40d0qH5loTInBx4
	 mcdVADScMgGILZvdk4Yh8AqAnCJvARaZP14tl/BgybYjBtDG5IC1wtXD8hSCx/wtan3y9
	 ByB0DaTMMRJx83ytzOYs5EJDP7TThbG7Xv7+GPF8I1eiL2Q+5VrdQXBC8JaBJY7y6lDvW
	 j/bipZvKOc6B3uCpo/bvi/T14PX9ddTNgF+9rg1UcAyRtwCCUJmxUvzqGym+7Mn/rpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIGS+DoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDA1606A68B;
	Wed, 30 Dec 2026 19:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIGS+DoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB451F000DB;
	Wed, 30 Dec 2026 19:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659011;
	bh=jXlxTQAIZ0eP4sP4CpZHUqHHu9v3ok1N5FXn0gX/ZVg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YIGS+DoKuxYkXIVP+I1Z0lqpApLC4Nor8qcz0ypM2EbbJaA5dWis9w1SV5MTqPW1c
	 T3KRHKasDzcn7nZbHCUEtZi3JZbuVJaPTm8o96NmCk7ppN6i/aM0vIiK5vmdlHQKf9
	 gErBA+8o9Q7uyVzIe5AWRAeHutox8FE1dLAWtlvvug3r0vs73bS3vTIDi0Ex5734cl
	 jElODJYo/8xUcrwS6HcNi9nUf1FKcq25ww+tK/cijE9U48EiNkY0gg8rIUS86kMO+9
	 25EsAGxuuZOSu+cG8rHVDW/x9kFDquCQjAa/lTquhvs/yVh7nqYXPEC9/LFk5u1HjU
	 WyvkoKhWV7Mhw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C91380820F;
	Wed, 30 Dec 2026 19:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] ppp: validate MRU value in PPPIOCSMRU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865901028.3646847.4893491863235675340.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:10 +0000
References: <20261224164455.186624-1-linwb@buaa.edu.cn>
In-Reply-To: <20261224164455.186624-1-linwb@buaa.edu.cn>
To: Weibin Lin <linwb@buaa.edu.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, qingfang.deng@linux.dev,
 linux-ppp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 00:44:55 +0800 you wrote:
> PPPIOCSMRU in ppp_ioctl() stores the user-supplied signed integer val
> into ppp->mru without any bounds checking.
> 
> When ppp->mru is negative (for example, -1), ppp_decompress_frame()
> computes obuff_size = ppp->mru + PPP_HDRLEN (3 bytes), allocates a tiny
> skb via dev_alloc_skb(3), and passes obuff_size as osize to
> ppp->rcomp->decompress(). In z_decompress()
> (drivers/net/ppp/ppp_deflate.c), osize is not checked against
> PPP_HDRLEN: after writing the 4-byte PPP header, state->strm.avail_out
> = osize - PPP_HDRLEN underflows the unsigned int to UINT_MAX
> (0xffffffff), allowing zlib_inflate() to write attacker-controlled
> decompressed data past the end of the skb's skbuff_small_head slab
> object:
> 
> [...]

Here is the summary with links:
  - [net,v2] ppp: validate MRU value in PPPIOCSMRU
    https://git.kernel.org/netdev/net/c/67231b0c55b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


