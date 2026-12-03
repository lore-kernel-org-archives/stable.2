Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273411;
	b=N8gkawefmzLgXQJLrbRHg6Xsd+pS9Bfk/VBUBUl04v9EbWwmH7CAC8BR4cRq22wdTmYO
	 w6EWU6Z+JBYLzF2U1trQVzk241nYF8Vkde+EkzONNc2U6JSC1840AKh/TRudmi2TZ8Of+
	 xn2nTOyab2Gza2tGLZjDgk+O0MLRcN7YZ5Gg9jIvExHWuS7s3pvOStauE91fGDMZTCioi
	 P6ETiwlvAoC3LZx9a4MRbgYjTo6l8Lyl5sPtWO49HVkxGjHCqvbGa22BHo5+FyWT5TENy
	 5agTAZQCto0CWIDGjJjC1lj5Ac8W8F06BTpQzey7IXRE+Tf//6JsGN4B6aEvXgC1fLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=k2Zbjj9s+LDzHuK0OvsOUb7mbuOFAm9B+/N5fpEddhk=;
	b=r52ceIPi0QigNPEJeW4PEvehdROzB23HHYSJAu1UNvqeMc+OkIpRJ4Z78I8qQgTNPq1X
	 FP8GPqgHuADbXwYfHWed21TYvpxq8viOPao8iKaQInBLMKpuCmTr6wvAu8phcGmsvxO0t
	 otWGVVoly50cqOePzLVMfToo2+HkCHyYoaHt5jGafsSFoFCDU82H32n3H0KCkAKdxZhQC
	 EroKUQEIiIF9R3uh7lLB5j/tQHK1PS2pPJ2aQkDGmJ6SJoIwZcM35J4ScmsnkUmrE67Xt
	 OOfYZFqwnIHhJWOpxnWWr9L/6To75RZe3wZYIA2IHGWOxYSXgZGOPy14UQXeWEiPzBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bahlvCNv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693E7606A68B;
	Thu,  3 Dec 2026 04:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bahlvCNv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040231F000C1;
	Thu,  3 Dec 2026 04:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273411;
	bh=k2Zbjj9s+LDzHuK0OvsOUb7mbuOFAm9B+/N5fpEddhk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bahlvCNvWYYWBcpCXI2rWAF4UMMeov1yPvwAh5KBkCibJwqaTTdDic7zYzgqCRV0m
	 n7zYq4hYSVuotLYh2nM/Pc+vvbbvBYO2MNvyFzIxYQdmPvRPsdcUbdRBYqLge5T/LJ
	 CLw/W58ZBXbhRtvys0yjz97d60vpwP6hmaE2yKDUPR/OsVA41fem73R4M3Nq7yzuH4
	 5NukrfQcEWcs/t0SeZMe6pDCmnZru2c/tgTc1hT0aRibTIZpvIz+LkUV56bybPuUU3
	 XwTiJJ8awwW9o0yClHmwCoTkZsSyJZY3eiFs3hdSLeJ4tBgVuNvhW4/EXgEPhTEVpz
	 Uwqj8xX4zfIsQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB7933808236;
	Thu,  3 Dec 2026 04:50:10 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: do not wait for a running gc in ip6_dst_gc()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627340950.2363143.16467960834373665727.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:50:09 +0000
References: <20261201015652.38202-1-willemb@google.com>
In-Reply-To: <20261201015652.38202-1-willemb@google.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, mason@kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 20:55:51 -0500 you wrote:
> From: Chris Mason <mason@kernel.org>
> 
> With more than net.ipv6.route.gc_thresh cached routes, CPUs that
> allocate an IPv6 route while the route garbage collector runs can stall
> for as many gc runs as there are CPUs waiting, with bottom halves
> disabled.
> 
> [...]

Here is the summary with links:
  - [net] ipv6: do not wait for a running gc in ip6_dst_gc()
    https://git.kernel.org/netdev/net/c/5584a17feee0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


