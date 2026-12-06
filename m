Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530813;
	b=vc/DckAA4Cmfp/7l4LEUwZUTBYzQti8Q03Ip3ApxC+6TMzd4PF+TY4wu/PLbMMVQNEpa
	 vl1gsIXPLkXLH/z0xphg033opwG2jcghFxBKKeKA5RZ4NDVVrZkaCJYxe7GNQtKSByLXF
	 1V+cGOg/S3mOw1WJIGeeG4IpjLk1sh12wz3LqF/5lhzPkRnJkh3xX186/+JuSCscQthPM
	 Tp0nwWsW9lguZxBAOMFMorntwaDmWSaaAsdbydioOB7F6iOlm4Q5r/HcVF9Abo4szBnUD
	 ldJgl3vG64aD3Dt/8KYMUavdne8pQtiyKlu2Wz7cTg2NhhM41l1owELSaSRWGktzQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aLGuX50pHj7ZNoqJqxEs45sumCpiHkeguxErv+oDZAk=;
	b=UUwc8WNaCFXZameqatlG/9pagckMEViJIlvg+zA4lefI4bPCHtCCiEq9NJi8hlZZVikP
	 6hj7II5j7kP+ZTH5h119HAVusbdXtpjwb2BY/KIUEhXOiCyrhBzCleBb320BY0QljnV0w
	 R/hgXkXd8unMImpAejiUeej0ho6jD45opSQm3A1SvGwpb1tCTltw577hLaKV1NJNh09Pj
	 lyfdJkRhAf9AgKkX0gYVgCAIwwqF8iLT2D042BRWWoQN67XXa8uZjgmn1P8bZDwmouZCc
	 qrIjxqWQW5YgdGn9JghlanedIIXqO/M+LxP4bqjSJIrZD8a+Y5FfoqzJE1QaqQ9gvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFbIuq7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4038D606A32F;
	Sun,  6 Dec 2026 04:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFbIuq7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFB31F0092B;
	Sun,  6 Dec 2026 04:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530812;
	bh=aLGuX50pHj7ZNoqJqxEs45sumCpiHkeguxErv+oDZAk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iFbIuq7ULoStfiFerqUWu0zG8wkTyauKX7W4BMEXOXz9CCvErCt/1JFuGoM1832TA
	 PxwGY1PvReANK2q7jXQf33gBHM6urO6mT18VcH7QKi/rqAc+wNnNwtF8q12YGwRPhK
	 ToMsEJn3WrtbRVlB6Beu9v8bv5F6VKZJLbv84T1wGYbvfmqtkOMsV9U/tuMe9iaz8Y
	 QxneAZBjCl74xI+FaRfUgwl8koSGSwwyt/b5pbtr0ID+CDbYLM2vjYp4e9FhgDVn+O
	 3unHDGRPRwLavTpg759yaZiG+HZIUr/Ou/UFuO7mZxoQRqBqFQ6h3GiS/zhNhMqszs
	 zeXrJ6i1pZfGg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B333808236;
	Sun,  6 Dec 2026 04:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net] geneve: don't announce options that are not geneve
 options
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653081140.2477196.591110570126640000.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:11 +0000
References: <20261127064706.2920854-1-bsdhenrymartin@gmail.com>
In-Reply-To: <20261127064706.2920854-1-bsdhenrymartin@gmail.com>
To: henry martin <bsdhenrymartin@gmail.com>
Cc: andrew+netdev@lunn.ch, pieter.jansenvanvuuren@netronome.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 14:47:06 +0800 you wrote:
> geneve_build_header() announces info->options_len in the wire header
> unconditionally, but only copies the option bytes when the tunnel
> metadata carries the geneve option flag.  With metadata of another
> tunnel type (vxlan, erspan), set for example by a tc tunnel_key action,
> the announced option space is never written: the packet goes out with
> whatever bytes __skb_push() left in the skb headroom, and the peer can
> read 4 or 12 stale kernel bytes per packet, repeatedly.
> 
> [...]

Here is the summary with links:
  - [net] geneve: don't announce options that are not geneve options
    https://git.kernel.org/netdev/net-next/c/1fc8e0431a12

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


