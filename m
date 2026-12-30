Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657209;
	b=eVGLUVbdfJU8c2OMhALgCn7ZtmFvGLkXVFTb165AZbNsySd+MegTyQEIWepEemuNGwN9
	 yCXqvqBc2TGST7s5QTJhGGOKvUH3sQyblLcGItwrvrA79kxExGrV3KetP6TSJP5DpK9gs
	 xEc8170nMVvm/2/Waiq8MsAZLTumHesrjY02cptoAZWFREeTbOlhmsgPLU/2/Kd7R+BDM
	 26qB2NBta28tRCb3afuWTWQFbB4jWZ7rIcc8Qiy9BBD0T7qDCxzWLUG6FZly3q08Qn5rh
	 e12AFfp5MFQBI9dL6DTL5mX6akDRGt90PndrA7SCgHpgZeyLUyXQ/Ugig4LaNcG7Mxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=+wkuheT8pEJfj/AgKmEIhc+LMKE2r3Q5qCjaaZoFseg=;
	b=NaOQFSGXDyUl17Gn57IvcJaK/x9P+jT32z/yQjgW/bGq0fdAEmIHIULlVtCiYCUSut+f
	 4A6p2DBMZPnPD8YWF24OzKyIonFmr6pXyBHLQb8OmcrHIKc0IwoWZS7ukR4J1LWdJp//0
	 RDrIQMItLEQGD5jtjFT32YpHdKEa14texlUBwfQhoe4kKvEdrYdXZ4GR2jxRD+tF3U/ZY
	 MYo9ehg1+JlGRcYCRgSpv2T7kPegeH9MHx5gzOVT5bLT1b4kVXVn7/rlLDJOHSkJYmEAT
	 CRsNUIyEgazlFHMR4eGWfkUnUqyMniRFK0lC3S+ijzIkPmt7mDHZxbUhmB4LoHUCw3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnl+6Fa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E300E606A690;
	Wed, 30 Dec 2026 19:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnl+6Fa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8521F000E4;
	Wed, 30 Dec 2026 19:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657208;
	bh=+wkuheT8pEJfj/AgKmEIhc+LMKE2r3Q5qCjaaZoFseg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cnl+6Fa5Mln3hCK0Z3GMQbrmQCO4n5oXXPvDhG320/yxmO0kA0HoA6DTf6q9D9igh
	 LoEgE+nEtENWFa5lYCWMLAYBqibzgVoaiF1wQJXWwZQLXMe88mVTzQq9SQ3Lmwj7OB
	 dFJA2hJXpTRNBXE8e3b6h+OnOi/MuksBWx1QuGkVpfeV3Yzn/xYu0VGM8h53cGZB/9
	 Nb9YQYHOtZqCiAc8CiC1il5UsczRD9+fgD+rbWCibJmbcYmX3v9wOIHy2+na9JwEui
	 vUmvmmmgt6pCNF+lrpVL0sWln6H/628bg6i6kHSKnKvcQXB7ulHWHxxG1ODGLwtjo7
	 6AdwZPlFo9A2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D26380820F;
	Wed, 30 Dec 2026 19:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net] udp: derive tunnel GSO outer header length from entry
 mac_header
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865720728.3634766.11656415327241557938.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:00:07 +0000
References: <20261224130228.2545831-2-bestswngs@gmail.com>
In-Reply-To: <20261224130228.2545831-2-bestswngs@gmail.com>
To: Weiming Shi <bestswngs@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, xmei5@asu.edu, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 24 Dec 2026 05:02:29 -0800 you wrote:
> __skb_udp_tunnel_segment() calculates the outer header length to push back
> onto each segment after inner segmentation returns, measuring from the
> outermost frame start to the parent skb's current MAC header.
> 
> When a UDP tunnel (e.g. VXLAN-GPE or Geneve) is stacked with NSH in either
> order, that span includes the NSH header too, even though NSH GSO already
> restores its own header on each segment. Pushing the NSH length a second
> time can underflow skb->head and wrap the 16-bit MAC header offset, causing
> out-of-bounds header writes.
> 
> [...]

Here is the summary with links:
  - [net] udp: derive tunnel GSO outer header length from entry mac_header
    https://git.kernel.org/netdev/net/c/8e365e195d03

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


