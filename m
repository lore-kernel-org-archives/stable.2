Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392414;
	b=Wnj8x+GBHGxRC56E70kMjUW4CrGXQGapDdTzZCPlty8mhbqougCCm46zCqonak8U19t3
	 sZQi66AKFHieCnPYIdrW16HUNUmBUY0q5TimApYCgLmaKjR9TcXn5JL7/zbEkgSo6OF6C
	 ANz2Q4KGb1K5LVRetvdJJBeVAxHnGZffYexMgRV2djl8i4DhUYaATWc43iEo1va9LYU+0
	 2WUo8fU20EMegsOzZsRJtnEHUUt7WqRsV/Hz0qV0RAII97XbXPFUJGcTn9zosf89C9DoU
	 AGax0pwwDZPSLwUT1rV/l3e5yFoVwQwsTUp38gxpvJCRAhPxRFoqnp/cJsyFyGXH5Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wIOH1232gPATOOviyQBOfdtpI7POQzr1F2V3WGRFztc=;
	b=rAOFTFqIvILZzGbm1SKNBEWKEZaJI9VBL+YjLf3qUrI0CknJOqZVIcIyQ74SX8nx13Cx
	 7auQcG2k2YQUMhTJSXIN9S7SYsy24Lr7aqaIwdTinkdWStIxTxOgmJqY0fo+dymAWTxb4
	 PVb9R9Vz7h4ECFOKG+8RqpEmggFOoKy81tUEkvbZMmMHVw5gYpCmDhkIohl3mUGT0zAsa
	 O43ID+yr1xCdLSkeGXiI7et6QUNQ3ct8NcRmVDZsJwS6V27IoV0wz8GkBuiAxaPLRQEms
	 +clU30Tf/Ka1tzVaKiZAurVrJQOAD/nxVS8gZeBIz8BkRvyt7CZacqwEG7AfzfO3sdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gPVGk/l0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C70606A33C;
	Wed, 16 Dec 2026 03:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPVGk/l0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FE51F01569;
	Wed, 16 Dec 2026 03:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392413;
	bh=wIOH1232gPATOOviyQBOfdtpI7POQzr1F2V3WGRFztc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gPVGk/l0PmDEOzLpgcZj3HJVKK6ktzOpNLMm1i8qfLuRxp9ijkCAKfTbvfRB3BHo3
	 vzTLYIt6kzKfNpktZAbj9fl01uM0LjUu0Rqt8BZ+vqKc4ftnN7Yx8ZIDaQrcAW5EuR
	 aRfOaXBhS8hNaqXK051LsjKEMMIbH2ygC+PIqjIC5GXbgLiC1xGFvDBP0lndvekIuL
	 7lC8/Ar6+B2LF7nNjOcERW4sBd2MVebtn34BWPNq6QYeRzxiJau1XU1DTYLX5Eb8Pj
	 fhCMeCNoLym3pJ3aYFgumWK1bM0HvD5XDcLfvMdNIDbinn+OxHPT3Nxy1JP+IL51Cl
	 OoWlMJB6UJ6SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC5392ED48;
	Wed, 16 Dec 2026 03:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in
 lan8841_rxtstamp()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739241214.837537.14322469758047794989.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:12 +0000
References: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
In-Reply-To: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horatiu.vultur@microchip.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 20:24:43 +0800 you wrote:
> In lan8841_rxtstamp(), ts.tv_sec is a 64-bit time64_t loaded from
> ptp_priv->seconds (s64), which tracks the LAN8841's 48-bit hardware LTC
> seconds counter. When combining the upper seconds with the 2-bit seconds
> field from ts_header, ktime_set() masks ts.tv_sec with ~(GENMASK(1, 0)).
> 
> Because GENMASK() produces an unsigned long, on 32-bit kernels
> ~(GENMASK(1, 0)) evaluates to 0xfffffffcUL and zero-extends to
> 0x00000000fffffffcULL when promoted to 64-bit, silently clearing bits
> 32..63 of ts.tv_sec. This corrupts RX hardware timestamps on 32-bit
> kernels whenever the 48-bit LTC seconds exceed U32_MAX, or when the
> wrap-around adjustment at ts.tv_sec == 0 subtracts 4 to -4 (yielding
> 0xffffffff instead of -1).
> 
> [...]

Here is the summary with links:
  - [net] net: phy: micrel: avoid 32-bit truncation in lan8841_rxtstamp()
    https://git.kernel.org/netdev/net-next/c/ab211e4387fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


