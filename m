Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468011;
	b=jujkFQrDQyMC9g1sucyciuDIQ7CtHYbji4MkyDtqIK1JKUDIVQ6FilakQ4ChYnp1IOCY
	 pMmdRDKsyfVRHgJ9jEgaahVHckw/3lLlreRLwThrq4dBrtmuJYdXKDFYITq7czgtXpz9u
	 U+RtATsWJvl4ZhM47EsvXFSOkPWScrsDGDJd5RNZB8Y678ZP33fduPec/1y1cvHlGhFVo
	 wNcn/r+Sq2J4jGFrtwi2PS5Ie/y594RYS+sg83pZdClRbGRJTAgni9ZnyLTH1cauajaay
	 wigS6or+8XNsIu3zXpdjh7WQuoC+gAFV9LVVnXypmzaYr8BFi6Ng8aDBPjGtiNxxLBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CL2V2hiV5YE8vRNI26BgRtZkFCybVTs6+20SiFadcCE=;
	b=FayDrTAaod+oqJNIc9xMGfKMASXBr7E1UtNRyS6f7BGIiT9C4jBAYC4J4izX5EtNkObz
	 YPRYpkOrjADZSVrWEIpM7gxWHidwlZOpPcyGAYhYBV3wGLfLwKavsXlSIsPbuy2phaNj8
	 GkPNux5FaZjQvJBpy0/tq8RhRZyd/w78lKzmhxyapuNhP7fv5Dxlufh3/HZI/Vknl9kEs
	 qnxEMVkc0rFnXhA5NM4d7R3EdO5ikn1uDxAIrAdHs5a3CKIxiBdyaWqSgjaEOJTywzlZC
	 a9k++cJE5PIhNGvSNFSVe/va3mShkpptRARrwTswpQmn3vvUbg+oFKhvAIJD3M3yV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXErFXsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08941606A32D;
	Thu, 17 Dec 2026 00:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXErFXsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2C0E1F01567;
	Thu, 17 Dec 2026 00:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468010;
	bh=CL2V2hiV5YE8vRNI26BgRtZkFCybVTs6+20SiFadcCE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UXErFXsuO6PnZflqMvDHfL3j/oIVo+d9B2M2/a+wiE0XDoW2SDWeAqph84sXP8I1M
	 uO3rxFeG33QGiEdyCgw3p5OZlk+00EE7XT1UQLgSsxEkPvUzHzslyPyNbFU01brwcL
	 k6Jw9gvnJX8YAeFUev9duDWd6lsgDil8eg7MeE+Hk/jbJHBud2iwesRak0UHWRzUoZ
	 lSS17auFstH5Vo5X5HrsRxaByz7/51xMdkSX5hJ9xDaAUPReoYuPIVSUMYSBl5TblL
	 1uGHMcgEaVYxwn5MuRqTBCO+gqXc2S/iPjZSlekV0v6aC4EunzAA/YiHixGL36q+HG
	 UxWDb4xS867MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AAB3808236;
	Thu, 17 Dec 2026 00:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: cls_api: drop the filter reference on a
 failed
 delete notification
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179746800915.2029169.9288688952204238754.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 00:40:09 +0000
References: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
In-Reply-To: <QDISC-GOIX.v1.r0.20261207120449-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, vladbu@nvidia.com, sashiko-bot@kernel.org,
 victor@mojatatu.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 03:16:05 -0500 you wrote:
> This is a followup of commit 7d5509fa0d3d ("net: sched: extend proto
> ops with 'put' callback") as reported by Sashiko.
> 
> The issue:
> tfilter_del_notify() builds the delete notification before calling
> ->delete(). When the notification cannot be built for a reason other
> than -EMSGSIZE, the function returns without deleting the filter, so the
> reference taken by ops->get() is never dropped. The filter and the
> actions bound to it can no longer be freed, even by a later delete.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: cls_api: drop the filter reference on a failed delete notification
    https://git.kernel.org/netdev/net-next/c/a025d8e270e7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


