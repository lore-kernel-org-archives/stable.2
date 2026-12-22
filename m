Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973210;
	b=SvQN0F2Bh35j7Vflx7Lr9GMJ+BPEzAEiHWrodZEHwT/LRLFkx5rKI2tY1iG8RKTSVy3Q
	 f/wNcyYZMq07eAbOKqWh2QmtP+krAPozpAQY/n7xtyfX73mutWOMmSJva0yNIrxII6XAj
	 uB9V/5GIOnqaz8oGBQp5D7lW9YhGiryrdDMsUf2l32Ov7UqAaqxYc7YOUUn6ozR3ecjZp
	 3EQ2Aob3R3eOSBeQWlSON+6FyEQ8TdnUtb5X4sdrBKwlUzZVZvOzxj82rR4IKerKLPyJz
	 sk5h3jH7tJXY/2bnuMlG06RV+E9nLpOJsYozIVa3o4BdYuhPoNU+qevKtH4DHlpTvvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cRd5idYPXAGzkEcdL/p4ZbgZGkYDrBKTpbmk62cvBJM=;
	b=DoVP2R0ZCXyk83Bm69YQNxREcbVH5/vEu7qXozarwzRQeySAu6ZFk4chukt45Oa0rzko
	 Ka3KDZ4cEsDtpHXc67R2mkMBIHfqqwaSoysrKoPQ7eXKV8jfD66Aw2P4SUMOVWItu4y2Z
	 ZlvFZjxOp6HiJ8NgDuZ6nu0AWsYnYs3pGV7aItwqPcamSwrngIk2Ir3ho1d86z8nYkAAN
	 fj8E6MvYg2sYuZ0PJIom4c3J+KJCPUrD05FrP7uzxmZh/vq2ywsNLDk6oUyyK4dXSK14l
	 OMa2Tkh6K0pk6HTK0unnmKfJ2xXIAd/Yu993j4fB5WdxiVogo6MeGIlgId9yqwJI6Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe25WUj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAB0606A339;
	Tue, 22 Dec 2026 21:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe25WUj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DCC1F000D9;
	Tue, 22 Dec 2026 21:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973210;
	bh=cRd5idYPXAGzkEcdL/p4ZbgZGkYDrBKTpbmk62cvBJM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oe25WUj6wISdNVulYY7fKRoTNsUZtU3KiOoC9VJ/sk4yiw8Stcb89dqKBB1RxeJ+a
	 CVdJ1MzMJIy/SIBd/FobVSf7DX8Z2XtB0JVpfL1WhYGS80hWpz14d4x84Q7vKFhh64
	 Ag/cBQr/D45ABtNbNle/Nr7GzBJwL+Tl7wEzguf/eobjy43VcNKwBWXPgMAHWXDWTo
	 Ut3jL32Y9pSuxBx/3OHzQMRJnJjq5/qK02pKixX+cblOa+K365tjk4xta9G27lg2zc
	 m+bfRg4O4DeV9VQZCQZezav08K7/LVzY1oY3ZTdX2ezdKfQfAs9Gyde8g6BPM9y1Sd
	 Rhs5VtnbmDwsw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 553913808236;
	Tue, 22 Dec 2026 21:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net] tipc: Defer purging cong_links to
 tipc_sock_destruct()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797320896.1264422.476484314185356566.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:00:08 +0000
References: <20261216092222.1355846-1-lee@kernel.org>
In-Reply-To: <20261216092222.1355846-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, ying.xue@windriver.com,
 parthasarathy.bhuvaragan@ericsson.com, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 09:22:13 +0000 you wrote:
> In tipc_release(), tipc_dest_list_purge() is called on tsk->cong_links
> and tsk->cong_link_cnt is cleared after release_sock() has already
> dropped the socket lock.
> 
> However, a concurrent tipc_sk_rcv() that resolved the socket via
> tipc_sk_lookup() before tipc_sk_remove() still holds a socket reference
> and can acquire the socket spinlock after release_sock() returns.  When
> such a receiver processes a SOCK_WAKEUP message in tipc_sk_proto_rcv(),
> it calls tipc_dest_del() on tsk->cong_links and decrements
> tsk->cong_link_cnt concurrently with the unlocked purge in
> tipc_release(), leading to list corruption, use-after-free, or a
> double-free of struct tipc_dest.
> 
> [...]

Here is the summary with links:
  - [net] tipc: Defer purging cong_links to tipc_sock_destruct()
    https://git.kernel.org/netdev/net/c/20b596b03182

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


