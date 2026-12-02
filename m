Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215205;
	b=wKNOBkQOXmvlPOUqDBGusb4dWhIfdRdDW0ULPMnnmPAiovjfBoyIyHMjXSx34mAeLfrx
	 pTBBir0MLznnNX4/sO/dM03Yu4vsmmOmHCOSLBAwlaxMeRi2lXbnhijaL/Hu+EbrqTe4B
	 c5h7VKVgWmACOJmVPa5o9lMDaoeriZwDc7rXZo7f0D8b7YD+rLSaivMtFkzdU2/2t0m32
	 BEbQx1yolsgk5dhDztzCabKs4AIHlwbPrhFXeByjRy25GiP/B5D44MjY/dYrbT0fty9C3
	 sUY2r+otQzCo+AWB2sDv36/dEFZtgHBY/FHq1uSxHuPjdWRLx5NuORrX5yZTLfkKypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9TfxOg/nqP4ZG9Iy+Ppgawyfdbf7fGpKN9Nv8cI8tvI=;
	b=DnXhntrRoqELUKaUbX2vLCVf8S1dAIeRgAMVO4WsPnSvESNCCciNP9mGT/lCn7jwOSPQ
	 0bjcv0Ap42boQNFHLSbbFtol+XmXS4UrrLPDPi9+iwOnlpVPdZxuMUEJlr1yiZl3bM0qF
	 S/k1yrCNi27PUq/PgReDYrvDS/9XEsqqalUo8psB+Z4Z2MdvmeQp1JDoL4a8/8L8uwISM
	 tUQoTOGtJZ5YSxOZGBG6uLqh/B+8BRh387QKrAvTtJlHexKhCUlYFKm/gbtSJBH1KO88z
	 yYtpvEwKOBSSOHWhyt2YC0Y01Ue2YW0hNWV/wo+csgaPhDNj+hK9lBPtifl3UlabFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw63Jsbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBACF606A323;
	Wed,  2 Dec 2026 12:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw63Jsbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3AA1F0089A;
	Wed,  2 Dec 2026 12:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215205;
	bh=9TfxOg/nqP4ZG9Iy+Ppgawyfdbf7fGpKN9Nv8cI8tvI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Yw63JsbraO0xX6OQif70h2/Kv/gW7aDWLAt2ORnRrzYhYIA530zoEbTrxzQPc6cqj
	 lQYwdFuLCZOnOA4LXVs1y4Fka448nE6wsE8Gwvt/qenm1ntxdBcSBYz5qrRAmswjOh
	 9ouePdcoct7v8YYtvga9SlrhYwv22r0SWPUlrAtNrdatLOaxJDGdWxO0KJCnmazrrU
	 GYteLOeMV2YNqRDdTbPDICdDsQsG1r+PNf4SROkQ+J1WJ+m48qmYVt9YU56ciQ6zwt
	 VwM1vIQ2tfK/fr+z/1ObwlMRiR76hM9EYqrE1SiwlP9e4yMT5+myNI/K3AQTuaGHro
	 T0neJYPRgiDcw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346843808235;
	Wed,  2 Dec 2026 12:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: fix xfrm_state refcount underflow and leak in
 skb_ext COW
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621520400.1432519.15947767262810728462.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 12:40:04 +0000
References: <20261125020718.261041-1-bsdhenrymartin@gmail.com>
In-Reply-To: <20261125020718.261041-1-bsdhenrymartin@gmail.com>
To: Henry Martin <bsdhenrymartin@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, fw@strlen.de, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, horms@kernel.org, netdev@vger.kernel.org,
 security@kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed, 25 Nov 2026 10:07:17 +0800 you wrote:
> skb_ext_maybe_cow() re-acquires the SEC_PATH xfrm_state references for a
> copied extension chunk, gated on the source skb's active bit, while the
> release side (__skb_ext_put()) is gated on the chunk's
> offset[SEC_PATH].
> 
> __skb_ext_del(SKB_EXT_SEC_PATH) on a shared chunk (refcnt > 1) only
> clears the skb's active bit: the chunk keeps offset[SEC_PATH] and
> sp->len, because the remaining sharers still use them.  A later
> skb_ext_add() COWs such a chunk; the copy carries the SEC_PATH data, but
> with the active bit clear no references are taken for it.  When the copy
> is freed, __skb_ext_put() puts sp->len references that were never
> acquired, underflowing the refcount of every xfrm_state in the sec_path.
> The state is destroyed while still hashed in the SAD and is dereferenced
> by later packet input.  On v7.4-rc4, as an unprivileged user:
> 
> [...]

Here is the summary with links:
  - [net,v3] net: fix xfrm_state refcount underflow and leak in skb_ext COW
    https://git.kernel.org/netdev/net/c/0f48b1d42710

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


