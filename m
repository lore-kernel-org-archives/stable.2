Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652409;
	b=1sf8jJ125pZhj4c8tpKHTvgGeWf3xYAjjqfmZGH7rQwvCnF1lfvCTLELlGCzrF+NhnbU
	 1mAIfHbMb7mUCyiBnCy6uGVA2O1k6889CLElyZGR9sk4bgZXCxiNWcGSsApeztiqHrhCT
	 UcuXYJb2QCoILmY0PaG4+d/bsAyTLWekx2+Wx8wd0zMptt9EgcQW0UmhJ7Io3esbtsp7a
	 nxfjNqbfP5eWNLypI0mrhLSHnuziZ/MXpQ1MWntH63n2cD3gdf2KjdE4evbOvj/fkST1B
	 EznnaTMjipY1tW0XNGrpTVdONi1LClys7V6HUM99PrEiaLPlbxcBW+sygsKB4yptPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wDY8D+avIOqz68asEm/XlyltIuReRsF8la8Sisig9lQ=;
	b=gN2+Kky/mENoc7ncip8ZZAMAbm+ePcguv1Af4CItkBH/LugzcwKO7OZNf8/5Q6NkNe1v
	 MxnsIJbUiyAbp6X01oYkjEMmRr5vyh82NKZh96VoA1ZIHdOMjBeqS/P2x9rLK2pT8Eloo
	 /S1gJ5eQyrKP7FzGDUWYOu0AxfztzwIy9ss37rYpDtiJMhsZtTJtgQLw4LX/4eClQCKpu
	 ngb0Xq8TNUmHjfbw4HBTjg7IjWGntN/EYQA/yCDMf83IbHhs+iCQcRQlX+OwEMqwevad1
	 xOx7ZT4xXa3skDWHaSYSg0CwYm+81pj/ybN6Ruqu7kYy3MRy8OLusgbsD0k4iZTg2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSxcw1xY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065E606A698;
	Wed, 30 Dec 2026 17:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSxcw1xY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823981F000CE;
	Wed, 30 Dec 2026 17:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652408;
	bh=wDY8D+avIOqz68asEm/XlyltIuReRsF8la8Sisig9lQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QSxcw1xY0TOanJf3jRVXKvg/FreFo8bQqbCOl7mblzRYzEW8heq4nw2TmWkx2BQbh
	 8GAMtNKzLlwC2ilRcGMfYLNgYZ7DCBjgRvMQ9ni8ZIF2HzVuDMxUMvZ6Nm9aeJUaaI
	 d+eDktmRWpN/h9xBJS4IVEz0JwRm12dZJLXK9eobCbGgTFgGWSC3lhvXMPSL5XxmHD
	 Q/9mBINRwu/R25DR7OR9D9+EzzUvDtVyPi5awdkEBaXJR/ZqdSo7xUIUzfIuMZLyYR
	 TzvnGxi4EWjAcbtmwpmPClk8P15VzARaEQVRnxMTdilQ19oRX10moGar+DRJOENCH0
	 kVbUygcMgyrgQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BBA380820F;
	Wed, 30 Dec 2026 17:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] ipvlan: use the local IPv4 address,
 not the peer address
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865240703.3603518.17250201609832198766.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:40:07 +0000
References: <20261222023312.49633-1-evanfengff@gmail.com>
In-Reply-To: <20261222023312.49633-1-evanfengff@gmail.com>
To: Yifan Feng <evanfengff@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com,
 willemb@google.com, horms@kernel.org, maheshb@google.com,
 kjlx@templeofstupid.com, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 21 Dec 2026 18:33:12 -0800 you wrote:
> ipvlan keeps the IPv4 addresses of its interfaces in a table and looks
> up there which interface a packet is for. The table is filled from
> ifa_address, which is the peer's address when an address has one.
> After
> 
>   ip addr add 10.4.0.11 peer 10.3.0.254 dev ipvl0
> 
> [...]

Here is the summary with links:
  - [net] ipvlan: use the local IPv4 address, not the peer address
    https://git.kernel.org/netdev/net/c/34343e319154

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


