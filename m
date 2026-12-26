Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312206;
	b=Mj/MPXtts1xNEg/Uacvqr4zIDJ/v7EgvXryg7/OdCtvrENCeQZfO+gEIJui41WCwHlJN
	 8WpyBwuXub5JabJFUkCVLVMWjn3wkDrAHx7pfKgvWEfpRd9SdywLU9F1sBBN94pZU9hhQ
	 ntM0EEEsEuvzc8Zfa/CNHjwHJzBfvSMz6kQjcMt1DFh3sQ5mOs31pobz6AM7eXCIiO98Q
	 zOaAlEzK2yOIAYvj62oBKEjdKPJnxRjpRA4lRuc/bao+r2k9m1b/1fWv6Ae+dvshyjDtJ
	 b8TT5L/gJoFtLaw5cabGfbNzIpGTfiXort6WxBmQVxGUvG1YWIzE3uUYFWJ5YJ3h/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=I4b74ZXqT5JMBpYMpYCm3tjl7X5uvoyTZ+ufP5HH0f8=;
	b=39cmZEz4HI62NwGCKUp0N395UgjKmtL7eQ2GUcgbKaxrvNIc7ONKPgI0tq4nYuJOt6bz
	 rTOEgAyio1VyrBCZ7gxSheErST1ePQdD+mHsWpS4mkIeJzdo4HL1+gEcOf/syGlIjUDlz
	 CKKQPepljj8xcOVqpakDYMWAHEswGQ73F5sZ7v3ngVxDnhRaJUx/teimuXLkv8FZY4/r/
	 GD9uPxiyM5yW1oKzo07TltzyxBSrIBuVbmh+TLKHPA9RQuBBh1DimdnoVR9gEUdSz3GJ4
	 5qSX5XBY/JA9mp0LUZPJn9tgJEkAh/PY8VskAO0GG2U9Y8p7sPZMeTaiZtEzjTaRTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx+8yAuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA8D606A31A;
	Sat, 26 Dec 2026 19:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx+8yAuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04CA1F000DA;
	Sat, 26 Dec 2026 19:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798312205;
	bh=I4b74ZXqT5JMBpYMpYCm3tjl7X5uvoyTZ+ufP5HH0f8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qx+8yAuPhEJVlNLrjPdr6qyFq3KtF/57wXl18gIdkAhjzih+5q0KS4D2GpNmZXCDr
	 wVLvVJZPt7xwV4ZsIDTZ/AMyw6AmPSQwMO6xvfsNcvvLiu7ZGLz4hj1bqT6xrHzGWs
	 C3EOoattOvXIOaQfl/3fqpFsbT26tpMUhpuL35am6Ik5mvTsJpOQsh71kbpVA8VWeM
	 UVkAGLEyYqgrMzBp58G0JDVP9dW4X9tFMFKAivO9QWDGjG3MMCQSbJYMygYZ5GxlTz
	 X4zfNnpRk2kc5ZlCTdQITBHnhzfjsIZoWYQCK86gFMNKlw95F/2+K2OwB1C3rQpLTO
	 SvFBBsa4StMJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C1A380044F;
	Sat, 26 Dec 2026 19:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: lwtunnel: bound the headroom on input
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179831220454.1000550.11934224750287516776.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 19:10:04 +0000
References: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
In-Reply-To: <20261223225613.1998114-1-eritque-arcus@ikuyo.dev>
To: Cygnus Qiu <eritque-arcus@ikuyo.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com,
 andrea.mayer@uniroma2.it, willemb@google.com, horms@kernel.org,
 david.lebrun@uclouvain.be, carges@cloudflare.com, netdev@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 17:56:13 -0500 you wrote:
> lwtunnel_input() can run many times on one packet: SRv6 behaviors strip
> headers and pass the packet to dst_input(), and its route can lead to
> the next behavior. Nothing bounds how much they strip in total, but the
> skb header offsets are 16 bits wide. The recursion limit does not bound
> it either: one pass can strip 24 KiB.
> 
> When an offset wraps, later code computes a negative header offset or
> length, uses it as u32 and moves skb->data out of the buffer, where the
> kernel reads or writes. An unprivileged user can trigger this in a user
> and network namespace, and a remote host can on some SRv6 routers.
> 
> [...]

Here is the summary with links:
  - [net] net: lwtunnel: bound the headroom on input
    https://git.kernel.org/netdev/net/c/79f976e8d1eb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


