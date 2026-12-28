Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500011;
	b=v1iT6t0M5lQ39AT1l9ClSa3lf1WdDdOfEuW7laMS6Ly2IBv1ziugcpaKP2YxccQGBKdP
	 4K1rvpW5C/4EsR29pG5hCwoepqBILzFwGHzyTRpnsJn0WHn8zskg+02f9M2UR+R3L4Snm
	 y3/2bV9EZLenqKXadqbj/kx4tpN87pFzEN1TkWSAZqJTcFUZw2pBB2np/Z95w2QbnBvio
	 aNdcQfUlV5p8suyatXUQgCVeMVtwzTa4q3ciYMdlo7M7Re+2V1BIj7T0tVd8Ne6gOYNis
	 Mdl9IyiOY28pHhyPmtxqVC+4zDTS9WCEl1pP90zemVWKUutkgU4iQGR4jaX/q/Fv1Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SuOwpFA1Kv/r84uuZEd/Siqc6SNF531eZc1B4RWFX6A=;
	b=fbk8Z1vfJ/wXpTh33GTcsFN1k/zkC3PAWoBhse7HZd5s6Bk3rhfsvqQcPLWm+0dT+XrO
	 afB7pC9D/9fyZRcmjGE/5nrXBJfJDGMRSHgN4/ikppUQnd3thU4WMpgFmOI3GXDrOAHMI
	 4jgEqqAXxB2IdBO6uRSD7Hx5p9xPKM+6+8zC8tpts7nIThKyjrNxS7GFllZMEOm+rIGVa
	 4HFbZRVjxMQH+w8oGNrtch2MdHJPdUBKtSFrxoGdfVWDaLEP0A3rwOKYkpkcQHtfMGD4T
	 gmHTKQkA34utdVMRrhXLiZYr9lvgZywQh7W0KfuQrbtv8umGjyMStyFt/7wHSsXDOiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXhPEr3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7744D606A6AA;
	Mon, 28 Dec 2026 23:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXhPEr3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDEA1F000DE;
	Mon, 28 Dec 2026 23:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500011;
	bh=SuOwpFA1Kv/r84uuZEd/Siqc6SNF531eZc1B4RWFX6A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eXhPEr3FCdMvwfNr8c3IrX2jBsy3Y8OBPWWHvyQmEzZI3OhxHGHZZZcNK4hBOBBO2
	 Uk95niD93vYVGohZhjp8Bom+SB7fNRi9xdn71nFof1znIrWyni7FEvzuWJ7aVvgKO0
	 OJbxK5H3grHDFBDRpsanc3gkAhAKlO5i71M1Zk2fVfRgEqfh5c7Sp9vQD2rNJwuAk8
	 SMkYmI0BFYbvYTUMHd5Yqiag66CmmrRc/6pG0zjiu9RnlkYeWPRg1I6KPpiM787p2O
	 pKVeGQxwB0UJkZyX+4yuQ+nVCSFXN9hH0QM8jqqEACEJGZ2v5HO+HKDpYEL37HFFrn
	 1GiflLjB+p2KA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D8D393106A;
	Mon, 28 Dec 2026 23:20:10 +0000 (UTC)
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
Subject: Re: [PATCH net] vxlan: cap the headroom inherited from the lower
 device
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850000953.2058907.12755687322348911449.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:20:09 +0000
References: <20261222001522.2075833-1-xmei5@asu.edu>
In-Reply-To: <20261222001522.2075833-1-xmei5@asu.edu>
To: Xiang Mei <xmei5@asu.edu>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, co+f777b57e052ecd7e@bugs.sh,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 17:15:22 -0700 you wrote:
> vxlan_config_apply() inherits the lower device's headroom without a bound.
> Stacking vxlan on vxlan is limited by MAX_NEST_DEV, but a bridge moves the
> value sideways: it pushes the largest port headroom onto every port, and
> veth mirrors it onto both ends of the pair.  A vxlan created on an enslaved
> veth and then enslaved to the same bridge therefore feeds its own lower
> device, so needed_headroom grows a fixed step per round with no nesting.
> 
> [...]

Here is the summary with links:
  - [net] vxlan: cap the headroom inherited from the lower device
    https://git.kernel.org/netdev/net/c/d41c79e10ccb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


