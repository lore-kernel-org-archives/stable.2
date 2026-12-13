Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176407;
	b=FG43PXQ5MCX+2vkqOF5vKVVEPmUsDUZkhEDiyG8kZ2f5P41UMOx1XEWMjy1VpiPUtv4D
	 EFOcLYZ6tYBKDWgz+fBsqRuDEfNZQULeiQeadaswQyVmx6NC8heQuPGCPGGGdoNn1A298
	 shBXGCOiQnVFYnoj2x/cW8e564UpMNnCXjV7he/WErINH3Gt0MVvWhFBXpR61Xlrr+wcR
	 JUq0KbOjDBKLtexo2Rj0f94wxWjJ7plIecSs7KLcweZS8ZgS1bgboqI4gb80AAXDiDl5f
	 U87ZLrg1clqR4LiyaM0J1aKgUP0xNEucRhIJoI3HZleGI03URg5GLmN8KwQ5iODFupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WhvGvO23OB/uMEwnQu2MIVMejbROlyhjst1Iq4cBL1Y=;
	b=Hykl7PB7rb0WM22w5AC7/Gb9kK4Tdr+fZOHnujgLgmUcXBs0i3SqVC0Wcvy4TL5rausv
	 eD191/AdXmixSBXNqiyf1OWXSDtY/BMY5shKWdBxM7gayoc/te5ijzkbjEQHJTwC3Fv5v
	 KmfDSq8mKFfn9M4/wPp05iXk6bKxq+8d0hwYoYxZeRpXC3yv8ttdhGiz7BjhRJOT8FBw7
	 XG9I0fYp3HGPcKm3+dFgXXuNnBWhZzwhtl5TPwSKwdiEHXWn+mVkYZniknCB/RTBD9QTh
	 6QHKtLaIGd9ChjQdmlKkrrobv9A07fKQ8G8KlaRXdwaP+3wMmTRpygnVfKClSZcaz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFaM05DL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907F6606A31D;
	Sun, 13 Dec 2026 15:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFaM05DL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F6D1F01562;
	Sun, 13 Dec 2026 15:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176407;
	bh=WhvGvO23OB/uMEwnQu2MIVMejbROlyhjst1Iq4cBL1Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bFaM05DLJlmIbeCDg9mNRBwqFeH339zo00VvjD3sX5+Lu/n7QFQQwXmTZvJ4rkZ0T
	 SC5tylf/6oTjrxLibOzWBIh9BSHdpFoWQPNGwIh4/wZLsPgkcK+YGox4ih4kqCYNcN
	 Zxl1i3hqZ1gkoghKI66I7mS5EB9eLMbXMhbxarTdpmXxEO3jOBriiO5g0YZ+yuqHwa
	 cmAUMYSDqPhQh9W9a7hT0WMUD7m+hZmGAVUGl940RJT8+JrTOstnakfqalTod9Sn9I
	 2kxO5Sxrc9sG5yFiyGNHPfCib3gzev0lHbaIm4L/YtfQrMfaJ/4d9jtf4juSou+EU3
	 fGhsh907bMBXg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C0F3808236;
	Sun, 13 Dec 2026 15:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net] ipmr: Fix use-after-free when resolving queued
 packets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717640590.1865446.2311580233244794217.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 15:40:05 +0000
References: <20261208070600.821420-1-idosch@nvidia.com>
In-Reply-To: <20261208070600.821420-1-idosch@nvidia.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
 dsahern@kernel.org, horms@kernel.org, kafai@fb.com, weiwan@google.com,
 ozgunkultekin@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  8 Dec 2026 09:06:00 +0200 you wrote:
> UDP early demux attaches the socket's cached dst to the skb without
> taking a reference. Such a dst is only valid in the current RCU
> read-side critical section.
> 
> When a multicast packet does not match an MFC entry, ip_mr_input()
> queues it (or a clone of it) on the unresolved queue of the (S, G) until
> user space installs a matching entry or the unresolved entry expires. If
> the socket is closed in the meantime, the dst is freed and when the
> entry is later resolved the queued packets are forwarded with a dangling
> dst, resulting in a use-after-free [1].
> 
> [...]

Here is the summary with links:
  - [net] ipmr: Fix use-after-free when resolving queued packets
    https://git.kernel.org/netdev/net/c/091fd658d7b2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


