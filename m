Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638206;
	b=dCSaesOj4Gu30FMM+ErPezWp86fuZD6RChynLchC4tuA65hoeIm8pdTl9OrfBYktcs1E
	 EFKQ60xkUS7SmQX1xBPOKfPQzjvfQ2mmz0Kt63RNmtHDqWDS5oKozyJris8AlnBgdAu7s
	 VRNJw3zfwPLQ2nKONEYb+yDdnILOX/JjHHUCcxBFTGfdYwpCSV92P4Ij7j/dC9ZtwGpXt
	 C/EjIaBvZaTITRhHrKemoaolvWngfQw6icDzDxLfZk9hNE7Pdq+yNg/VSZRybzXRrLlCy
	 VcCS22wzknF8g1QE1D1rFMx6xqVRN/a3EBy0Mw4fdAgsPKjcjW71kwZcLS1PZaKZc+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0hk1hYsq5OAxJh0At7NgFr+YhPhzPiSVS4N2v8qDYNY=;
	b=pEQ2RmwMrNziCo/WcBqQO4UgcqYzGLredahc/YxudgUMn1a5uiN7axVFVEzZ+TiBHrnF
	 bpBTbpNKO53f7Xq/e1+3WzLBLpHTN5xr2mMNcXRbp9zN1zAJ6rfTchtLiAj99oHmNNs28
	 d0o16KonUoQ40AlMLUbt4DWaneRC/EGHB4WSTuHGbAZPdwffDeANeFQq8w42qmA3+sVxV
	 Kivr97taquW0GF6IimpDB+1Z92P+ldxnQ7IYVRyAOiEbDX85ptT2luSbeKy8kinKxWGyt
	 9/RusZeKo30nfDUQzH1yzcajXJ6zBEQrn5z1zzTvNFoEwQ3IRB12B4IELm7VATcdd0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU+Ky82q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F34606A326;
	Mon,  7 Dec 2026 10:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RU+Ky82q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D341F00936;
	Mon,  7 Dec 2026 10:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638206;
	bh=0hk1hYsq5OAxJh0At7NgFr+YhPhzPiSVS4N2v8qDYNY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RU+Ky82qoMSn4DxBU8F6U6s5cLQPoCNx6oRdfhh0jpUfXcjGzCPJzQWvAprYbl+Ps
	 IQanrlhR/mVPNzq1hiwQHJc5sVRJe+QSfwnvXo27b16/Vu8Zjtrb33aCds7bWVn7q4
	 Y9lKxbPPG7YfqVMmd4+bpHw/2q9kfSC59KFNa5VvN+X2CgANGJmMKtfu/B37E/6V+V
	 vzWWVm0XB6gbjcQPC2VmMEY2mSV38jmiR2r7w0t8f6AGpVAer7r1RGRsGQvDmS1z0f
	 JacjK01HBtYbRry/FcrqDOIRhZtpVw6ior9N+HyE865ZsN3zq0Gf32/7ASuMTuONFt
	 394PsxJkUTT8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AE43808236;
	Mon,  7 Dec 2026 10:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] octeontx2-pf: propagate ME IRQ registration
 failures
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179663820517.3548001.1199094595704879343.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 10:10:05 +0000
References: <20261130134151.1412009-1-zihengw03@163.com>
In-Reply-To: <20261130134151.1412009-1-zihengw03@163.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel.machon@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 21:41:51 +0800 you wrote:
> ME request_irq() failures are only logged. The next request overwrites
> ret, so SR-IOV is enabled without its ME handler.
> 
> Return ME errors like FLR errors and unwind all IRQs already registered
> by the failing call.
> 
> Found by LLM-assisted static analysis. Build tested with allmodconfig;
> no runtime fault-injection test.
> 
> [...]

Here is the summary with links:
  - [net,v2] octeontx2-pf: propagate ME IRQ registration failures
    https://git.kernel.org/netdev/net-next/c/89596bb5d154

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


