Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598471;
	b=2XFYp2q0N+hUxILyofF44XQM0qHhLtUNFaQdizQpmabSLBsliwnsxGpJwpw/KnfHRBQd
	 4tDQ4DZrB4GG+JtRlf16NfjAjIB6zX6gV3uoYc6ifjwfhOG1qCyPb3Fgzq9GYsYRkGei0
	 KwXMcVg6IK3VZxDGl79nyF3a4lDw7azplf8/CiovuE+OBHVLkdyeHTL9du5ageqoyJ2wZ
	 ulX4Laexe7AWx6JcZzV3t05u6yXAYZvDm7SZgW+Xt3ZLYjyq6gHCXQ/biBi1bgisCHAFB
	 Sx9qHLUBjC02xdloZwob+iWJU4MbcEwD8efJxyDVccmYcsNg/pM90Vnxv91ONYesDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598471;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=je7a6gWZztUQgNbatXjDV+KPwc0Q9I+X6fuVM6dx80Q=;
	b=SjPxRCY/HRoUSDWrw0fZJElq4Wasw+f+7FHodLLPB8B86wPY9BMc0Kijq/9r6eSNHk/r
	 if4IOLIm+2gxNkKCu/Xr8SPr1HfC4k7FLdI5GZ2PHQlZ6tv+UQc+B5af3apBlme6zVGqH
	 GoXs3T6/H6dQxsABb83AuewdvaNo89U10LAt6pyOcL3lYniBwDfGa3/fbxH8wx+2jNcYi
	 KbB6d1TWNJT5LrRwnoiKxIzmVT3IBSdMi3qKsy+nA8tOPb9w1t4zsPeZa/jBEnN/yLK7W
	 0I2Khpnk2zRwlb4e7fXDeTgprQ8+LxBOSwZ4tRnpjK42Aw/wDCgnj5hK9TPdaTs/vug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enl2dwqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD27606A687;
	Wed, 30 Dec 2026 02:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enl2dwqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F7E1F000D9;
	Wed, 30 Dec 2026 02:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598470;
	bh=je7a6gWZztUQgNbatXjDV+KPwc0Q9I+X6fuVM6dx80Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=enl2dwqFTgyLkmOuV0OfLQS+WJR4/wy1KDvrnGDK4zmS+diTNpVI4d3WiTL67lwR7
	 Vp0jWw7e3f7agEAn8AGZYxLNlK1nujkEIWDdB9K4PKQKrZRNlYMdB2JLX5X0wbG4s7
	 DiKu6ihRQDnXODguQS5BbGX8x049lqiW8I3UpMuEVejIGmRGs71GPhboSUgbVzxig8
	 adAjVbYNFySa+wY6ufGlMRfmLkiz9AASP3oem2BO0LrhfRFa4YnxsLsH+s39O23Pas
	 i5+HfDII1sQ/sJ90vVx6U2Mzw7OEgM8WABICGfS5N/Khq5cZVlKjB2JyB0fTAgkSC0
	 g1ZmD55I3Z11Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CED380820F;
	Wed, 30 Dec 2026 02:41:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ethoc: unregister netdev before tearing down
 NAPI
 and PHY
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846929.3146947.146971781104648513.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:09 +0000
References: <20261223060906.2131075-1-0xbeac@gmail.com>
In-Reply-To: <20261223060906.2131075-1-0xbeac@gmail.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 14:09:06 +0800 you wrote:
> ethoc_remove() deletes the NAPI instance, disconnects the PHY,
> unregisters and frees the MDIO bus, and disables the clock before
> calling unregister_netdev().
> 
> When removing an active interface, unregister_netdev() closes the
> device only after those resources have already been torn down. In
> particular, deleting an enabled NAPI triggers WARN_ON() on
> !test_bit(NAPI_STATE_SCHED, &napi->state) in
> __netif_napi_del_locked(), and concurrent SIOCGMIIREG ioctl calls in
> ethoc_ioctl() can still access the freed MDIO bus until
> unregister_netdev() completes.
> 
> [...]

Here is the summary with links:
  - [net] net: ethoc: unregister netdev before tearing down NAPI and PHY
    https://git.kernel.org/netdev/net/c/0a5bb35b1984

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


