Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579809;
	b=KUxB92zzsZlyfn6yneTgxBmcySVCA6kOHD79xJKCXG5BQj183Ci5mgcDInb0xE7mDl/m
	 th/Dn+OOzVsBk1QPJjYiFO/HkyOoJMLkVKi8mMtpW9JkIvu448Z7Huy1usaYNVYzl+F/S
	 v/bqhmx3vnhcnBKcQr5CujLrpwDtQRNsQmrCTIwJn4fF3C5dzKg2DthmMpx25tu1lcAEl
	 1AcLKgmi9AWb/G+w0KRJy3DlMzD5pmwXvUg5FxbdwuCjcSgulF3nkWbeMkPl6doxb5K1U
	 Bvw3kjYTBKdq0VWzj5D6hD0zorMpNXoK7e5SouIIrrobqSKxnzzklj4NshrXBoUArdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kCpygAxCWvDSwPQ/zUKbp1a7/e6vLq7FA0yQZQhLpL4=;
	b=22pxYkwBeFgFN1EEFyZ30kjHjCpQ0lCLyMAye7CFWi7u+A39OA8EeZARfobm4r7fWELZ
	 eG5hnN93RF+nwyygfZmKOEY9qDnHKVaU2RoHKUDWz1o6fhEqxyftlgomFDzDgawcxh7wh
	 CIEXL68E09ylt4FbInjksiQ5WtR32SwItvWVAM++2GEjWxjrR+hwsv26RD+1UYnNnUvTS
	 gdsoXw/qK087ryEWwJFyFkAA2DsuMcL9ZJZcJXPv0LTTCsRpClNxHEXBEYEeboLEXn6BW
	 YfYbVZmNHdMaYoHantnBd79u1FqCU0PlLx+wVHIDDAK3qeO4jzWeKMnb4fJaGWpkFBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETi1x3b1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D7E606A68A;
	Tue, 29 Dec 2026 21:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETi1x3b1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494951F000DB;
	Tue, 29 Dec 2026 21:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579809;
	bh=kCpygAxCWvDSwPQ/zUKbp1a7/e6vLq7FA0yQZQhLpL4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ETi1x3b1+BR2qnIHD/RDhoMug18qjhfnu+CCDwmjD1czm79drX3jxwR1iFg8yRDNj
	 ZH19SV86e49nfAKTn0h7d4ihn4J8aGIn+6eOXG73U6ux2b87cZ/YveUTvD/FJVpAJZ
	 HudchfcXrst6tzTrZIkq3JQqLc7jB5QN9kjjWBhfjK/gU56/XcgWpMtMdIvXXeZzjQ
	 Qx8rwkD3jehE3qEoh/mhcGQLv7q9CnpHY/qvuA/qrsOvDxVo8ayPhlETXF0HxlrSY5
	 tWzURtIzGpKblHRZzw2/ZzJEXHb2jrwX/OzGaQun3pSoUCmfxfScwaz+xuDrv6POPP
	 2vjVJN/8VPUiQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D102380820F;
	Tue, 29 Dec 2026 21:30:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than
 an
 ethernet header
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857980778.3068366.10710824982506329204.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 21:30:07 +0000
References: <20261218193514.1371508-1-xmei5@asu.edu>
In-Reply-To: <20261218193514.1371508-1-xmei5@asu.edu>
To: Xiang Mei <xmei5@asu.edu>
Cc: Thangaraj.S@microchip.com, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+aeef9ea503bbb0ee@bugs.sh, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 18 Dec 2026 12:35:14 -0700 you wrote:
> lan78xx_rx() splits one URB into frames and rejects a frame shorter than
> the FCS, but never checks that it can also hold an ethernet header.  A
> device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
> frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
> out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
> pull, which skb_pull_inline() refuses.  The head comes from
> net_hotdata.skb_small_head_cache, so the bytes past the frame are
> uninitialised slab memory inside the object - an in-bounds read KASAN
> cannot see.  They reach userspace as sockaddr_ll.sll_addr and
> sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
> core probes VID 0x0424/PID 0x7801 with no capability check.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: usb: lan78xx: reject RX frames shorter than an ethernet header
    https://git.kernel.org/netdev/net/c/b6418ef8019b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


