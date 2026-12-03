Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293211;
	b=N8PL2Fox2VIsn0ztiInaZAwwNF3tbqeOEXM2ndhjbXeyp1DuXtGI7pZ0QqCaQizoX+p3
	 vd4zaDkk+lFuv7bERsBtwmdZnNrU220wetX1OErR6MnhgdLlzJjT3HJyYYknGCamS7dya
	 iJh6fbNHp1K1D1O81MoyjjnnZmW06TX1oC0sr01rp8sQQgxYDrgbGtUdXsb7RXnijT+rC
	 cTwkFPMUc+UdQwUhxQ557xvEPF4KLn/pgs+FMVndxDNZJW0Mm5+5/JZbZwcg6Kv4iWQ7P
	 WfSIZVbbcqYb7Neaa7jw2AoRxAjOt1u3mCuSf7t89ZHKjWlsh20LiTWSdYhG56vWdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293211;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=V+3rIbvly4hoog+S5NVz+gR6oscKR0OoLWj6emIIEhw=;
	b=XEa51l9dEe+1xlZ9SrL2h9uX7in8JF6mb9Ar4ijp94Zwpva/mlfY28E+lxdQ4Yb8opQ9
	 5F+VjpVmU1wqxf2ZTRrSp5m4CkLbgyXPTKAbLU2EbW0OHes9rhOfIG5SS28hSox5J4HNy
	 m6GQRa3EN8LEzy7yR99GwkBltqHX+FdurVFSKlSYxwB3+S3iRHKc0TroYfbi1sfcU7w50
	 +ufjar00HY8uBa5tiDnZJ8mnMHGlhRFMTi4pvkXH+Q0oIuHg2nDx77rq4Yop08u/Q94P9
	 e8gr3JMzFyCrlyB2c+XM8N7PGT1e4XG1boYVxKA0yeYmqxlvPUUcCHGgksgY2HuR1fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVir6+Ao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF452606A32C;
	Thu,  3 Dec 2026 10:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVir6+Ao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91011F00893;
	Thu,  3 Dec 2026 10:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796293210;
	bh=V+3rIbvly4hoog+S5NVz+gR6oscKR0OoLWj6emIIEhw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bVir6+AoRvUGAXM2Ip3mSQkca//yJY8Rco8k0/xIjVDMT/pei3vmlHYs0LPcBNSwD
	 jHLJFwi4fBK01MfZcmjCDK9E+tFLtLnN0oTl0ZumlnugnykDPmR5lnePj0uvU5rWB/
	 tkG+i/hCIvaRs6o3lKb2MHAacOxrUe3T75DV/ycJe+6ee/2kAIXcc6hsA5k5rGlG9f
	 pG2c5sUV7ChQ/lR5WS1bnCVB/KiBfKlKXPBGoWjmtzvFB67phmMDvg+UBYURITNWuT
	 6/xJIk5RVAPsqemkwLbQYTXDFkjv6WUjlwpbqu7SgyyzpntgdybDzC+KmViUx2dLWk
	 WZNNH+c3wwVVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE7B93808236;
	Thu,  3 Dec 2026 10:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net] can: mcp251x: deliver the TX echo before RX frames of
 the
 same pass
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629320950.2506917.4737251960337870672.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 10:20:09 +0000
References: <20261202170513.2552933-2-mkl@pengutronix.de>
In-Reply-To: <20261202170513.2552933-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, mailhol@kernel.org,
 congthanh.ml.2509@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Wed,  2 Dec 2026 17:59:06 +0100 you wrote:
> From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
> 
> mcp251x_can_ist() hands the frames of both receive buffers to the stack
> first and returns the echo of a completed transmission only at the end
> of the pass. When our frame has completed and the peer's reply is
> already in a receive buffer, the reply reaches the stack before the echo
> of the frame it answers. The handler returned the echo first until
> commit bf66f3736a94 ("can: mcp251x: Move to threaded interrupts instead
> of workqueues.") moved the receive buffers to the front of the loop.
> 
> [...]

Here is the summary with links:
  - [net] can: mcp251x: deliver the TX echo before RX frames of the same pass
    https://git.kernel.org/netdev/net/c/73d308830c6f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


