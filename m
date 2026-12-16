Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393613;
	b=AoAex2NHHfYY+IfhiuGVdno/M/0h+MHKoXacR5TSSwcPVpJhPtcA/kAZE3vqBkWJzK1z
	 Sp0WXQ27zBPA5YG91dgmuslYJ9uQWUK9LS1H/+a3ZfDcQEQDu2ZQonf0U8iZjn+zwrHxv
	 WKwj4+EYz3IH13E7bS88xaqrLJ//PFmhIOveXCRBC0xpyExU/PXw1hVII/XlwmT+AT08D
	 qQsTgek66a7j8hI+oZ7ZzRowtIp9/YMD5w8EIJwVBYKa/8fxMAGYjf0M5Wms+Y/pc0B1l
	 Pha7b/LngneRlUcLPKchKJBwkvcMZlNA8jJqSBsKvpwbhsvVcjBGtGZL+bBdJC76c5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HQdgj3UKLpsPPZtAz7cnyFI8p+vGxOs/daMg2gKeSjI=;
	b=W6ao7ikhrZKlvwi1X6EIq5muLH2WFB0BLY28eS3sxseyRaFYXn4nO/wobLwcyrN8bVMa
	 0SnLMoGke5O20sPnXcCM9iYnv1M3Gyv+IjsrNKii+aqQjQLxWh50Y8fpn6QkWATdHDiNK
	 p4nVefida49CQNaQ6zW7aPFgViktmFwNosOGcwF9OQ1at5yg0S8R2bN+BT/MnuWPCwYCv
	 bdIG2vpZYKu78PPe9EB5QYBXPdKRhRKEqKxiIP0EnKmQel5MZJCB2x8G2pKS76z25SBtL
	 ry1Mg6YZPrtJFVVQth8SndCeKIKJzkyBIDMxnJW4rNDb1XPERGVxRMflLsmJL1WTNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muwwJk6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFF2606A321;
	Wed, 16 Dec 2026 04:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muwwJk6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0AB1F01565;
	Wed, 16 Dec 2026 04:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393612;
	bh=HQdgj3UKLpsPPZtAz7cnyFI8p+vGxOs/daMg2gKeSjI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=muwwJk6k56oKGzLtnbW5TBUWTTR+3be5OI23aB3t43nCveIAoAZtnX4+vlyHquRzq
	 iW7+ZXWnGm9scuJA6iDrqNI8XlwkIfSL6x8tyggqoRZAjVl2/CDMsyjBel2ufdFzcD
	 3RHb+/ypI+9sXiGuyZIp6Ox0r4UqYCaOaZxMExC1aNj5y8Lnz571XlWFMZrVZCUfK3
	 p3oaoehw5nL5iLvPUUCL//hMIcmsfMOBYtz/qtshFhgTk/9Zs/v8e1PYzvS1ItU9g+
	 2Ue0Me3XDXCdHbb+MW5N7BDcttvi7lvtKHXl0LKSTzeLM9t2qndV4sQRBCmaCmI7n+
	 KkFl9NwHfmL2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BCA392ED48;
	Wed, 16 Dec 2026 04:00:12 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] igmp,
 mld: do not send empty MODE_IS_INCLUDE records
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739361139.846116.6965659967581871121.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:11 +0000
References: <20261211192103.207547-1-ehagberg@janestreet.com>
In-Reply-To: <20261211192103.207547-1-ehagberg@janestreet.com>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, dsahern@kernel.org, idosch@nvidia.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, jhageman@janestreet.com

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 14:21:01 -0500 you wrote:
> Linux can answer a Group-and-Source-Specific Query with a
> MODE_IS_INCLUDE record that has no sources. RFC 3376 section 5.2 and
> RFC 3810 section 6.3 say that no response is sent in that case.
> 
> It happens when a socket drops the queried source while the response
> is pending. The other sources of the group are not marked for the
> response, so add_grec() finds nothing to report, but it still emits the
> record header.
> 
> [...]

Here is the summary with links:
  - [net,1/2] ipv4: igmp: do not send empty MODE_IS_INCLUDE records
    https://git.kernel.org/netdev/net/c/6cb22dc8d3d2
  - [net,2/2] ipv6: mcast: do not send empty MODE_IS_INCLUDE records
    https://git.kernel.org/netdev/net/c/611c047256d4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


