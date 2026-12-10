Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868012;
	b=dp3z+xAl3Wah7PxUQzO/EpGTbbLPT4TQpaIABkRxlmIJ2vT/H4OYZoiYKDK881ikPdyX
	 zbIByCcqo4xdXU00yTlJf/H5BJlr0EtDMIDT7zIWqTryYrxjAVKwSq8UNlVh7MSZhYq3W
	 xwdH8seDJ/yAaxH8L9ReGOPKs6nWA0J8OUqZUREaaBEHHn3fIjTNGnb5P1Mc2p760PhhX
	 iJYIRq5egEgaNjRTgHCqH4hIND2fh/PneqZRjWIlS/T2s6bR3jQ9S1nwf9d0thLVvZWTW
	 oecgK3wfxJXHcc7N2A98UETxN3rKJcJPkuzKq8NjJz3SDFf2t8n+Ke/Yw4+EvlVWXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pBGp0E1y1Y8u2o4All89tQxuj/yixHt+p3k8e/JlKy8=;
	b=dgoCNkalFJEKOLUAh18ZMnNZvXH9DbQ7+UjSJDztO1ddoZH5CGFTRXE2poO1LX5swbDP
	 YEsmVpmoaP6oZ61UiZUcrOXhrlzNDpkT03iCnulrRD7YC+kep77TfDDmNMBNToN0Fdbkf
	 4oD+yPZ2yyZuM3QcAANSX7BGVGcuRJXYpm6R+yUT1gOdsdKTE5i5m9yemLkOBrm+KziCj
	 d5AP9Q7+s5H48UieCB62PtoAIkVWIU96D7Drnm5SI7cmuHB+1iuFmZyivKw69ziYOURKt
	 BdhnoJHUO60VfWt8HimNXWR8CpAdMXI1FAWe0s7PL+eaDw0hpnKBe8iIoY/FARBFFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lD7O51Eh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF507606A31A;
	Thu, 10 Dec 2026 02:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lD7O51Eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671F51F0092B;
	Thu, 10 Dec 2026 02:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868012;
	bh=pBGp0E1y1Y8u2o4All89tQxuj/yixHt+p3k8e/JlKy8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lD7O51EhMsRPPReO5m1yP6KlVU2K9NbtTiXDYIlADr9FIx4A2+bwqhsv3I2jUTyun
	 amsJoIs4qA5MOX3zjcOwM05FBla4PIH3v132AQrQCyAcTbdY2vQk/N03q7LjLy+k+F
	 Z1gaOC/6ZuLskwle7xlmy6V/avtctm7rLYjVKtITdzJmpwd6mgK66Khqdvz7/T8oM0
	 KFdIMwKxxcE9zIw+ZEKmR5UNbeBU3ouduanIpYv+Cp5cJ0SA28w2GFZynpnXjgy2NM
	 uiAl+iVY4dsU+ffEnlsVn9gQsF3mh3G967BCq4kToQWdicKFBQzyU5lvQb536RqflF
	 0O/bqQC9hC6FQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B57380AA52;
	Thu, 10 Dec 2026 02:00:12 +0000 (UTC)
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
Subject: Re: [PATCH net] ipv6: Do not insert a route whose nexthop device left
 the
 netns
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801084.2759726.15770301542955681466.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:10 +0000
References: <20261207160121.679151-1-idosch@nvidia.com>
In-Reply-To: <20261207160121.679151-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
 dsahern@kernel.org, horms@kernel.org, kuniyu@google.com,
 ozgunkultekin@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 18:01:21 +0200 you wrote:
> Since commit 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in
> inet6_rtm_newroute()."), nothing prevents the nexthop device of a route
> from being moved to another netns between the time the device is looked
> up and the time the route is inserted into the FIB. If the route is
> inserted after __dev_change_net_namespace() flushed the routes using the
> device from the old netns, the route is left in the old netns pointing
> to a device in another netns.
> 
> [...]

Here is the summary with links:
  - [net] ipv6: Do not insert a route whose nexthop device left the netns
    https://git.kernel.org/netdev/net/c/542ad8622023

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


