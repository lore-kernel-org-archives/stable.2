Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249608;
	b=fg44Ou8X3kKhB2UV7t1iADRzuCKvmhu9fHGEwyS0oPOu89xP5osH4UuF7a2J3gzHyz0T
	 d3s13zvDQhnPyaX45fT1hj9v4bz+UuI1soviFkzhIowkeIaV+r6l56IRjGt7eHJSlFcVV
	 m+YkkQPhbQEuDfLrUb+2iEgIbw1X52ODp1Af0nETCueyfDI/XhXL6tHRQC2czyhJ3Qt6w
	 Rxs0LNeoF1CiP6icgmJ+bim062Yo4gMmcsGAhBx2plKby/B8kP/NcomFAcGOa23HpM+m2
	 iFb0AFysNgN02/V3hu9FNRJD53rgxIeus6Lighb8350AKigRjNy5OJTu/JqRVtkU3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=c0hAX+ItKQW5PuZgBK1+Ihol24ENE2P32F+B2n7Nk38=;
	b=HB/4QYO9OCWcxW7oZh0aMHsDGqeTFw9GHsI6mZtM6Pkx5fl5BeNl6v34Uj+9A7x4UmsN
	 h4pEz6MYex7fqphyCQePJCoUcSVJ8c0RMjYXmEA8MdL7hvISXkHiMphKbvrH/nIXXXyAJ
	 lhMOwE5xY9IJLVZHzJlNbtt/derHTXgWsb+w2DM8OyvO2gPOgkgxQVXBcldVXLvMKi3LK
	 ltIZFtodYYb6B2poJiNUTBlL8vAWV1oXJuZANDJSU7VO73Q20hB4GYB0q1jtA2DhAk8L6
	 u/mhbfgNQ3yeA7G/FqBmM6kHj5NV3jdJcZTTu8NBcdIGAwy6EYZNC2lwSRZdOF3OHuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UUb4/yr8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE3606A336;
	Mon, 14 Dec 2026 12:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUb4/yr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3E5B1F01563;
	Mon, 14 Dec 2026 12:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249607;
	bh=c0hAX+ItKQW5PuZgBK1+Ihol24ENE2P32F+B2n7Nk38=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UUb4/yr8VDh2DdSAX6rt6fd3znahHUaBJ0cZYLcb4o3qkIAUn4/Od8Mfj5bgRreSa
	 P0+VkpnforQComXFKqGIZHp7jD/fIEi+LfQuTHZf6Qoe59e9FcUZcXpZYqSHs0biyN
	 9/Tp/GGiWaq3cMtu+RfzVqcuuf9LLjKcqi0o+qubLz8rzyqEx6N2fcmjmUwR3IrSmN
	 P6UMsrBkb3HhpPnht2X4uo+ebpD62QT+t1Arvd9imxnpvPeLiLNbvmyMt5LEuyfvmN
	 Jv1PjPWPbO/jFYrQ8mF7UTtiL4444O+2pyz5DEKy8ewbFEg2mVpv///HnZMf1w1DlM
	 gWk9juewBhIMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B173808236;
	Mon, 14 Dec 2026 12:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net 1/2] can: gw: reject frame format changes in UID
 updates
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179724960640.2874686.11372505102645840963.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 12:00:06 +0000
References: <20261211183209.55813-2-mkl@pengutronix.de>
In-Reply-To: <20261211183209.55813-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, dennylin0707@gmail.com, stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Fri, 11 Dec 2026 19:28:34 +0100 you wrote:
> From: Hungyu Lin <dennylin0707@gmail.com>
> 
> UID updates replace only the modification rules of an existing gateway
> job. The job keeps its original flags and hop limit, while cgw_parse_attr()
> selects modification functions using the flags supplied with the update.
> A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
> operations on a Classical CAN job.
> 
> [...]

Here is the summary with links:
  - [net,1/2] can: gw: reject frame format changes in UID updates
    https://git.kernel.org/netdev/net/c/0fba90969c68
  - [net,2/2] can: j1939: fix "struct j1939_ecu" refcount leak
    https://git.kernel.org/netdev/net/c/9b66149381eb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


