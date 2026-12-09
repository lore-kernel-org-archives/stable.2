Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789406;
	b=p0hx/CbbT4RkqHgekeEO0Q+HnWYwHkXed3l8iGQpfCmXGkT5bykKdjDeN1mSTiNlewJc
	 1HinkvKjIDO+OR03HFCV+b77D4faIWxzsOICqTpD5EzSTAvK+9Iyerlhj9kJTI3h4dBbD
	 5z9T1oVPb2Z+FcMDVV0LeRjUjZ2DRMgX114p38RqNx8yLLsj0e9lE0StRJYH/XJdSmGfk
	 s4FPNeaXOk2pzN1IoiWRqT9MlaG0J7uJCT0F9Q+uQLf8WWwzj23D0KDa2vme0T1Z5RSjB
	 Iy5kRjzWfUOeuu0tjRQ7gR32GL4rxDC4wqAV5e4rORI4W1u4Upd3dLG5kvgE/1ryhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=F063P+Y5QG2lcXQHerXntAAFmMK2gZHQBDkMujC/sEg=;
	b=QF1GFpBBgoSqA57qVANuamxqHjujbmVD7jqjIFZzoiF5YVFyE6eB6GHz0ndGtoS7SVHU
	 qk/Y3aIlicX2af8Syr4mjhk1T2TxD2RtwLIppZDDHuNiiYSa4/5vS70gCB1eHC8pumLgj
	 LunwaGJUT49Vkty1fVjAcojIUg2QtV7aXaLsaltsA8zuI9e7eQFK5UPdz54IDuHDzHmFO
	 qzi41N9zUoFfVlVd3yCxxuDKzhh2SrlntWnCgBwQh0h7c68EzFEdbYL0yhLLVbnc5vQ5p
	 FZda1DxfKZvAqaq2+5Qkg0MyH8D3qCBZdu1LoW++cGjdXC9QeKVVNrV6e6qk5+UkqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hglp52Md;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBF1606A320;
	Wed,  9 Dec 2026 04:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hglp52Md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271B31F0092B;
	Wed,  9 Dec 2026 04:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789406;
	bh=F063P+Y5QG2lcXQHerXntAAFmMK2gZHQBDkMujC/sEg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Hglp52Mdnl9MmUVcmkBHmni6NxkNxMiKRTatiu0bIFxdwBbM6VkHGMv6Mtnt1h5gr
	 Wc/ad7Hu1PfBbB62QCM6yXTZbDK0273J6ULMKBtkZEKipc60+XaDVpea3TGtAIJhVd
	 T6J5hSH/4eZqxCStrb2HMsdEYee1ECqb8ixe2oc309x5lZcI9HI/KGEJHFur7IS/7P
	 nFT+BrVJ3uWzSJrQ65XS0+2aIjmlIYHFe4yl0d8siMhqbCV77cr/j7h6WFi7zxLDgM
	 mzgIHHqJ6oBK03A1feGs35RZKT43zR1Lu+YBEWACCqyQMUc1VzwTWuNNWc0aB3025Q
	 DysPYRoRVZ4aw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAC13808236;
	Wed,  9 Dec 2026 04:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net] devlink: fix bus name copy size in notify filter set
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678940490.1613294.12879302691751872631.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:04 +0000
References: <20261201-kbug-l1233-v1-1-e42766f6d4d9@gmail.com>
In-Reply-To: <20261201-kbug-l1233-v1-1-e42766f6d4d9@gmail.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 01 Dec 2026 21:43:25 -0600 you wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> devlink_nl_notify_filter_set_doit() stores the bus name and the device
> name in one buffer of data_size bytes, the sum of both attribute lengths
> plus their terminators. The bus name is copied with nla_strscpy() using
> the whole data_size as the destination size, and the return value plus
> one is added to data_offset without checking it.
> 
> [...]

Here is the summary with links:
  - [net] devlink: fix bus name copy size in notify filter set
    https://git.kernel.org/netdev/net/c/4f9ee510c55e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


