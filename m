Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586406;
	b=F/4YKBbU2uTxGNuO/TrUTJlFEc7ZZKiIpjLva0Trd9F+7hb9Rol3sieGlx86a7xojLeF
	 mbTsBcHeGWltnFr1aAKtrxXyjPabw2gOTdquyJhimnZvg9ZWwjpwSX3TfVNhCDWoGBrfe
	 iurE5ZSbPqwlsTthNBDWmqbR85iE2R7JrKNn6Up8AUEDgb/TDdkqmOiV53hS8jhsd9jPz
	 crDcfzvAqF/78A4rs638IAyGpY6GvEgUzTcIb8QHJbJMuBjBt77hkSSL9X/tel8KUFxOB
	 tulYcvTNw8GmC5LlIbFTsA1+6HsmoDVVpkkXeLueYcZX+b+lCrpwkZRVC8LXjdlv6DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dlMq2IPUonq+pqqGrXNzOXKBFLlB5QOwRprxDeasbFQ=;
	b=twL1wzAf2eNpkQXgPtoSv+JjHkNH+kCTOyHtMTahkqGOX3ygmDUXrMswoy1Vtqu461UB
	 Iw9jfWL/j7Cqpvc6w1iBNphzdWyHictnH6tdZszfBkDHUAMWMjV6YS+k64n96dOVxTZGD
	 R///W6bjpWa+NiSUM3nNCB8Ia/jBY10PwVxEzCABORDWME0PaH8iyw6HXaOAu2pCsSojA
	 5ckHKUjdqqng3ifbGCApQpp0CAGXsPGSndbFnNOMzobqTHoHieHu15Ak0iKn9QQFxURmZ
	 XJkosKH3nloSJ6ZDrg12vNY3tDifNcqbQlQiu66rd196d2SZbP7rsNIypCVkQlKMJKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiC0xzRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BB7606A687;
	Tue, 29 Dec 2026 23:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiC0xzRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4867A1F000DD;
	Tue, 29 Dec 2026 23:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586406;
	bh=dlMq2IPUonq+pqqGrXNzOXKBFLlB5QOwRprxDeasbFQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HiC0xzRdpDRSW8qKOPszeIPH7DWJxXBKAVnRLSIMqclhSXp77iJ4+TsHs1XKShCfs
	 fHbZW/ov/auw+Uk6aKblAQ2Vo6niWDnZVz31WiOgbwPCqIQM4UvMBEErNYbosxHBtF
	 XofpcuTuePLpEQw2+WnfJs8SMDDdDGr0xCezWNomzXwWKwCC34nZOFIGfzoYpA57MY
	 V3WNQFY2W6RfyzPPCj9eX/MNZiXyez9PlZ0Et1mtTkUoqPHGW+0sG3kUMWEn5eXwf7
	 I6XkdtEtT50cV0Byns7xCk7nd/JX3no0sbwlXw7LugzJzLijuc+hIXVqt8KPU6aLb6
	 AAKCnVvpNhlzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DFC9380820F;
	Tue, 29 Dec 2026 23:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: amd-xgbe: drain context descriptor and clear
 skb
 on RX errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179858640504.3107092.1303805250096100646.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 23:20:05 +0000
References: <20261220084606.83135-1-zihengw03@163.com>
In-Reply-To: <20261220084606.83135-1-zihengw03@163.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: PrashanthKumar.K.R@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 16:46:06 +0800 you wrote:
> In xgbe_rx_poll(), when a received packet's last descriptor reports a
> frame error (packet->errors != 0 while local error == 0) and also has
> CONTEXT_NEXT set (CDA=1, when RX hardware timestamping is enabled), the
> error-drain check "if ((!last || context_next) && error)" does not
> trigger.
> 
> As a result, xgbe_rx_poll() frees skb without clearing it and jumps
> directly to next_packet without consuming the trailing timestamp context
> descriptor:
> 
> [...]

Here is the summary with links:
  - [net,v3] net: amd-xgbe: drain context descriptor and clear skb on RX errors
    https://git.kernel.org/netdev/net/c/b92cd2b2974d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


