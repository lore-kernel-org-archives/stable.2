Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392408;
	b=YDpnaDiezcAsoHt0g/E01sECRyNYv2/igWK5n2V0KZS1zufZTFh2bWx5b+b0gVEwdL9Q
	 oTcv3Kl2B1kWH9kE3DaamZ57gLavevBInjYy+XwthMfPVsFNU5xR17V52raTsUWwclHrK
	 ebxXNKmchzuOmeGFljNICNF7r/hPRMqCmi49WKguEbCptQwjpoSbk9FdLW2nK/SOqW5r/
	 c7Ai89a5bxRE67Dpx1iRwg3VO81WU4UMRoKEGKkqt3e+t1QRgnu5kqe8JW2uV/Ov3BnTd
	 rwvA4dqD5kbYJKRYESDf6Z5ItmTfFzJaQs9f/mb/GRjM0slYP63rr7AL7zgqxIBkEog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=E2LHLdUYfN2sNZICO8VEgXDAj67bfM/+buczTY84t1E=;
	b=RiuDHCGvR47Vzu6Ies6EC3AdBjgRhuNcPjs4P7RrmJOj86flEZTpDsGMgq5q063tZztM
	 tdtQgOUSSU5KKTSTqeBgUwePFWTa30Bz3WoW72yzpXXZGIdUZhQ0B6MQARS3tam3vtF4g
	 cYz8gSnY6T76snmwqiT1EyD7zu4R5WqYhCpmEnx8PxFnSqDqpZZ6I1Uhtv2L6qI+99VDU
	 0d4lSExn+f1Ol5GRcIRe3b56efkPgqTEcKbfoIUJG4pX2QG6ksv6j7sR8PgPW69JCu2LG
	 VB98M56tXEHo72Uxc8uI9QMGB3i4BvsytIIXfa5bJOsZlA8wwTHm+DGCR6FeQyKfk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3vZo4wW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A0C606A31F;
	Wed, 16 Dec 2026 03:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3vZo4wW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1F41F00936;
	Wed, 16 Dec 2026 03:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392407;
	bh=E2LHLdUYfN2sNZICO8VEgXDAj67bfM/+buczTY84t1E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X3vZo4wW4gr3C4eDiti1Vi1uZA4PbHl61nJmjf/HLq5pVX/6y37LOmoDRDzOrCxuW
	 ynr/KQ9oXkb9B5V+ERcoDojat1pARqPawm3Rnea+GnGOM2xvg3t2bibc4u1x7t6xS4
	 FPqd+nxrrPnTtDFAH/kSLHimNhrlVO/hu3kefWkXUqnAk0vi2XqAVsUq2zex8FVJ2y
	 ob9GoK/5h70Nw+aDQdTW6yI6j7LjxHhjerpitwelYNuKw7pJv4/PT036ibuW44bfHz
	 o8U+YHIuDD7YWJHvNgjxkxvR6HZBDRAu4FP9BBS4veG2JmRW94jifJ32Ca3WEx6+tu
	 i5m/OYbSx6p3A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AF2392ED48;
	Wed, 16 Dec 2026 03:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the
 CN9K refill
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739240640.837537.8245267616902527392.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:06 +0000
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
In-Reply-To: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
To: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, sumang@marvell.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 16:55:01 +0100 you wrote:
> otx2_refill_pool_ptrs() pushes every buffer into the aura as
> bufptr + OTX2_HEAD_ROOM, but for an xsk pool bufptr is the aligned chunk
> address returned by otx2_xsk_pool_alloc_buf(), which is also xdp->data.
> The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data as
> the start of the packet, so on CN9K every packet received after the first
> refill is read 128 bytes before the address the hardware wrote to: the
> program sees stale UMEM content at the front of the packet and data_end
> cuts off the tail.
> 
> [...]

Here is the summary with links:
  - [net] octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill
    https://git.kernel.org/netdev/net-next/c/9ad0d7456447

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


