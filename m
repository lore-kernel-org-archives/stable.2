Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981011;
	b=D1sr3jpTpUc2XhqSxNTEHpn5KfOxk6IBeoyhVP5HfTt6ZmBoh0yRi5LaUdJE+DgyJy9P
	 yML/pypcMTqjeZXpp3SE5Hgfow2fxyzN22B0jNrKDi6cr7ZTTO/EcnozB46nd88ve58Pc
	 ey26O6xeEmeZG34ADLqkRtmfVtXHFrra44vR9YLJbr+z7+9129hHAo2tZMW5G5V5bjulX
	 QzNwo98NcJrL3M7ZKyNE6MFZJeop7+2s/x+WM027B6pHWDljO/FFudkis93oqMDqrFs0O
	 I6kvJ7mo1oalAjPD2B7DS+sGuS2WkC4ruYK2ePfNx7m8zzNf9mRhP0jv3CM7jHN1MQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ynnIYi8NeaETnHGvyL+j8I60PWC4Xv/tc93dcNIi2PM=;
	b=x4SbOAW0x/4YYrtllLRav0uoIUbHQqDnIFcOptQ50EdxWdhUsUvC62qPMcdP95MGwDes
	 P8JAuLAvmjgl72MoN0oH6KohpnwuI6hyt9EYIxXgjHfA0Kf0Ax7vGme1OmGGrMtnpA408
	 Z8wA3t7S+z89TdvMVDz9QWUlKRAQi2pa47rxHz7uh9oxdYRnHE76xptDxh7D5zI8S7nfn
	 h5gDj0vKtb7ih8qpBqewLjwjknJmeZh8Pm1UJPeT9o1GnpyTMP8v5w02XL4WbGpDl59Gt
	 0nTtmwp9/yrqlHP7gNjmYFsMOe38H0W2NOjogfkjHaHUAVBKJ6cp5StLWUrXGZMfODg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI9bF1dx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9108606A334;
	Tue, 22 Dec 2026 23:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI9bF1dx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A00D1F000D9;
	Tue, 22 Dec 2026 23:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981011;
	bh=ynnIYi8NeaETnHGvyL+j8I60PWC4Xv/tc93dcNIi2PM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iI9bF1dxjHfm2P5Xy5kFmlkmFqC/j9Lrv8r16mqtB8sv9gpj5/k928fc6Uvcy4wfB
	 7IFupGLh86EMoBXklm2YtOm3AEDTMDTMRxP4udnlmdHSRLtEXSx4f3cDipgGpQImjk
	 aavPQRgTjQoDWR3ZG/Bd1e7Sc60lrGEDGgfUulGt0CoEYup/H8e6G9nABEmHnMUSHk
	 i0E/WlCrNMGIN6GK7YH1IeKspGzZGfb5bba97wyIcCx0pGmo/WDDL6afPbU2j4tNi4
	 NKFV8XzpNBbRgjyrME5o9w8q89ijzzuLEa4mHz+HNSPv8f/bA2BI3WkVXqYqcHIrpX
	 qrfvhO31Lwf9Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FADB3808236;
	Tue, 22 Dec 2026 23:10:11 +0000 (UTC)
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
Subject: Re: [PATCH v2 net] tcp: reject connect() of a former listener before
 TCP_SYN_SENT
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798100999.1335774.1152801793523060363.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:10:09 +0000
References: <20261217160243.823744-1-edumazet@kernel.org>
In-Reply-To: <20261217160243.823744-1-edumazet@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, kuniyu@google.com, ncardwell@google.com,
 horms@kernel.org, netdev@vger.kernel.org, manas@hacktron.ai,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 17:02:43 +0100 you wrote:
> After listen() + shutdown(SHUT_RD), a listener is moved to TCP_CLOSE and
> unhashed; inet_unhash() records inet_csk(sk)->unhashed_state = TCP_LISTEN.
> A subsequent connect() then enters tcp_v4_connect() / tcp_v6_connect(),
> which set TCP_SYN_SENT *before* calling inet_hash_connect():
> 
> 	tcp_set_state(sk, TCP_SYN_SENT);
> 	err = inet_hash_connect(tcp_death_row, sk);
> 	if (err)
> 		goto failure;		/* -> TCP_CLOSE */
> 
> [...]

Here is the summary with links:
  - [v2,net] tcp: reject connect() of a former listener before TCP_SYN_SENT
    https://git.kernel.org/netdev/net/c/6e4bcf8ffdff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


