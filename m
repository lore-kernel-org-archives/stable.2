Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663206;
	b=GfxObCKxgzAeXbz6+MgeEyiSWAqqRPIXxDpcgktgZsMUYQuPVYinmTYx1wfqG0MHzhh8
	 4uw+LilDpt6R9Cxl4kMiKonBBykUlRmjjzYH7ArvcZD+u7cGpcud/KOlUKlHHBwiFIQ8v
	 T9ITtblcP14/Zpk70raJal4SHZixcLYhtj3MA0REB+mK/5Sv1SteoEKwoIw4MYa0Sf5/B
	 USy6rkWDuPfYnFG7mOyDV1qFgrh7Z/Jeep2c4vJUlCTg7ozr/Sapu+UwhPCwgLdqEhBIj
	 0Sq3W1zMhXEpwBQC5edG16OCK6G2U3N6YReZw3pJAZ2CixTFNCmynRVBddrPzqmcWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Xg8LguqQFb0BCq6H3KPQakWn8IBYYLhbimRjuX22XwY=;
	b=TrZ7geMWjusXYngPGBkyihBDKdg6cTWiO2WuzxvoOQfulMbk23iIWsrb6IbT0/kOm09l
	 7YnrxylFKKPsAIpJecDbhz+WweM50YFGEhQd1yLrMckbkXYlrGmqbR7xQxDm7jbLHSnY+
	 rbWyJpvpQDv6i0dI+w9BO/dRLPA7hVIyYzjG+Mau6yW8tuPfNyBRXyAq9MD6ENedPPPaw
	 W8B38vkZNOzXit5+/JAWnSuhEMc615kjlLTqS6W7scWeN72zS4Ydzid2BlJAcojf/9o6O
	 3+oyChOIpNiKmYXUQ9kvDP1cA6RNggTCtNoDQaQIG6PgEbb2Wcuo07BzK6URsh+37gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyO0sEmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710EC606A31F;
	Wed, 30 Dec 2026 20:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyO0sEmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0894D1F000DC;
	Wed, 30 Dec 2026 20:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663206;
	bh=Xg8LguqQFb0BCq6H3KPQakWn8IBYYLhbimRjuX22XwY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DyO0sEmAx7uRADJ5hhiCLeAln/vrsX+bPrylWLdX0V85m2IK3p9qNsR/cBjaG18E2
	 Iewpw+2bW0gW3XT7VZA1eW+2lnS1y/os008j2u4zkSu71EXhejJ7EVdAcS0XY7Fo68
	 Jt0/d01lITea/EDIh+1y7tYUNgo9oEbSu/PvWfEYz8I0dqdTBKnsbhra/fKWOHD0kN
	 /Lz9jDlPsfCFYdUDlankrLQIyQxz/jN+Juv8zcOj6Dh4Hmu3Uyp78j+BwW2vvaOeJ/
	 QzfAGt2GtfJOTk+C7Wg78RZCychhewPsuy0KhbB0flH/G3WqUbD4kd4KLYqvpyvGL8
	 lkcAZDQwM5Wcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D2B380820F;
	Wed, 30 Dec 2026 20:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when
 unregistering
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179866320479.3679625.15959515410502387520.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 20:40:04 +0000
References: <20261230001434.1608545-1-jinli@everpuredata.com>
In-Reply-To: <20261230001434.1608545-1-jinli@everpuredata.com>
To: Jingyi Li <jinli@everpuredata.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, netdev@vger.kernel.org,
 kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
 klaus.kudielka@gmail.com, f.fainelli@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 30 Dec 2026 00:14:34 +0000 you wrote:
> mv88e6xxx_mdios_unregister() frees each MDIO bus, and with it the
> mv88e6xxx_mdio_bus that is its private data, but leaves its entry on
> chip->mdios.
> 
> Since the buses are registered in mv88e6xxx_setup() and unregistered in
> mv88e6xxx_teardown(), the stale entries matter for a DSA tree with more
> than one mv88e6xxx switch. Unbinding one switch tears down every switch
> in the tree, and the switches that stay bound are set up again when it
> is bound again. A switch set up again that way adds its new bus to a
> list that still holds the freed one, and its next teardown walks freed
> memory:
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mv88e6xxx: remove MDIO bus from list when unregistering
    https://git.kernel.org/netdev/net/c/a1a0a0988360

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


