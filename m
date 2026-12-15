Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308887;
	b=z/PhjtChYSeVHUWnuP4oFzWcoBohWMbLyMcmJI5juBlU3F4MYzuOh1tAkPL+bgVNPua7
	 p4Sol4ACvQRktfP647V7t5YwgoKsmlrQaTtDRGniVhz4SwZHXB8ZGtMxNT7JlDWlHz0N4
	 j5bEx3LQ4NX/yds6HkC//4mWPkDYLOYkY9oMAdLOjavtnxvwcHdCISRzFjRuy6nsI6RPu
	 DRTEFTuIqXfXXdCQp12QqDxA8dWANralvNMEmFwAc77w2xGk3zhW7iMK6MaGxssql6D8+
	 PmPjRyDLByLfGnkxEF4xdEE8Mu4zfDKTeMlMi1MuY4UwSZNTMFTAdbRd4I2IB2IM4Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308887;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9BuoUlJAjoZ14ME6gcjXq+g4MyyONuMRlvdXVI4jMDo=;
	b=VQnbeUHePow1IBz/QeovCmhrqboMn23BtYzKOMRLH2tzqMmbJpx9G9LoNeE32weIsip7
	 9u6lfHnqLWglRjk4mqGlRpfoECzNEb+ghACbJoFxnqgJgMxUDuRK5zEJTk64zcSNQAJCZ
	 krh9UXo/tByWbNvoXE1r7yrQnpt8meC6AFeV3mWpNrMhpkVMyIusPJV2waXv5W/keGryk
	 I+ldjC4OF6WEzdnuXYWoqKrTp4Yik8zOFZb1mWvinyITPifH6VrsByoqtbWqUiXymghDZ
	 6wIGPxqcHqj5E/XiCO2N58wHl70clMRfpMz8HjYzQstprvtbfHN3qqMc0VfEe+a/I/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLa+LS15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6463606A33D;
	Tue, 15 Dec 2026 04:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLa+LS15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64ED71F01564;
	Tue, 15 Dec 2026 04:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308887;
	bh=9BuoUlJAjoZ14ME6gcjXq+g4MyyONuMRlvdXVI4jMDo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VLa+LS15/0IIzj7nBjzuuph2kJ1gZm/xK6fD7NSsXtoukMYqoToNVEFI4Nt+jXY1o
	 DWgZ0+/mIkryuHsAl0RyWASrzCsY0TJYiPGto74AsQaFrBOJy0z1g5jnon7CViNDvu
	 5O5cVyJYD5fVnY1ICvizsI9N2WuzCgMlWB5kvclR7o2IZBuM0t5jS9QNEMsGgyUfCH
	 dUBWYCB2mpdx9uPM0Ilp1AU/GNqBZplVgnhnNsH339BLCuqWmH0zGltq2AgGWNef/w
	 rNIrLNeOTzblQU4qIiYQ7hU7jSMmD3tnis3TxFWahZx3rVIKAe6ELGJI6udhFE2NME
	 wRjw85bdahIUQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B343805CF3;
	Tue, 15 Dec 2026 04:28:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: mvpp2: create stats workqueue before registering
 ports
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730888590.3852554.14965990656610749585.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:28:05 +0000
References: <3E63DD79-6039-4CFA-9C8A-A49CD75A6047@stu.pku.edu.cn>
In-Reply-To: <3E63DD79-6039-4CFA-9C8A-A49CD75A6047@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: marcin.s.wojtas@gmail.com, linux@armlinux.org.uk, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 8 Dec 2026 22:47:46 +0800 you wrote:
> mvpp2_probe() registers the network devices before it creates the
> workqueue their open path needs: the port loop at
> drivers/net/ethernet/marvell/mvpp2/mvpp2_main.c:7771-7776 (master
> 292ac9b693fa) calls mvpp2_port_probe(), which ends in register_netdev()
> (:7169), while priv->stats_queue is only created after the loop, at
> mvpp2_main.c:7793.  priv comes from a zeroed devm allocation (:7582), so
> the field is NULL until then.
> 
> [...]

Here is the summary with links:
  - [net] net: mvpp2: create stats workqueue before registering ports
    https://git.kernel.org/netdev/net-next/c/713717770366

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


