Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711007;
	b=ZwUh/r5LqzZJyggcUlfrdtOPltNrbr5WvuHLQcyLyI9Z7r2rf4yyqz5D63tzVFUzA8+S
	 I4vSf9FKUZJCTfYUtRhmPDGTQbjWCweebNoqBbg/GS6wtGeGVV+EAh3OXbeAj9pM+CPcN
	 s27RYbLO4WD4sAEYqNE+UrQFr4Y4fgYTkilj5leu1J/dec+1TQEcRX2IW0iRmmyl+Ko1B
	 MHaxrTOIgu+AYnKW5UCmhC/tW1aiMukwNkME/wyQr57dCX5LEfNJ2YX3A6ROrtLaCaupH
	 h4IrGDlTEwUoem/dPI47oOk6B9CQb63z85SjxUL3ChzZ/uCCI2HfSxsEmF3TSGPv2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PAnKvtbY+prp51fcmvYY1ouet1ENI1QFkFr0k7Fp7OY=;
	b=KWb1N9rsATY1tLEZnv7XaywGoUuDpCkK2FWbOS/VvoMb1dhDMeeEkg9Kfq/t6KhDgig1
	 4DtbWgm2ZvVXy4+51bWTaqJ2DK3g+ZJ3OZCQpunbPCSKcfWBR7iGQ29uw83qDxqbO0O+8
	 HH6hm7lyn86W8+uquY/rCkZlnmONcwa5XL/OCPChYzZPRrLqLm0p8joxeYJckh1fgDm7s
	 We98sCk+ZJTQ82Akgdzvnvmeo7KCP+2Iu+hp2ceGPhV120YR1MfxLcXDFJ95aDQaUt4cB
	 cZwvJX4XxD0xl/igJZPsaGB8Impi7zD9O7GK0li7+1AfNaG1nnkZj3UuCGhuC1EjavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obr7kuKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E972E606A32F;
	Sat, 19 Dec 2026 20:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obr7kuKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1391F000D9;
	Sat, 19 Dec 2026 20:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711006;
	bh=PAnKvtbY+prp51fcmvYY1ouet1ENI1QFkFr0k7Fp7OY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=obr7kuKBAqnJXn3U8FSdZKJAXimZeXaCJifEl6GCf8au04EACUnjTb+IPEezHPog/
	 M/JC9soLNi+IrPosLaG7h7Ysue6h4j5XYhWpOHEz8lKfhLGBfNBsew3pAc3rS8lPsu
	 hihUEvE+AMI06pQxVBN94ra8f/CaF76TZJ8Ee4rswYAWIab5h0DKrppXGpBhvJ1T2V
	 iJ0nt7QAWQ5d7SU0ePGD415KZZUauWJf/KSRGJVL2YZfIxcBCMDMY1M2uKg3N0cNfe
	 71YY5kLLvxAPF1jl2Yx0mQe3xb4nlEIPputLlTr0N+qA/R3kp5PXNxDaqT7UPNw1ES
	 It1NDrIpkL8FQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB9D39D0C9C;
	Sat, 19 Dec 2026 20:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: atlantic: quiesce queue wakeups before
 stopping
 TX
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771100527.2458928.13956742860541999949.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:10:05 +0000
References: <20261211085922.1100692-1-hanson.wang@ugreen.com>
In-Reply-To: <20261211085922.1100692-1-hanson.wang@ugreen.com>
To: Hanson Wang <hanson.wang@ugreen.com>
Cc: netdev@vger.kernel.org, sukhdeeps@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 11 Dec 2026 16:59:22 +0800 you wrote:
> Changing LRO while the interface is up can panic in aq_nic_map_skb().
> A DXP4800 Plus report captures an IGMP timer transmitting on one CPU
> while dockerd is in aq_nic_init() on another:
> 
>   aq_ndev_open
>   aq_ndev_set_features
>   __netdev_update_features
>   netif_disable_lro
>   dev_disable_lro
>   devinet_sysctl_forward
> 
> [...]

Here is the summary with links:
  - [net,v4] net: atlantic: quiesce queue wakeups before stopping TX
    https://git.kernel.org/netdev/net/c/d830c421a75b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


