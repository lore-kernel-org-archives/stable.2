Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136816;
	b=r9oDJEWLCpRruOO7srvTlxECwYMk+yqPE6hjt2IbmsAvtiZzRCwt0zHS7+m5TsRAB7BJ
	 gSTYSeVZjB6CxB61bF31sMFiowWZdPd7Ya3ka5vdSGW8wSFb7EAGGxh4axwO4zXGGanu5
	 jYCs3fTl0ObDpnqdtXRVWLFzc80lz/Ui4qnXyL4dOM71jjRcht/oSmjIvcx+1Lz3gECAx
	 SRho6DzXXrEUiov/J/7IzdTJ5/BIl1oSukuqvAkn4pwdTLGEldnqSoLowFBlgaVbBhiDH
	 U4pStuh+07c/+SrLTJDJo/gOjNPfvPJkRSyFcxqfeHOHLhjZdH2sVl4boXrXHyS79EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mQvRTEQsJuj6kK19ZpcmUjrINg5vWnV/m7sCjfdqS0I=;
	b=Y4Z0r8tctD7AKzprD9TxPRCe8qsg4/G0T8regjgY2TLKMPPBVHa9OJX0+ZByOc7RlSJl
	 plpx7tiDcJcUOguPhV4rS+JkejaPsjmBaGrVhxFNo5UQTVtrMV34znRn8cKbaqGQOLaOn
	 dhAWG53kEYUzTvfgg4MP0VynATRMpelN5odn9fqhRxj7sPRwKFT3x4XTbvzFqZga43UDO
	 gq0aKbfUjORxr3acE+amfY5ubfooNf+DK+ve4OLrT3MVkPnXqDdq0FtSA8GmbO+npp7XG
	 t1+WS9QYf84fJx6rE+Gy9aiRCq4EZnccdyAGFK053+RAIhEhmTLQpQcvBRr0jAP+5OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp7SxfVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B17606A33B;
	Sun, 13 Dec 2026 04:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp7SxfVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265CD1F01563;
	Sun, 13 Dec 2026 04:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136816;
	bh=mQvRTEQsJuj6kK19ZpcmUjrINg5vWnV/m7sCjfdqS0I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dp7SxfVWHY2cAP+LMxKCUhbia0nlh01/b+SfWSEERZoZHiJyMBgUmj0vzfE+a2Ude
	 ltqAok6gFLpMIFo+ONwn3FMRvxI0hntLx3einyydENDMEE1EET4DU9D3juUlKXhJhj
	 Ygac6P7y9nc4BhrmS6PSX6vWXQ6cEl8Y+3dIx/BvZb6enGU5ZoBDBkakK3gJxZkTOz
	 2uG9n+Mg4UVz5PKTqFhot+Fj2657Zt+WAxyCORSfO9UyadsM4Ne1r1SEunZviZeseY
	 vmafvkRmofDT+WxAdCtWsDhe+BGCm1Qhw10dY8Bux2RwIKLWeWqOHGLYluld/bu4Mi
	 3QHaoh/xuJX4w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9F13808236;
	Sun, 13 Dec 2026 04:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: usb: qmi_wwan: unlink mux devices outside the
 RCU
 read-side section
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681465.1630761.7720769399419220148.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:14 +0000
References: <20261204222419.1869694-1-praneethb2002@gmail.com>
In-Reply-To: <20261204222419.1869694-1-praneethb2002@gmail.com>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: bjorn@mork.no, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 14:24:19 -0800 you wrote:
> qmi_wwan_disconnect() walks the upper devices of the QMAP parent under
> rcu_read_lock() and calls qmimux_unregister_device() for each of them.
> That calls netdev_upper_dev_unlink(), which can sleep. It removes the
> adjacency sysfs links and runs the NETDEV_CHANGEUPPER notifiers, and
> some of them take rwsems. With CONFIG_DEBUG_ATOMIC_SLEEP, disconnecting
> a modem that has a mux device gives:
> 
> [...]

Here is the summary with links:
  - [net] net: usb: qmi_wwan: unlink mux devices outside the RCU read-side section
    https://git.kernel.org/netdev/net-next/c/81bb8cf1ab49

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


