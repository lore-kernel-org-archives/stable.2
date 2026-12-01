Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094006;
	b=0ODXFVY8/vFJRVARuHxMjigLWnrgvI6NCGqAjFi6QQnKNJwHOQT7TatSfp0/tcC4JjXz
	 Txrz2tpw6dBmEDg1i0Wu1+vZ0ao4Z4WcW7IERHvspVYGK2zT68Ml6l8689p+4lL65SDYQ
	 gqALHvj9L+zm07nu/tvLCRRfddi6d7CaU3IbynDDfgZgdr+2918Kpw4Teb7z7V842TFxU
	 2XL2QlDqBIhNS5AfByj7grA3MJJuvhW88aNvL0rqC2y5lDtctCJ8izbv+07+V25TFrgN0
	 VFAgKmYXc8qkXQ9pfi7fxK1id/A+RDbAK13Kyc8C1ED0C73RQpRffSbC76cfZCS9qww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jjXjlOlc16K3FywYC3XgdayiNljRKVg7jdNe8oz9nX8=;
	b=WzNxflcA4wOPnLZaccQYfO8Mtn9Jgca6Mhp0ayWTvKDUFMGGg3aFpTYoJla0vGEUrlLA
	 E4DpXJdL9RCpMWroJBR49cFkJwC3GTvakP291qYXiwmbfZtDVCn6dXLih1Tv9+KCbpARp
	 xaMVgmcUI41wRSAwQoUnHLYs8+z4A2NYMAZ8ZSQyftaHSfqKavmlapOBP1QvYXd6KSkNZ
	 ympc69UP4rLC1PceIaMBbEVLngKuppQZl6O3wNuRa8jA9czEPzQPS+YAPwzsWdLwjn/Ov
	 K7Tuzv6hvOzLgASCn1pchdnrfXmPFy188WJVPAiPqd8v4CLYmWewqWc8b1e2Qpik/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4gPKw+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1475606A320;
	Tue,  1 Dec 2026 03:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4gPKw+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4571F1F000C1;
	Tue,  1 Dec 2026 03:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094006;
	bh=jjXjlOlc16K3FywYC3XgdayiNljRKVg7jdNe8oz9nX8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=G4gPKw+sCpqb3TrzamMDp6dIoNqVo/9JmNQo143rjvJZNbhodk5wk0Hq6U41ry6De
	 bTu+rBu3R0O0RsRzrvipqZYIt3oq+pclwaxrSZ1tmfoQDPD/WbLRuEtAliozGLx/zc
	 kIxisich6T9faN8mW3Va+AOdYjzBJq34iw8TWZICbQ9YgvK68Tkj4VBz4BF2CghzNP
	 IXFpnJRhkLlnwVLoeGzffUHbzgvtB/AtA8VN1//pdbPIESIqDaUNK0LIwIs0IKdSCx
	 J0pIHUvs/GuC2OCFPhy/6yecQMarGXL6ISekgJ05Cs9Hxpt+nuNCTVUwLs7rdh1oeP
	 QgIdyIYkRngmA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3482038068C0;
	Tue,  1 Dec 2026 03:00:06 +0000 (UTC)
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
Subject: Re: [PATCH net v7] net/sched: sch_teql: unshare the header before
 writing
 and fix retry strip
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609400494.4152033.8046308760411366428.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:04 +0000
References: <QDISC-6HS9.v7.r0.20261123194720-1@mojatatu.com>
In-Reply-To: <QDISC-6HS9.v7.r0.20261123194720-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, victor@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, stable@vger.kernel.org,
 sashiko-bot@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 04:49:04 -0500 you wrote:
> This is a followup of commit dc4b95b8fee9 ("net/sched: sch_teql: restore
> skb->dev on the slave failure path") as reported by Sashiko.
> 
> The issue:
> teql_master_xmit() writes the slave's link header into the skb in
> teql_resolve() and on retry pulls it back with __skb_pull().  Two bugs:
> 
> [...]

Here is the summary with links:
  - [net,v7] net/sched: sch_teql: unshare the header before writing and fix retry strip
    https://git.kernel.org/netdev/net/c/5e3ff7927b61

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


