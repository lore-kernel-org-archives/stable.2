Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868017;
	b=1GuMumGnzLSJhJWHsMR+HJ7EdIgLoFTsR2ntscIQplxwMlz4obF/aWvbRKnbIuwpE6C9
	 9I9W/OC6Qpn3UMSBmQyWMT3xb8XqPgwrB6ZFubHmDLcj/GggRq6AkCZ+4M2reOrK+itVE
	 b2bdoXGmx49pQ8IVrcUayTPlU5ur3Dw0G9TDRS7LqZ0HVOj02AvicCEJJnziCrcsK7tM1
	 UWPqx5qEbQnDyiyVXaysQqLeJcDvGC8K1j9HV+/JXs1Ny3qSkEcvlMzCvtmYaWBv3GW2K
	 BPsWMijpg7hA0Mxdi7pexk8yXlu0uMfbJPIMO1nokdaAXDvQ/kRZRAMqaVJ3hbOJiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9ai8A4t93zLuMmHoTw4qM0MKE5ki8ecI3fv9V7lnPNA=;
	b=lPswwVVLm8AdQvRDRjjnAn0qmtIsDrs0JoYVesjaG34/2Jw9eVSZa05nWPhzwuLFk4Z1
	 d+uJGCn+l4PHClbk1UoA2LvrsFIvxrmUmm+Y7RxZOt/AQJC37NYRIycQjVwStWiduvfZQ
	 +JvS5BcIyERWNSTTmK2knUXMsBo4I41od9m437PlZz0siRsGC4Qv/jdL269mHwKEw5zCB
	 H2TQlrbqSEkqucHmMcxmkLv6Pv4hH90tG62Ssj5OII92Yx9HPvrXoMe/zvdE97rqtwIvE
	 l+kjwmz5RqzKjdxaobekCN1ObIGwj2scir0vhlm80k0JPMz5TsD28xSw1G6/9j4MuWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nmp/axiU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365C4606A32D;
	Thu, 10 Dec 2026 02:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmp/axiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC8241F00A07;
	Thu, 10 Dec 2026 02:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868016;
	bh=9ai8A4t93zLuMmHoTw4qM0MKE5ki8ecI3fv9V7lnPNA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Nmp/axiUqmT6HJZZONOX5EFjo7+EoBnIvrHDcko5RXnB3D2bRMgZZU43LmaeNWD6Z
	 DZ9XUTSN9bffJI4eqp5uu9CyYFiSmqevaX/C3smkAc9Ryax1wyyPG5Qj9KdAtaj6XS
	 x6i6H4mUsbc16qv0FAqbhDYm/5lgBJ2Uj4QOk5Y0T5RqYnLDHjjur6kC1wTqcdmdty
	 broppsq7EUFOaJvXclmHeiwmV84q9tNL2HxwhsHqlIxRjuX8qKW1SFr0LARnYjHip2
	 dsKYd2EZe0iby7QgMJJmWOcmG1naNvVES+3k7D40BXMske90MyYG6kzfynOjE7wAI+
	 fVf8ONrDLt+Cw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BB1380AA52;
	Thu, 10 Dec 2026 02:00:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] usbnet: don't lose rx mode updates that arrive
 during
 set_rx_mode()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686801540.2759726.5192658171538110677.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:00:15 +0000
References: <20261203111359.36444-1-m.yary16@gmail.com>
In-Reply-To: <20261203111359.36444-1-m.yary16@gmail.com>
To: Mahdi Yari <m.yary16@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, oneukum@suse.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 14:43:59 +0330 you wrote:
> usbnet_deferred_kevent() tests EVENT_SET_RX_MODE, calls the
> minidriver's set_rx_mode() and only then clears the bit. set_rx_mode()
> may sleep in a control transfer. If the rx mode changes meanwhile,
> usbnet_set_rx_mode() sets the bit and requeues the kevent, but the
> trailing clear_bit() wipes that request, so the rerun finds the bit
> clear and the new filter is never sent.
> 
> [...]

Here is the summary with links:
  - [net,v2] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
    https://git.kernel.org/netdev/net/c/90184cf628a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


