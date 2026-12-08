Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721006;
	b=S1QUQnGkkYB0fYo9I34YmnPDWRpX3/Z8OOoxy8riz1Ogh2cbJYFNE4+fX13wFLKhnH8s
	 aHakHVKkjhbhHyCCf/Gp7sWiGgsEtkfSAn784+5J9nFUfTr/8i+YmxFMdI+YUNpyrRtxJ
	 UGXs2TXWMimuGRcBk6e5K+ZHRcm84rs5FROBY8tBpXxCfio9MM5zSTs1ejPSFTvYISqfQ
	 8hko6S9u5amjNSMqWUbZILGPkz3xkaEcP4nvfpLFy66crjecXPOG83ATQhSrDBxGi8qRJ
	 7dcOUdRLLElx8g4DkD0K2uSSWnIrRXiIOP4ysB6t3u1x1FQLs9+7uAnVEvCytXocVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HX48LfhNdkA/CIAhWK4uKWqBPyZFTVDD1pvxtZLDCVY=;
	b=V350+c7IZM2593ha8LpzsNj4zJ4p8I2qxvXXPXhPFT8soiFSRQLwdpmxxJSeoT6SG8xw
	 g5cGppOob/DJbwpTc/Ai1O79nM/LOhEUM+uar0Y6ieT2pV+RTv8f/K48CKFrXXXQ+uwO9
	 2K4862tU8MmlP1+7XrbjON+0q2V2qEV8TqbnkAOlpJXNti+52C52CardJJwseiD79Uy3N
	 iWdrMn6B53w1kCaSij60GvEUvWIKbUARjMsZ99MmLUkE/tUmpNa4z/YUmC6Rh7+dDICfL
	 VoZM12eABjXVvdJr1lKs8pIU7mVntFykFuizmppccZiVm8wILnXNsrSx9+mGj5ZEpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni7be3f5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ABF606A31D;
	Tue,  8 Dec 2026 09:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni7be3f5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F7A1F0092B;
	Tue,  8 Dec 2026 09:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721005;
	bh=HX48LfhNdkA/CIAhWK4uKWqBPyZFTVDD1pvxtZLDCVY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ni7be3f5qXZ6ctSX0ttlaNJvynPU2rAEqrNt6kE8VT53cQnUz2jYzq8PhfN3gbmNH
	 2ILbNjK67BbI7VpOWQMvZxEaD3INabQyX5kjvq4YS34VPJ+/JgZwgb/i8X1TabJMDZ
	 AKINIFWFcmBkq5tI9YySpzwSwgNsrMnsw8FebsYvRnVo++rDYWd2r+R79t8MOb/rh5
	 SOrY2fqgm2ruyAKadO7xc70Ixn0236c/Vg6w1Z1fM8YzGnXnRFf/BCEyZCr+eqYr7O
	 sp6AeS0SLN4z5lhZGn64+jSmC1lX+vHtAb8U/Vql0vt8ZoXVGIDTWdhGgeTCyuofjw
	 r/WsMi42ZlbhQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC03924A7D;
	Tue,  8 Dec 2026 09:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/x25: release the route on a nonblocking
 connect
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179672100441.584596.8124218799364724397.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 09:10:04 +0000
References: <20261130-x25-route-leak-v2-1-dec62d76bfbc@dev.tdt.de>
In-Reply-To: <20261130-x25-route-leak-v2-1-dec62d76bfbc@dev.tdt.de>
To: Martin Schiller <ms@dev.tdt.de>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, vulab@iscas.ac.cn, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 09:45:07 +0100 (CET) you wrote:
> From: Wentao Liang <vulab@iscas.ac.cn>
> 
> x25_connect() takes a reference on the route with x25_get_route() and
> drops it at out_put_route.  The nonblocking path after
> x25_write_internal() jumps straight to out instead, so the reference
> is leaked on every nonblocking connect.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/x25: release the route on a nonblocking connect
    https://git.kernel.org/netdev/net/c/d7125270506f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


