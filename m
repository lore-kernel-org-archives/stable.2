Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707406;
	b=RxHWAD6qCNMJx8bE/OeKrd2th9jlck8EBRZQJa2NsNKCtxzpHN3JmMJiPaFCxRKt0Xop
	 PDVWi2QTgpDiZ6kWovsA2+ui3lAaBeajwdAEeymzDXOSzZ/ZyILuXul45k2T9SbTH4gIJ
	 zNNsCbp1eRyo1O4ZDtxCpT4Yd01fdGDy3z6Wy5N4fNzUCZTmQRLGuh+PAVNHsyvshaPcw
	 UYR2CoIQX7W11RoaInYCrS1qZjT13nktjRUOV0HPFexCCiX3kEW3n65FhMoTB/eLaaPnu
	 YdHE2teEh7ekjOmHcMzLxpW4f62m4BnUETgUyk0CuNEx5yVhMhng5QVaECXbqXV/F9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TWSi5WgHEUaGkDjwgV62nrudfTZCIG5WHFxT/GM+7kA=;
	b=dWTU32cLL9uMjTsPISliYsk5L1EzFqgGT4BRCNPiCR19x0TSSTWXdb/p8dF06Xb+AkXx
	 5GAQPGGEeAuYZnBguWi5knzJEs5sFqyyAgWc9Pj+tGQZ4L5fxBxS+Y8HzdgIQcXJh2zSX
	 qaqHgOYCDd+B0aBf3ZHoDL96HUUiDPdfhiMwpZl4XIeP2EqJ7lYrKUUAexESimBX6/595
	 OKXuUXd0K4ftiS6QfFclushwRrFKqPek2n0Zz1IPm160ULiHVbIQ2Wu/R3fT+OKJc70GP
	 AvFlSWHG94JpACC2jxRlFJ7RtdAaiCbio2BpMT3GqIrNlWRcZsxF0W98HkiqNHl+TjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akrx4J+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2604E606A32F;
	Sat, 19 Dec 2026 19:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akrx4J+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39971F000DA;
	Sat, 19 Dec 2026 19:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707406;
	bh=TWSi5WgHEUaGkDjwgV62nrudfTZCIG5WHFxT/GM+7kA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=akrx4J+RYVWbHDbTJJkIGAFrdZ+9D21lGmZ7x9ayQIYuonDxyyOeiLCc4lNynCt3M
	 C4KJncwKdjLse6dt5kRYQAIJuOR+FLwmM8E5h5fXaaANrkaX896JhR/HVWLY0A352x
	 cLTHdnrkA7C2Lci/HhKtOfkmIbXsQYTxr1jr+uNWaNwVyxg6Ys6Equm9vKlqJkDbiS
	 M7nMYDfg5Tbje5ogiWEKgy3S3RswtfpwuSl8A4YwaroQLlgW9+bX1YUR0XgiCLoM1P
	 xDNVpGAJ/36PfQH9JKyFpZKc/GjRKUoLfbCo2+aEHit0mn22RAlN7y6gzGY43K6z8Y
	 gwutD/VXtm9XA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D1139D0C3A;
	Sat, 19 Dec 2026 19:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770740476.2441635.1640233862733791018.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:04 +0000
References: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
In-Reply-To: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
To: Alexey Charkov <alchark@flipper.net>
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 roger.chen@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 16:32:26 +0400 you wrote:
> Stop the DMA on shutdown, so that it no longer writes to memory once
> kexec hands that memory to the next kernel. The Rockchip glue driver has
> no .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Put the shutdown logic in the stmmac core, behind a platform
> wrapper, so that the other glue drivers can adopt it as they get tested.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
    https://git.kernel.org/netdev/net/c/cad0165f760f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


