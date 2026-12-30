Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652407;
	b=T81o5y9Xzd2KYgbY5kd9jAG3nbllIlwr7fPri3wAaq0jUhu6JadBQGZVY5mlYi57rHnM
	 hFwMkD2YHjpo/kuQMObEPyo0Pci/G6zITVYsiZQPHddx/+WKpEcTqaA1N8HbPF2w3WDKW
	 HSu3yWmAHVDTru1F0/Pkt+bPo2gRnbA9YI4Zn67B278+rZDvCALsyWwWetFIzsMCdD9PN
	 SCEXqxyOd7Gi3urVTlR4hie4XJwYulGH9m25o3ko3c8Zwxgx+L3gPpSEA7/DuRX68P1lD
	 bH2L6nSXa+mLUqZMEK7Ac7weg92NSejTtNvvoFwuVZRH9fs9ScLrd58U9BhR5yYiL7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=E2zOKcOv0BW6bSmSpWu5uOjWQwrN6XJwDY+j6kviiFc=;
	b=cg3Ue8UEGLhh7V4UqVJ1CWjh7pBHNJPN4/kaH0go+qCJcWkPrgMXgGmaZyrGZs86Citr
	 6gSM+2TborsWT+N4wdFl1iSclCtif1TWZ5bHR/z778PiBrsB6JrylUTlMCRvpxEj7qnoi
	 J0rp7KgMGVCRuRtUVBK6EIWGp/c6oUzpa96HuIMEY9jX40JS06FDFRWHEuQPxkpVKkWzU
	 yrD7t1NNYR3YhUwsvuuAvEtwOUAK86dLpvjpzXqpbb+1feggx7nJ8gzROF8lZReIdhjyo
	 6dMxjevV72+fR54eM2Eea1yzyqQ+VHtnY8f7u0k3BbNHhoMOIVa7neEOzS6kUBH2L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrPxD3KK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF7A606A695;
	Wed, 30 Dec 2026 17:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrPxD3KK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089D11F000CE;
	Wed, 30 Dec 2026 17:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652407;
	bh=E2zOKcOv0BW6bSmSpWu5uOjWQwrN6XJwDY+j6kviiFc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IrPxD3KK70Jh+djnyZCdhwFkRlFLB3UX4+fbt0wFjX95jPhtQYAuSNSHTRTZjUJ2o
	 7R2kQrcGsdJDgI1tNAXzKTFZncEeouPnXiFUkg4ZhIazi2mG6pMpuNh7IHDwJzl6qZ
	 QWFge57AD5sHV2N1vhGRghsCTPZ8yhzsj1tFd97tyG3s/hggQt+btmUlhZH7WIo/62
	 OUe3PrNUVzqY12BxRMJTDDye1qRu7LyxfQGopVCarYvNaV4b5Q0aVVtANEhQZoTCO4
	 54lwImu7CxFP/+sjJb+fcHjmJGWMRAbQg60Jworg+j1D3vyYF5R9KKo00stOYGfMKH
	 KGaTrcTKFGNbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3E35380820F;
	Wed, 30 Dec 2026 17:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net] gre: derive GSO outer header length from GRE entry
 mac_header
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865240579.3603518.11646735784959634642.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:40:05 +0000
References: <20261221180854.2398402-4-bestswngs@gmail.com>
In-Reply-To: <20261221180854.2398402-4-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, co+e2314469e27fe82e@bugs.sh, xmei5@asu.edu,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 21 Dec 2026 10:08:57 -0800 you wrote:
> gre_gso_segment() computes outer_hlen via skb_tnl_header_len(skb) after
> skb_mac_gso_segment() returns, measuring from SKB_GSO_CB(skb)->mac_offset
> to the parent skb's current mac_header. When GRE is stacked with
> nsh_gso_segment() (ETH_P_NSH), inner NSH leaves the parent
> skb->mac_header advanced past the NSH header while restoring only the
> segments, and outer NSH keeps SKB_GSO_CB(skb)->mac_offset at the
> outermost frame start while advancing skb->mac_header to GRE's outer
> header. In either direction outer_hlen double-counts the NSH layer; when
> that excess exceeds outer headroom, __skb_push() moves skb->data below
> skb->head, skb_reset_mac_header() truncates the negative delta into the
> 16-bit skb->mac_header, and the outer L3 GSO caller writes out of bounds:
> 
> [...]

Here is the summary with links:
  - [net] gre: derive GSO outer header length from GRE entry mac_header
    https://git.kernel.org/netdev/net/c/4d64217e1512

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


