Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778807;
	b=oq1+9FUs79GYp6xEf5JdYaYBN9K0UNo21t9TVEY33aUSpHR+Bq01DWBAHxNYUdKhRpKv
	 nYlNCoKjEX/bNB9JnW99hRUrTLwnCGc9Dboe/QK61PecJmsFdDOZOUxL5SqnVJrq/oyHO
	 l0WdndM9GrabSIgZSlzAIUGqyu9kh/0pYEUwNLZdlqTSYPy6sb7dEurVpr9W096VBBwFT
	 AJDedPXWo/pceSolVGw/M6PV2dI8GhgJNnCF69G2hV0EQH6R7GA+twCo/0dDhJs5xLl9M
	 zaj5YiVVO/CTFBfINNCXboPUPXLmyg6wrrzR8zMCo9rXfSH9QGKSWLbjOyLSKZtbSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Gl+NFDyvEIY72GwCn8QQmll41gHGONeqRooWPTQXFXM=;
	b=ePkn9E2HwGrFQXWX1yuHXx9TUUgDqX9z6y/OE5zC9Aoe221dPDh001gPEwlpvWHRbEQn
	 Y+COmXgINXKQzarvGPMSGx19zXuGzdJtgxqKF4uwJmhLRGXUnBTmzCOXB5LCAA1kBGtyK
	 iDjQUblYqvwxbWGoVYhTIjsV9R7RC/wGuojuPGtgp9HmVBBTteW51GGegTv4ab9STWo62
	 cMzBpMgQIJi8ErnYAlMeUX1pIfm+TnUvtDY3Of/nO8HbaFWic0mbHqTp4QQgfuCyBNxtr
	 Xx/sC+X1bEkeCALQsXrKuIQdE5kVCn3xPv8ZHwsKFW3SH5isz+Mai+o9cG6H50tc5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lE/9RGDd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FD1606A32F;
	Sun, 20 Dec 2026 15:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE/9RGDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850691F000D9;
	Sun, 20 Dec 2026 15:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778806;
	bh=Gl+NFDyvEIY72GwCn8QQmll41gHGONeqRooWPTQXFXM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lE/9RGDdcUW8JmVDeoZ1sSmOhN4k7A8W0+H8K3v8Tqdp0xDY44ru5iSbDnsJLMlRe
	 objjQCp0ROFC2GBjfKOAQaHqrGzE8m57/YElEEeSpAJFbVMv0I3nobnFx9CFLXlFB4
	 dE1Bkm2ebTVOxm3RrS5ymutvyYa5OeCCW+EROamiHhJT1vxNkj+DRsTwf0DhNqc+Ym
	 s+PP4S/xaf/PbDdKtDTIpq0mG9j9O83Po/qxDJZvAj65KF3/C2mjcgcru+kmXCBBQE
	 hShHgZ/7S2wykzdHr5CM8inGMvWzFCqGQbsuRDlKLrRVynQ19WiraiHr0BA/H1hkg0
	 0wVeuLxgKID0g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC0E3809A18;
	Sun, 20 Dec 2026 15:00:06 +0000 (UTC)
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
Subject: Re: [PATCH v3] eea: do not credit TX completions without a matching
 descriptor
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777880501.2817243.14246023953560623830.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 15:00:05 +0000
References: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
In-Reply-To: <20261216022918.36188-1-guohongyu@cmss.chinamobile.com>
To: guohongyu <guohongyu@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, xuanzhuo@linux.alibaba.com,
 guwen@linux.alibaba.com, lulie@linux.alibaba.com, 13057616121@163.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 10:29:18 +0800 you wrote:
> From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
> 
> eea_clean_tx() credits num_free for every completion it takes off the
> CQ, even when it maps to no in-flight descriptor: an id outside the
> ring, or a meta whose data is NULL. num_free is the only transmit
> throttle, so a device that emits such completions inflates the credit
> count past the free descriptors: the queue never stops, the free-meta
> list runs dry, and __eea_tx_desc_fill() dereferences the NULL returned
> by eea_tx_meta_get().
> 
> [...]

Here is the summary with links:
  - [v3] eea: do not credit TX completions without a matching descriptor
    https://git.kernel.org/netdev/net/c/037d5ea78604

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


