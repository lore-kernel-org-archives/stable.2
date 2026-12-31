Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745418;
	b=ynAlONWG5eU200PftpifJHQYxGpniETbS/YlCKfM99l0R9mUPL+98avH4wB2ib5C/uwe
	 l//WL6j2cPKV4S5djafcy0jkHygk9nPzhgCKURqN0NjPmzpU5gDTUXWR6s/BPS6CXKR0D
	 ZCOizGAf+CIsK1p8diPYvewXZUifWCHySWrUCDsGKj+uiK7g/3LYSVpL5WYfthP88X0D8
	 ga7A5HjN5Zc2/LvT2zI5vCKC1jhKt41W3e5kPyRnMeh5xU0L5avkjpwD4ZFV+DRZY2ZUd
	 bs+JJGZEUsf9lgT7kn5blOyqjKxddNTC7SYELMK7nV3EpMytvttpMGGXohpVLmkMcAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745418;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7JlgFiONiGLqIys46BhmLDXGyKzGossDfy7NiLDtibo=;
	b=N3ShHXZnvYraK2xu37sr2L1efgkP9K7NjFtYOM/XfoRrWfewnhMNz0X5scr5CgrDLQn8
	 OsW7spyqJ89ah9gzeL92DimtI0+9mZ1zDgmDFincn2/T4LK+cCsZs8pjEmB0P7zfCRekB
	 x/UuJzGi+WrbWoehIRGaR++1hCcG7CmLXZGs300BG5j6PrKM/dfCPm//kqBsmoOjgpXvT
	 BmjIIq7gysKYp1BozWWEOhxDn1cXKdvoc/VrttT6TpO0eBmb13leofG43pnYXlwtkEImZ
	 q/Cxx8AJnNrM1qasy8PWdZoNPP8VISdujeY0ZDKS1q1J77F3roarE0f4wT3SuIud98A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffpxNz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D4E606A68F;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EffpxNz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4041F000D3;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745417;
	bh=7JlgFiONiGLqIys46BhmLDXGyKzGossDfy7NiLDtibo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EffpxNz+YDCw6k5fhNWW0MmkCnFUIGDY5spHm0oNqcotiWX1Ay9ukxJSk/ikfK6O8
	 LqZd4nGoe0TJ0prhC4Dat4RaWRt6A+3La5baxROhA0LjE/SOCVnp72oAD/0BgFRzYh
	 8ljBjA7MdCHhGIHoz5ZNdrBe4vW/jnA+QSYuwjFmqAiHjUoDtu4qQyPshitrTm4h56
	 ptB6kqDoy2YJy61Rz48yAIfMMELGBOUo5WRw1OSPZL8EFMgUYV6lwTu6BGwJogbwpL
	 iNKSKvimEb50d0aNK/3wFG4smYr6pBB10siVJ9G0m+OLLWVWMOuII++YcF0w2h9A14
	 dy+PcWc119GBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C6D380820F;
	Thu, 31 Dec 2026 19:30:17 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: xgmac: add missing dma_rmb() after RX
 descriptor OWN check
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541628.4157065.5965071878054030299.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:16 +0000
References: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
In-Reply-To: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
To: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, muhammad.nazim.amirul.nazle.asmade@altera.com,
 rohan.g.thomas@altera.com, jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, hongmei.xu@oss.qualcomm.com,
 sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 abhishek.chauhan@oss.qualcomm.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 16:59:22 +0800 you wrote:
> dwxgmac2_get_rx_status() checks the OWN bit in RDES3 with no dma_rmb()
> after it, and since commit 903db046d557 ("net: stmmac: xgmac: report
> L3/L4 filter match count in ethtool stats") it also reads RDES2 before
> the check. stmmac_rx() and stmmac_rx_zc() then read more words of the
> descriptor, such as RDES1 and RDES2, and the packet data in the RX
> buffer, without a dma_rmb() in between. Documentation/memory-barriers.txt
> says "do not read data until we own descriptor", so these reads can
> return stale data.
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: xgmac: add missing dma_rmb() after RX descriptor OWN check
    https://git.kernel.org/netdev/net/c/3742f6f18e9a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


