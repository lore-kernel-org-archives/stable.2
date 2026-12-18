Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631810;
	b=MAtrt6BV/NykaBrp8WWgMlNoleAZ+xRnFIQ7VOdmcsPAS+OO5bkRjCZACUg1Db50eG8M
	 o2Q/5u42QSgLmg9mL5KhQq6Oihu9eL8VfIuYD1ttaNyoKIpr65ScHAbFkCryfdB23KjDU
	 dtly05AnvEWVHceEUJXJBy6C/dt24xJMgwuAwtqYu9LSjTm5z4wlgDyvRf5kD9s9IfEpN
	 GeXOBusTOpwuNa1C9SkEW6xUkr6gRe8D8pCw8k6b2QrOhWFL7QdEfLpOlejwtrBmCnM+W
	 FEZGruMpaVqKwFFB2Xgw9RwrRMtqdvzBwEbZ3wco8z8gOji4q4MvoiFcf/AOMEQz6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=A4Zfw2NL/1cyfSynSO8aKYL99TyT+s9igAGmWf1jKvM=;
	b=DHZktsWkd8Fn8xFOB8f09TXuIcfnqXD6dTGkHKQBFE+y4u2IpjOuDZIhlxGMtxGMUVOx
	 auouI7m7fitSY7dE+eQxkWhVIpjffTapZsiEt/MZoqaCT0rCbZMwVt1PBFaD3tpHb0B4z
	 l22cESG9q3jPKbUINCST9/oymURqAiagyh0NZlIrPMIfiRkIlb9NsrIWb4VouRAgX/6sK
	 bQTSUK5QMM4hi3zUiUBOkO/sWHHL6/F7O8ZfuBDgZsTJ9ZwykWNry/4wjvWIqgk+F1Ydh
	 rTSnuuJ5eAOMB/q1sDFvauwB8I84i8PdZZtDpU0RzXrFOlf3hspBhiZ30VpZumnvyog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVk3tIKH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8D2606A32D;
	Fri, 18 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVk3tIKH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FEA1F000D9;
	Fri, 18 Dec 2026 22:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631809;
	bh=A4Zfw2NL/1cyfSynSO8aKYL99TyT+s9igAGmWf1jKvM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CVk3tIKHPzxdJ/2MShMi6tb+vMTVpQ+XxuZ4GRxYBWbs5JLqQDZVyzgvAsEriYJvx
	 /dG2Bz3Ffdf9v85gfcK8aadqU43ebYsIs2goZQNyWry0Uo/FTXBch6hRV8ykLC92EW
	 ryb7kNYGPuqi1MjznWVZiOGJg057WCfI4iS/dTvahsjTnfqEXGGwMwGudeaJi9saJX
	 X17Ni3AwDTOZzRVZangWJKo00SNjHE6Fkhg0X7V4oDqTvZsbJc2FUfKiEsuWDMzZcS
	 aH9QsqMfuOmKbE5S7bCSssh30qTQtvugGkWtWuiXtFK91sp2ioAfoZZXHxT2xeb4gy
	 VYEGwM0wjR7OQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB9A392ED5A;
	Fri, 18 Dec 2026 22:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in
 tcp_rcv_state_process()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763180850.1981821.9166596036791878460.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 22:10:08 +0000
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, jiayuan.chen@linux.dev, edumazet@kernel.org,
 ncardwell@google.com, kuniyu@google.com, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, luoxuanqiang@kylinos.cn,
 sashiko-bot@kernel.org, stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 15:20:27 +0900 you wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
> [...]

Here is the summary with links:
  - [net,v2,1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
    https://git.kernel.org/netdev/net/c/0b6f54c90495
  - [net,v2,2/2] selftests: net: packetdrill: add test for post-FIN segments
    https://git.kernel.org/netdev/net/c/fb315a8fa7dd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


