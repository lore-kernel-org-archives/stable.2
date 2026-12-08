Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698214;
	b=dcwyP9wF0Hj1p5/FpfnUZQfexF4589jX7DXLGVfJ8wwWf0A02MfhiVGPaDliNeRXIbOG
	 Bcbk6ktCZHr/tn6w5jsOnc92ZjxFQ5EfHowLLlV2tthi7Z6OaWvYCKpCP4aIyDoj4Rx4j
	 JTGS2dc+Q7kn4O2jjK5amzq2NCUtHd4Tyw362eXQNHbwkTqkfx0S5aZd0EoxYJ8XATiEn
	 AbMlRJp9gs8Gi6YsZo4RQZFk3UyzO21VbWX2Ab8wUp/RG+AXlp0n0jGcEdP+ZdBgJN335
	 /jq0HfS769hPaysQzjsn9O4vNS9gzfACmd8p5Wz5ka41b6sjxKUH3mxK47SEQqUSztA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z8ydsZ35MsGqHj1y8Tq1BTun1yVs1SJgBC4vidsJlko=;
	b=w0drh2Xe0FWi7xMx3e/+jLXgWq5C3lNx45B9fnU6QCOxsiqLDARgdROWgvpNXrnghV9q
	 VfcsiO84FQc0/BrXjgqeYeaPK9llD2E1xVdVrYkAlsd85qlQ5sVm9CFSA6nLNlzdiU+Dx
	 V9/KA3URIZHxfrZv6FENctm+AJiJV92pf8USarOlgJ1OVcPondlyeOh9aunAymUrD7sDW
	 hYF/WUoRtr9Iz6jTUZ5WZG26uVsJ/aDCCwcttD7wKXtKFrBj8CTTyxpLmBBX19uOYuZRB
	 ylDmriulOHrq96GFTxSxmIlVeTuHtyrT6CQKyV9riuMxD3G2wPDACwt85RHFjNCvqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyef6l7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E6C606A32F;
	Tue,  8 Dec 2026 02:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyef6l7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65E381F0092B;
	Tue,  8 Dec 2026 02:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698214;
	bh=Z8ydsZ35MsGqHj1y8Tq1BTun1yVs1SJgBC4vidsJlko=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Vyef6l7QdKeB+709n4aXXcwX+wuxNeBS4gvdoxNiJMkNCLW10h2FAmrwFUSFzfKTG
	 SQskDVX37ImoZ1traq4Kr9kbwgwoz89tNFd8VNTOP4nlLvp7jGeMFr7GD3or335q6W
	 5QAB9YKSO2c7KLsOB+jBWbNujwRIHyeZ2nW66YLrxWVqscWaIWuza3zD7FoBMIascB
	 NlUg0aO361dpq8MvHvMGKpUswcoOvw8lknccz/qij3IQqQvH0rObowbuV2mHvKwNRJ
	 GZBPJE963VcSgEaXscSyND6szU845o/7Ri1XhPXaFTczA+HOni82j7SSp90MPwHO9s
	 8gEOLkwoajYFw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BB23924A6A;
	Tue,  8 Dec 2026 02:50:14 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: wan: lapbether: validate the frame length in
 lapbeth_rcv()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821289.427128.147531938225990771.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:12 +0000
References: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
In-Reply-To: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
To: Martin Schiller <ms@dev.tdt.de>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, benquike@gmail.com,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 1 Dec 2026 12:41:47 +0100 (CET) you wrote:
> From: Hui Peng <benquike@gmail.com>
> 
> lapbeth_rcv() takes the length of the LAPB frame from a 2-byte field in
> front of it and trims the skb to that length with skb_trim().
> skb_trim() only works on linear skbs: a nonlinear skb hits the
> WARN_ON() in __skb_set_length() and is not trimmed at all, so LAPB
> gets the Ethernet padding as part of the frame. A length field that is
> larger than the received data is not caught either.
> 
> [...]

Here is the summary with links:
  - [net,v3] net: wan: lapbether: validate the frame length in lapbeth_rcv()
    https://git.kernel.org/netdev/net-next/c/7cbea6953a0a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


