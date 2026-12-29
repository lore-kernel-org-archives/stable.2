Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507811;
	b=xWh99QngSeVnh9Rjq6f5MByxbtpZecwGp2b+XtcbUrpvClFac2aBRTMdi01Smhnr9oPr
	 lw8kbd+m6wFOGLMspqB/pawNjyrAlMSTokbVR4D4C+LB3BdPpORh0SPVSKLiFNfkdkeAy
	 BkKDOhXnX55NX/zq4pyY+0NQ0e//3Q9wyh3ZYEzZlhehZ34Yd/G/Y30mp5/8rs2Q4Xh6R
	 QvoFWGmoi02w53iJvUwvwWJB3icfmAM5/IJUPVJR1xOu3bm9lalZlzWDV70bVE7bzOgOj
	 4fhZjLtZ/WciW3KvGlAL0dRaOTJfKBfWeSKhfCdEuQI9obD80xb9kzOzHS3X2qixugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QgvGsvv7eRkXMToIY4N9ihTrFFV+ZkAZTWc72JMZut0=;
	b=kEIfSxbzqy70BbhhNDtytV+CIbuq6aOUdVmsdq/ZSjsR9YyA6OlsllwBwzmxawElyD1P
	 9AYtUtShoQ0iQYS/i1OsMasH0nhcjvE3SDwo8ftK62bpU8KnIPyciWF/2IfVtZRdrDf6w
	 PNZJf2OcVP3q4xPPuhCp0jrIZFWvv5MVF/o1esDOBPxkH31It2/rH5Ls4nQWFrrtwTnqm
	 wXzmkmUJAHlx3CEGmAozZ5WCXOjhVXerH71OKOiXjVDFBBEAVSxycHYlYZ39aLdlsZt4D
	 1lGsRZS7PWQg5Y7okmJA8I3YlDrjLOGHcCh7PXWxPRgElQFcgsBpAI3OQ3uSftJaceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3D4yRc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C00A606A689;
	Tue, 29 Dec 2026 01:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3D4yRc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495D81F000D9;
	Tue, 29 Dec 2026 01:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507811;
	bh=QgvGsvv7eRkXMToIY4N9ihTrFFV+ZkAZTWc72JMZut0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X3D4yRc8C6udsMdy3s2o7lkWYoKNn8v44eC4J0d9uGm+hzdwyMZdyVQXktDCQPzWo
	 8onVl+zjZ7CTvbpgOqNFuqjeEZn3wylNnKA361Pt1/jD7lyrWu3Vdj1aiGCxgaD3bq
	 XvozBN85Vimtt27Sdk/AodJaxGSuduJB3BoY9+iNx3BB1K9TQ8RQDZvfEjps1r9jPI
	 2gNaHqfstkIcialQtlX8tn0eOhHl6A/2xc03fXyOnw+t8p2rVZ4fQC+QomkV2PYV+l
	 DySH31oSivs3odAch5VNwWdyi/DGOCs8kNabyiS133i7t3IDTb7kYa+RzB8jTR2rz+
	 SyC4+GWVdBT1w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3E231393106A;
	Tue, 29 Dec 2026 01:30:11 +0000 (UTC)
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
Subject: Re: [PATCH v6 0/3] net: atlantic: AQC113: Fix regression on Apple
 silicon systems
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850781003.2102887.9203464171911293176.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:30:10 +0000
References: 
 <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
In-Reply-To: 
 <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
To: Janne Grunau <j@jannau.net>
Cc: sukhdeeps@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 12:22:21 +0100 you wrote:
> Hej,
> 
> commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
> slot, MAC address") broke data transmission on Apple silicon systems
> with integrated AQC113. The commit uses the queried filter caps from the
> firmware which may result in using L2 filter slots starting from
> `l2_filters_base_index`.
> hw_atl_b0_hw_packet_filter_set() is not aware of this change and enables
> /disables L2 filter slots starting from index 0. When the firmware
> reported `l2_filters_base_index` is high enough (9 on Apple systems) it
> will likely disable the L2 filter for the NIC's own MAC address
> resulting in a complete loss of data transmission.
> Another issue is that the number of available L2 filter slots might
> smaller than AQ_HW_MULTICAST_ADDRESS_MAX (32). This is the case on Apple
> systems with `l2_filter_count` == 29. To avoid -EBADRQC when L2 filters
> run out use a field in struct aq_hw_s set in aq_hw_ops.hw_reset()
> instead of AQ_HW_MULTICAST_ADDRESS_MAX.
> 
> [...]

Here is the summary with links:
  - [v6,1/3] net: atlantic: AQC113: Clamp L2 filter count to [1, 38]
    https://git.kernel.org/netdev/net/c/0e6bcff38557
  - [v6,2/3] net: atlantic: AQC113: Limit multicast filters to available slots
    https://git.kernel.org/netdev/net/c/62474d2ef147
  - [v6,3/3] net: atlantic: AQC113: Fix hw_atl2_hw_packet_filter_set for L2 filter base index > 0
    https://git.kernel.org/netdev/net/c/0e511b1b7113

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


