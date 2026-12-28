Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501206;
	b=h6+89P1UpGQ0Yc3Csvt03nwxGAZkFJ2MO4I+HPoXvpX9VeVQntW23Ps5OmX3hhFbtnJf
	 nvL6Hom0KDAG7YEwqnM7sMwrV3H1oFFVOKZ+mLNuqyfOLJum9ErK1VgTwXpubsrPJhb6n
	 P0bp4W/xvLO8lRwBPpIDEcAmIQqCPSJ9aDFvqvI31nGrzLKUquTs5HsbByZL/T2/8q3w5
	 Yf1izbile9mGPL7L4lZEB6asd1Xjs+NZX2w/x3L8GedcL5Y4c5PRyTkis/j1rgnEz5Ve1
	 L4a3Ea+hO0RvRLZgnxTTzyW5SUzhWDYdkGtVkcYDkJJ0gioypFGYH0FStFIhNxRN8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nNBfGltfRQYtssyKCkQIgUp2ex+cvMOrqwkPqcDItGg=;
	b=2RDMSjRQsieI/8oxhmy05txyXXk5smTm8qMpFJx3EV9hbIMvBOzgqF5jFYoBiLdSaYe6
	 9HvHyVGU1spwWnS37Pp8Zy/IFSBDM/C9reYxTXsugM1AyRKpO9CUP+6UC3aCgeLqZBOiW
	 NjLimPJZAwUnoBJd8yz977izWBrGkvYN5AysdLb6I02zVuXMh210UoYaiPCPEDlEOBTDv
	 siYzgZ4VWsbyD0DbwTrMpGUHUH5qlXyUs1t5xP0nx0xOvxQNB7Fx8ExSOT5ZGIAH4gKb4
	 XTQnCOkQpcRQ/O4Ltz7ANtPFxGbWqsQEMejZ1DA9fHYODoIi35QZ2cdpFSE1o2Hwa/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUCbDq32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8461C606A31F;
	Mon, 28 Dec 2026 23:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUCbDq32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A521F000DA;
	Mon, 28 Dec 2026 23:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501206;
	bh=nNBfGltfRQYtssyKCkQIgUp2ex+cvMOrqwkPqcDItGg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UUCbDq32dkx5x81FXbv+l/itkNxKSWY0UaJivWUOyFEiUd3sStdSdUwJK9QnBUAeh
	 aNnIJdhr17e2ffFSnTtmKKeYOzo3ZFtxp2wzhPJUI8MCPHsmlK+ROrfyPuQ/nNQNMa
	 wCBqjIxVIBXMjvPiWnd9rNeA/vST82AijJ/Hu/GRRo5VBsD5e2Qy/ukYyvHd+lhAmF
	 ZyP4WFdCC7VdnH037/GLY1uvQeJ7AXoAAcr3TLd8ExBTDCs84LxCr1ZR+QpA2oXYss
	 BxM81CGsJqHdEZRoPFPTp6Bf0YsLxWxgfQGM1Y5zkaRpH4tZYmOKDmZWX7lvX8yLvl
	 MM5BAxx5P8+pA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D58393106A;
	Mon, 28 Dec 2026 23:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net] Revert "r8152: Use BMSR to detect the link state"
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850120454.2065759.16492729939769862892.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:40:04 +0000
References: <20261221024059.3427569-1-lilinmao@kylinos.cn>
In-Reply-To: <20261221024059.3427569-1-lilinmao@kylinos.cn>
To: Linmao Li <lilinmao@kylinos.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 nic_swsd@realtek.com, hsu.chih.kai@realtek.com, mail@birger-koblitz.de,
 vladimir@vtimofeenko.com, sashal@kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org, linux-usb@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 10:40:59 +0800 you wrote:
> This reverts commit 85b4bc79dde77aadda0929a22f3532b208a3e1f8.
> 
> With that commit, the carrier of an RTL8156B never comes up: the link
> partner sees the link, but the interface stays NO-CARRIER. The commit
> turns the carrier on only when BMSR_LSTATUS is set, and PLA_PHYSTATUS
> only triggers a recheck, so the carrier stays off if BMSR keeps
> reporting link down. The reporter confirmed that reverting the commit
> on top of 6.18.68 restores the link.
> 
> [...]

Here is the summary with links:
  - [net] Revert "r8152: Use BMSR to detect the link state"
    https://git.kernel.org/netdev/net/c/0c82fd813518

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


