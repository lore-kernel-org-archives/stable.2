Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326606;
	b=ch8MxfGlQASAcM6ll6c13JNv7b0np31sY1sF+l009vkaCqCZJUd6ms91isv24Ixh8eSc
	 vQOiFceTzNE8grl03ucoCTURzVRF7q6ohePQPurnXGkgB/EOymaUEAziNtZEJoVa94haX
	 E9Bww8iR7kJoVlwJ+Vz55OZcounryLp6sU5JClBqn+mlAmzLxhtHammcnmngniQv+gpdF
	 QTbnnm+/YZsiB7fEWnEkn0nl+DG73WCq6oLfRU8bmUFyO5xoymt/28Z/ODsUx2v94rWRR
	 kilBT+9/nj3MA74zZZGv7oOWVJ8X1BtKytMgT+/pTOMzDMso7wCDDMflndt+plIeyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=An6ZH+be2Ml41LOw1V8/o4RSOFVKb0W7CLkb1ilSRmo=;
	b=c4K7E+uwWnGQAe2RO+byMoYcxa6dvjE6DWTkkRtui2M0aPDATeu8tHFemsY6wjdetIMw
	 CMZynR/HfX4gKXfSUK1gbFNgBmWAybQM49uUCoQnYqcesmMC/c4dUZ95F6qIjIjUHe6/n
	 8hzcoPRO9HKUoTQmfSZ4NuqTIbk6r9DPe/lL+5ncKmz6JxyHajlrI9wscJ44nI5Zhot0e
	 7F2SoMdQuWT8kWzPcU4WTvKQwRC1jMhC/Yb0gg6cvXVHN/VwnHW5ZLWhNnfrGzSKToyAZ
	 rirPj83ezL1DRrkgqip7RJTkx2/lymd2fXzDgDhsfw96sMsWnXAAkLjyRAH5Vo1Xpgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTKmkOXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0A0606A31A;
	Sat, 26 Dec 2026 23:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTKmkOXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D5D1F000D9;
	Sat, 26 Dec 2026 23:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326606;
	bh=An6ZH+be2Ml41LOw1V8/o4RSOFVKb0W7CLkb1ilSRmo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=TTKmkOXY/biiSH9cixuqhjnMccuo+rifBMreNQvE35UO7i60P7tP2XuVsnT2apRgt
	 XWex1XHOqatPPKhcVVshms67UUZ77/1nkyEZuotGBpXmGkE5UyfcKRlQ//2jOIbWUL
	 lcMEl17J1BMn5vFdD1mvCTfu8Tj2PLJv9NeIYh6BXXgcZp4vEVlflNAQABmEzYIUSF
	 D7vNFYc/uu2phkmConQBPATjPEwJglcpyltqkGSXPB0L6JpRdzx9pSGw6nFSO/BJHp
	 AUcZFfVZ3WuxjWF6uAOQKfT7H096WfE3gRXs8iUSyuUvbZeUAls+cu/T1ds8b/Rqpw
	 Ps3/8BXzOHwdg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D159392653D;
	Sat, 26 Dec 2026 23:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half
 first
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832660479.1069089.13750650508753314373.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:10:04 +0000
References: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>
In-Reply-To: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>
To: Matt Place <matt.d.place@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, o.rempel@pengutronix.de, f.fainelli@gmail.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 21:37:02 -0500 you wrote:
> From: Matt Place <matt.d.place@gmail.com>
> 
> Commit d1a58c013a58 ("net: dsa: qca: ar9331: reorder MDIO write
> sequence") made ar9331_mdio_write() write the upper 16 bits of every
> 32-bit register before the lower 16 bits. That is right for registers
> with the trigger bit in the lower half, such as the forwarding database
> ones it was written for.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: qca: ar9331: write MDIO_CTRL lower half first
    https://git.kernel.org/netdev/net/c/1b08a02af4c2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


