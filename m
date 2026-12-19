Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642606;
	b=hxfda1eWJ0E4GU3udSfOpxm6geh04q7KnvXlivJi+ue5uLZlEt9zNIj4UM0+GuPkzjMh
	 Y0KKrXP6ShvbuwRTjmvkQ3o1zvTM4Hl+eu8G13TREvSkPj8AnzH952srEhiRDK4rY3c1E
	 9HH3WEFrXaXJDIMa6FgMhmpE2B0h+chA2g8sntEJrQNcjHIXOvIBEGs9nYkrxoK3y4d3f
	 E/BytC0jtt8teJld7j1vFmMgEzq9DGns2CY9UvVRMh54m3RHcojXx3T5QnLiFo1QKzGhf
	 vMCSRfq0XNyn8mMC+SBcV6hXDjO/UmoL/HkB1JumQ+dLYQYh3CIkcFG+VUH3C8iPkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=b3AeE/Ncqw3+2IzoRR1tQHCgv9AQW0bMp1idvZyS7zg=;
	b=L+TEzIt2Eh9qVgYBL03xhGyDxWzGcD3TFir/370bmflz6WFUgyFzJNIvO0JBcRi4Lzp6
	 0ijhcWd7/Z21yYpjIvd1MummwYp07WWFB/ekhgzHeDCDqD1+F9F3gnM7lQ6E2XMOu5bTA
	 3Z56xdvpVZoGI0iX9U3k2vRUTc1pZfctH42gD2r/P5rRMXmqzlq4o9DPMQsisrelELb6t
	 ySb6b67ZQCmF0+QQGRuyj7tCmDjB7ygWl3vntE8gDH/zDGTAdx5mrasTiB5ZSFcr7PYl0
	 zxeS07v62ga/lAGwIV7+oLG3+faUURkTd61v2Aj/emDi3MMD4mant97A9M6cKROEd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6DkVCJb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B44606A332;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6DkVCJb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52351F000DD;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642605;
	bh=b3AeE/Ncqw3+2IzoRR1tQHCgv9AQW0bMp1idvZyS7zg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L6DkVCJbwWAoGjTjUUiPVfM5wti/nCyGrYnHbChwXUDzrVGr1MfwSw3efZaBtUIGR
	 mbLQYxWNjM2MxB3cDp+h12n8xzDDJrEOHEDCa+lHRCLKCQqbuQGNVWVLZVrs6y9qNU
	 IGQohAbfHM+AKYWxqxPWoZkblsXdFd9T49kne5e8eKo3Vqx221814GjpC/CxJK9YPH
	 a7L0xM2qH9e+Mqlt84uhVgR9aC+rYyoS7BOf2Z4pywOZ61kfqreJDNhNQWZVCZONJ2
	 tYw8qEDAHBRMSG6lcV+37I/5SdHltqBTL4p9pGgPpkjH6kc36WYxi/8i3+109VjhO0
	 R6POYlrGLKmRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC9A39301AA;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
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
Subject: Re: [PATCH v3] net: wwan: core: don't expose ports before their
 driver
 is ready
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179764260450.2068621.3675309070125198940.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 01:10:04 +0000
References: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
In-Reply-To: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stephan@gerhold.net, chandrashekar.devegowda@intel.com,
 haijun.liu@mediatek.com, ricardo.martinez@linux.intel.com,
 gregkh@linuxfoundation.org, netdev@vger.kernel.org,
 linux-remoteproc@vger.kernel.org, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, sashiko-bot@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 16:59:19 +0100 you wrote:
> Since it was added, wwan_create_port() registers the port device, so the
> port can be opened and started before the function returns. Port drivers
> only store the returned port pointer after that, and their RX and TX
> completion paths read it from that field. A port opened in this window
> can complete a transfer while the field is still NULL, e.g. in
> mhi_wwan_ctrl:
> 
> [...]

Here is the summary with links:
  - [v3] net: wwan: core: don't expose ports before their driver is ready
    https://git.kernel.org/netdev/net-next/c/30c32ed49bb6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


