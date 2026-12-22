Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978008;
	b=YRqHFEuG6qhYsSL05QSgGhdqto/pAhPbrEz0ppFlXCD9pCZCBaHTOlN0f8NHDGaFN/RQ
	 /tFrghNGE4A26Ck2gGEZGT0teyJfkrNuhTaQniOxtvgYMbfMtHX6SrbqVvucJ29E/8ZXk
	 I4nXpOGCzerc6zymC3UsRnFmfq3SiUJri5+wW1rhM0jVT7FnIRaWB5zcc4fFDdyZ4PQrF
	 9HttwVYg3oLv9jdYsHgj2ovHiDxf1SxYxo49R7Kylf0l1PDN6sI2p0jYnY/z8S/6TYngl
	 tEmXesB2kKJKH2KCkNuH1ykf/WycGv6lfOfOZbdwT9IndQXECbBzliIux1kEOqQ/F/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OicZEvkRkn3rsX9j94WtRNW1TY/iU//gWyZ4ZycWycw=;
	b=TJvE/IhjBf6DCv1XGZ3CuuSOSqK6Fn8PpvLxK8d65M4ReEUBH1FvNtNZNDJyycZbHOwA
	 NwC4OA+x5EA+BadmBMlCiPRnBU4+DhenzjsyHhAUMoUeCF6nMDtIGLr1Rc+K12z5lr7iB
	 ofIRwzKtbi0lPfOwic0X3emsbsEGPOlBSmT1JbGSYea8DLECbZ7kF2Ce4jZiZrwFal53N
	 lV+lPkOyqtD3ijrNUuHVedVP9yNI7M/cd6XZw4+6cExqIw0ZfiCNIZcieLnmpbWRqjtyD
	 ljOzqKZggul8OISdjtGMpsXQX4YExxX2nxt95+AvhCdKick+QswNRc0EPN/onjQxqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er3mRVRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BA6606A31A;
	Tue, 22 Dec 2026 22:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er3mRVRp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54791F000D9;
	Tue, 22 Dec 2026 22:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978007;
	bh=OicZEvkRkn3rsX9j94WtRNW1TY/iU//gWyZ4ZycWycw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Er3mRVRpXxsvo+ghAS0ttM80vVSNTCnSUWjLW6p7sBZMUrwLL7kIlLq3drj+YtdU4
	 L4BZVNbsR8arbU4mnzYO9ryXLVwWt21AiL1GDle/lWGTYFCXPPjN/oB/X0N5gDTRcv
	 JggIKOqKv+JGyf/qVBAakVJoXw+MlRLPHkFGWWEcBWJjP+I9wXL+yqpiccX9IDmFxA
	 HbXMlL18iMuU/D6jqkrP5B9J5hBmny4dNUgvHm9oXVqhY7uO9t+d684hE2heSGs1O6
	 WQir68OoEf+8C5XkugbQdez5VlYA38vNvLItLk5X+NMiT5vP95U9Gj3iBLhUD3VYVW
	 dC8Ckcgg+U9jg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCEA3808236;
	Tue, 22 Dec 2026 22:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net 1/4] ovpn: avoid nesting TCP transport socket locks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797800650.1315941.7729120086078226025.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:20:06 +0000
References: <20261214135827.1480856-2-antonio@openvpn.net>
In-Reply-To: <20261214135827.1480856-2-antonio@openvpn.net>
To: Antonio Quartulli <antonio@openvpn.net>
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org,
 jiwangcdi@gmail.com, berni@birkenwald.de

Hello:

This series was applied to netdev/net.git (main)
by Antonio Quartulli <antonio@openvpn.net>:

On Mon, 14 Dec 2026 14:58:24 +0100 you wrote:
> A TCP transport socket may transmit while its spinlock is held, e.g. in
> ovpn_tcp_send_skb(), ovpn_tcp_release() or the TCP RX/timer paths. If
> the outer packet is routed into an ovpn interface, ovpn_tcp_send_skb()
> takes the spinlock of the selected peer's socket while the first one is
> still held. This deadlocks when it is the same socket or when two peers
> are routed through each other.
> 
> [...]

Here is the summary with links:
  - [net,1/4] ovpn: avoid nesting TCP transport socket locks
    https://git.kernel.org/netdev/net/c/2e8948402b0d
  - [net,2/4] ovpn: validate sockets before attaching peer transports
    https://git.kernel.org/netdev/net/c/d17ea9ac8719
  - [net,3/4] ovpn: reject UDP remotes incompatible with socket family
    https://git.kernel.org/netdev/net/c/10c3d866a28e
  - [net,4/4] ovpn: recheck UDP socket family before transmit
    https://git.kernel.org/netdev/net/c/369391d9f5ee

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


