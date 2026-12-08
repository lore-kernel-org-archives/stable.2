Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693408;
	b=CWvzpeA3JFcmj8I7c2soP2m80xP8OO3ug7BwghsV/nGruNWhy1fzHuRBRm8PiP7gy6ww
	 Lk99lXGH9ObPtZR3hI8eadBaywDgwnCqOqlUZjA+w+wN+2S/i8BuZjbV8vYKxwVuoJCPD
	 pRFrt1QQRVaaigSiZzTpThCW9jOUJfTcx61lMudld5sruizEw2MGKFHFwHVVtW9o59kFi
	 hDuJiAJLfqEAQYIFYjVi7cUKvlg1bmJWxYMlTQwRdkVt3KJB9gGBQc8DZ2rez+5m7APc0
	 udMWuLS7f+J8SXgC3Y93Se5sBapkfioDf7p4UJ0rJ7ueTKbM89TQdamlEAwG5lXxsTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qd/NaiNQDYQTJQ8VNVGDyjuaVswNs4LXqSnGIiWZJ6E=;
	b=sHCbGHMpL+dqX/xWk6HQGu2EKm+O+dTEm7ndoxmJbuH0DtDtHR6p4T8loKyTHlC6Lk9F
	 Z/H1E1DzwgMYWGi05IozkVdUFu6rwvwTRJRybv28EjzYIBtl5ZWbWzhqN0YoYCik0qpXM
	 WRN6CIFGpoo9kOo7as1oXYTQtQE3opQ7rkf8VRPOC1xOtL/hNIZYKHtN+FGdX2TitQ37S
	 0hz2i9/WFIEwBVoRslFW/NuN99qkVH5kuTQ2Fl6WTqjQhImqpEHFQB6ImEML1/18WSHNe
	 UW/sDM2A/5Tq3N8Ak2tZRru5cUDNB8z+HyDwMXSbbg1gVP9tQHkc+OP10Q2r2VYL6kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLkMkh2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F321606A684;
	Tue,  8 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLkMkh2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C581F00A11;
	Tue,  8 Dec 2026 01:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693408;
	bh=qd/NaiNQDYQTJQ8VNVGDyjuaVswNs4LXqSnGIiWZJ6E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lLkMkh2kBm8S0foQ6xeGHXitr0yYVLWCvW0cbs0HDJ/13dZ0NzeGIqWjnOUVITOZV
	 sQc8T0FIoyoqApDYdRvlW3a70u/cyrChOdWQYVp2N06LRLnbxy8Qw52LoIbWGEAMeq
	 P8Aejj/Rgy9JUJA+bSAvuOKuRlypY2sVRURHqA65I7Ifcuv3t1Um4xGhSafGZCtBCK
	 tVFkUnelbGp9zotinwK+Yu1E2Dfw7aWAIBVew7FlZgu1DmPXUk3RpQOt+0VauPsOiF
	 mG8Bbz6mNXe7QHDitcwaGiW7P/XT7B3hsSB0bypxLazvQc3/uH5ZWVUJJtq6VsgFTV
	 16sLVYSfTIRNA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B623800466;
	Tue,  8 Dec 2026 01:30:08 +0000 (UTC)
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
Subject: Re: [PATCH net] udp: unlink GSO segments before per-segment receive
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669340690.393359.10580269469030126451.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 01:30:06 +0000
References: <20261129014848.3203646-1-xmei5@asu.edu>
In-Reply-To: <20261129014848.3203646-1-xmei5@asu.edu>
To: Xiang Mei <xmei5@asu.edu>
Cc: willemdebruijn.kernel@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 co+24977a105aa177de@bugs.sh

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 28 Nov 2026 18:48:48 -0700 you wrote:
> udp_queue_rcv_skb() and udpv6_queue_rcv_skb() split a GSO packet into
> segments and pass them on one by one, but each segment still points to
> the next one via skb->next.  If the receiver sends the skb back out (the
> GTP echo responder does), the transmit path sends the whole chain, and
> the loop then uses segments it no longer owns:
> 
>   Oops: general protection fault, ... address 0xdffffc0000000021: ...
>   KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
>   RIP: 0010:__xfrm_policy_check2.constprop.0 (./include/net/xfrm.h:1311)
>   Call Trace:
>    <IRQ>
>    udpv6_queue_rcv_one_skb (./include/net/xfrm.h:1353 net/ipv6/udp.c:820)
>    udpv6_queue_rcv_skb (net/ipv6/udp.c:899 net/ipv6/udp.c:885)
>    udp6_unicast_rcv_skb (net/ipv6/udp.c:1037)
>    ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
>    ip6_input_finish (net/ipv6/ip6_input.c:538)
>    ip6_input (... net/ipv6/ip6_input.c:549)
>    ipv6_rcv (... net/ipv6/ip6_input.c:351)
>    __netif_receive_skb_one_core (net/core/dev.c:6451)
>    process_backlog (net/core/dev.c:6564 net/core/dev.c:6915)
>    __napi_poll (net/core/dev.c:8001)
>    net_rx_action (net/core/dev.c:8064 net/core/dev.c:8221)
>    handle_softirqs (kernel/softirq.c:669)
>    do_softirq.part.0 (kernel/softirq.c:569)
>    </IRQ>
>    ...
>    __local_bh_enable_ip (kernel/softirq.c:561 kernel/softirq.c:473)
>    __dev_queue_xmit (... net/core/dev.c:5135)
>    packet_sendmsg (net/packet/af_packet.c:3177 net/packet/af_packet.c:3209)
>    __sock_sendmsg (net/socket.c:800 net/socket.c:818)
>    __sys_sendto (net/socket.c:2283)
>    __x64_sys_sendto (net/socket.c:2290 net/socket.c:2286)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> [...]

Here is the summary with links:
  - [net] udp: unlink GSO segments before per-segment receive
    https://git.kernel.org/netdev/net/c/a5b9826329a6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


