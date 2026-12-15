Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303008;
	b=Ox4nKMf2i3DsqNuB6UaXZLE1RPJiP2CFLDMDmp4JqNV9Y6KcktAHw/jm6pNFrgkVQoHC
	 Kd0Ein6xQpBTtHB4UwvR/g26YWFDt5dJkGTwgu2vvLu1tTA0LUgiUwXvR4UF3117tI07W
	 jP6cxu4CmnhcFo3r/LBxeB3VBbMOCcNUZpxxlNDFw7WYPHJ7ex05LVDpalapDA6GNqP3E
	 N+1YM43EDT2eYyo9DEgSQ9uxJ1wXokszwvxSBiWGLIqpT5oCh1iuWL8oqABls6zNaespw
	 b9hRQWajHTNpNV/305ndC3akEYde0q3KFq6yxyZnifIl7r1Rfd/NRmGHcxFYhEctt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rQJiwS5F3Y++0M7gR7CwMBSiNmWlObn3I6f8lhIpv3s=;
	b=aTwjMQdXKE6V65XdKCmfovfr/rhOCmmvKTMJHMW+MptvC7l93VIzNjn36lNJIwqNaj91
	 b7J6RwcAWLRp006EbgHYbw+AF7yXvyX6pSiq3BtGmYB0FoI0nkNHODfkCIFPvj4QHm7tV
	 RHspIqLl/7plOr7NkP5tNzNFuGU85DuPui2/on7at1cNxredDptaMwSIuTTAtFXpVGW7Y
	 LL2WCb93z2x5WQWrHHdwRT05khRIbjb5hydG7OfU0O4ybGfM/Lq/H9EUVxvmZu+yfBghW
	 99l+n+531AfU5+QDUXZ3VvDYJ2fcIkfwnsu+TpiVW/ktV/fLNeGYO+rl6kn/tRqUIAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB9Mpqcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E3F606A31F;
	Tue, 15 Dec 2026 02:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB9Mpqcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE55B1F01564;
	Tue, 15 Dec 2026 02:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303007;
	bh=rQJiwS5F3Y++0M7gR7CwMBSiNmWlObn3I6f8lhIpv3s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LB9Mpqcqx6AS0MmraIBYNPqN6iRkFZJQVkewb6A73lrWxmmHBl06y0QB7uVqO9Aon
	 3AWRuxvFjTYNcEzIBUNTZpCPYb2urzQev/XOhOkUEJal2+rDI9+4UZX+8yQCPHNYr3
	 6+6F0Wh80TOplR4wVJdH8UVaapgpus0dQWYl0Lr3WGFya/AA80OLActcjAaY4/um/W
	 D5gTJgeuTwrvrBT6YoJlnfnNXvVPsdBTO7vT5xGUO0PL2RXW1xaWxac99msr62eWOW
	 jbLzFwqbSA0nBEqrKsT+77I4j5STDS4LcVWsWcHh3it6BKZyoFJTHxQ1kYghKkWksH
	 oYiG/dCJvfbEA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B8A3805CDB;
	Tue, 15 Dec 2026 02:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net v4] pppox: drop queued packets on channel handoff
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730300640.3814665.10614869198738264269.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:50:06 +0000
References: <20261208134359.4028549-1-nicolas.dichtel@6wind.com>
In-Reply-To: <20261208134359.4028549-1-nicolas.dichtel@6wind.com>
To: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, andrew+netdev@lunn.ch,
 jchapman@katalix.com, horms@kernel.org, qingfang.deng@linux.dev,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 14:43:25 +0100 you wrote:
> Commit 92c1bf630abf ("pppox: drain queued packets on channel handoff")
> added a synchronize_net() call to PPPIOCGCHAN, so that the receive paths
> that observed the old state finish queueing their packets before the queue
> is drained.
> 
> PPPIOCGCHAN is issued once per session by PPP daemons, so each session
> setup now waits for a full RCU grace period. With accel-ppp, the PPPoE
> session setup rate drops from ~1100 to ~250 sessions per second, and the
> latency of pppox_ioctl() goes from a few microseconds to 4-8 ms. L2TP is
> affected as well: the setup rate of an LNS is more than halved.
> 
> [...]

Here is the summary with links:
  - [net,v4] pppox: drop queued packets on channel handoff
    https://git.kernel.org/netdev/net/c/a6beb9999c18

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


