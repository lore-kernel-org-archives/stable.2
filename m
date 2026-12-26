Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326010;
	b=rGoX3RQXfC9y4J2X3iolvpTUHFjLEN9UlpNZ4sd2R7AvANsetjxQm+JlZoPuja/nvccY
	 s7Y3cJu7lN/du3AfMWi462YFKSLFs7xjkyVI6NDIYcgwL5dT8Kom0ZSS/47bHV0QoM8uR
	 vfhLOKEyo43bUCTaRdLiqB+XFBhZbAsGBnFPRo2sHeD0F1tcRe2IMGuXDIIAGb4Al/xs0
	 Sjo65KProEx6CXFjWGpmAZypd6a+5paI4E16b6FoiTVQUepFJGg4pFVFlLrio2h+BeTgo
	 KUi3mfDGnzC7oYxt1nSbtGTNwOCJI5EEe0rueGziAXypp24EFcPJkHjWjRdJOuocOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WQvXN+lLn8gMogMz38R+HRW06IhkyG3IvAznlT/ggmU=;
	b=0HL15agerJdn0ZsYOOKiYHhJruZtxR0X28snGH38E7UhCafnZDKrvb4QtS5cZJae1/4N
	 jLgd4/Aj57wHALAKRyeByIX4OKvbEE+d9ju8zd0vrJ12x3mJPkky+y3aD7cX5yzjYMs0Y
	 G7PdINKIVYQiNy3BFwuLSvAzq9ctz22qq4WssWDtZndL9KhNfJ/FVGp6zJRjl9unCJfWw
	 qQCST4LMJ93ExPM2++K+g0fj1zHKkCIGkKjCZsavinRfSbM5tvgX36LQospmBmkfUK2Rd
	 hNSSMzLEGDO6fMmJn0/apb9bGNRRJd2D4wgGyoV1OSL0UyTRpboBd7S3a4iE43iDCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7GG80ZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC5F606A337;
	Sat, 26 Dec 2026 23:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7GG80ZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866C51F000DE;
	Sat, 26 Dec 2026 23:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798326010;
	bh=WQvXN+lLn8gMogMz38R+HRW06IhkyG3IvAznlT/ggmU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Y7GG80ZZitKf5+brcl1EgyBFJvPSWDZLJOi6gdMB9vq9xTs/R/uV3hz09MwAM1wyv
	 Iq907B2i+TQ4u5adG2aq5lXvEv+wr45c6D0A7fHaCjaUkcN1OMWkdoOWNG5oM25G9g
	 r+pc7by5DcHFa6pIvWmQhaSun0cxOpgc4wUbaJGr6GmHYeLH+9WnQtftgmkFbfZaTU
	 Iu9XnyVPPGrCV/lV4+zFwjvHdGIcQzGljZ2d3wGqbbr6pFMpAe40lUeR1ZZka1ICh1
	 TDm6q/ziz0tzAv2J59Tm/Ey9yQ/ky9UBJs7AHZcYEIBjWvKfmIrbkg09AZYwDIPTRK
	 bZYDycFPRrZqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79BF5392653D;
	Sat, 26 Dec 2026 23:00:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: greth: keep the TX rollback inside the
 descriptor
 ring
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832600903.1065663.10240181676491855809.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:00:09 +0000
References: <20261218022403.136060-1-guozh23@xiaopeng.com>
In-Reply-To: <20261218022403.136060-1-guozh23@xiaopeng.com>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: andreas@gaisler.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:24:03 +0800 you wrote:
> When a fragment cannot be mapped for DMA, greth_start_xmit_gbit() has to
> unmap what it mapped so far.  It walks from tx_next towards curr_tx, the
> descriptor it stopped at, but adds the loop counter to the ring index
> instead of masking it:
> 
>         for (i = 0; greth->tx_next + i != curr_tx; i++) {
>                 bdp = greth->tx_bd_base + greth->tx_next + i;
> 
> [...]

Here is the summary with links:
  - [net] net: greth: keep the TX rollback inside the descriptor ring
    https://git.kernel.org/netdev/net/c/f439224573c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


