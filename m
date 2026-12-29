Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507207;
	b=oo3zbvAYEGah34oyaH8Km8ozaeOB0irNM3AmmLGUmVR2pro4YBtxPlyfRoHZTwqa3ijs
	 gU3RCMU2cnqsaCXPRO/nyPmNO0CQOQ+oLznUy0j2b7v1ILxu0YnbMDpbvZdKYXylbnKPw
	 R7CC9+GQX4Www0F0LRThRfF5zNqWI4LKP33XM1H7x0b9tug1nCvAVZAz3NOf67tqOt9ye
	 JBRsiQsE/5ZJqiWyKmsDUHOhMDKboJnD6ehNLm0Z+XJQ3vreNw11raJ290a/4V42UXPEp
	 /SW4rYzI0YXQuMhtiV+5b1CnMB7//1WxdZcCd9uR42ogJqmevy4sJDUdvsEH/mu4N0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=z582PexI3mGFa9W+jU2W84JjqgVcb95xTlZusho4O1I=;
	b=nZGXPT4kVbi2GeNKHBo+XSm+/EwWcj2a0cdhGt91mO12+Qfb/WEN0cQ/Oi52KYnM26U5
	 Jais4MJnxd2GmyAatnLcGCH1IgV2pFYnxSeOSFwifKw+Jt73socA9iHYv8mnevrmC1FTS
	 9YdjqmfunZVe2yINs7+aL5MQ1KdO/s9D8TnHAi1LTr8JLaxIoECNIlFwMthfm2w+h65QS
	 bXgSSgrGC3qMi3ODG2aI1QzpcZHGR7B0C8HTCGnvy0buR4Mgg7WpwItkLcw7z8yIQKlZv
	 8Hni6JJ3EDKbSCAppH8T388Yn9gsdxj5GcobKpJxxRg1Y9HYf8MDVW8BtucNCA/kMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K3/krFq3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4164606A31F;
	Tue, 29 Dec 2026 01:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3/krFq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854AE1F000DA;
	Tue, 29 Dec 2026 01:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507206;
	bh=z582PexI3mGFa9W+jU2W84JjqgVcb95xTlZusho4O1I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=K3/krFq3CdJZIuUAVdnKqf3PRFa/w7VelUV7yULOgMm+XrKdUfCDYYXQHdTxTvQ4a
	 FRZIbB2ELab5g+cLVx2SFhHnQZZqgoFHVDzeKYxgWTAVCjR92Df6OJt7NRuRYnioKy
	 rpBWuRdf0KPH9TcXkqrh4HuiVNKLdYkDGAgeQ664lYCkRsRdwqCtQ1Xbl+iVBeW+yn
	 fzaPILKYtf8BOAQ/ESiEcn+lVaLsYgUNdb7OQf3P8xXMUhSUzrTyO7Sbd0eZxsouym
	 n8+VANPSOjDlkPaVddkpA6yL/ynHE66Vc4+kAMojXO54GMenxR/w/XzaS3STDaDfC+
	 s+YDgOR0tebCg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79D54393106A;
	Tue, 29 Dec 2026 01:20:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/x25: keep the call when a signal interrupts a
 blocking connect()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850720504.2099459.6456947229535474956.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:20:05 +0000
References: <20261217-x25-connect-signal-v2-1-5af259e9302b@dev.tdt.de>
In-Reply-To: <20261217-x25-connect-signal-v2-1-5af259e9302b@dev.tdt.de>
To: Martin Schiller <ms@dev.tdt.de>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 09:22:02 +0100 (CET) you wrote:
> x25_connect() sends the CALL REQUEST and then waits in
> x25_wait_for_connection_establishment(), which returns -ERESTARTSYS as
> soon as a signal is pending. x25_connect() treats that like a failed
> call: it drops the neighbour, sets x25->neighbour to NULL and resets
> x25->state to X25_STATE_0. sock->state and sk->sk_state stay as they
> are, and so does the call on the peer's side:
> 
> [...]

Here is the summary with links:
  - [net,v2] net/x25: keep the call when a signal interrupts a blocking connect()
    https://git.kernel.org/netdev/net/c/c6b69df66516

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


