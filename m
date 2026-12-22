Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975609;
	b=lbhvpvML/bVfj86tXpWsS537mWuOH4lRcqJtAFNFXGwTeIrsmoNH5NigVz1GVZE94Fuo
	 Vp+TjdWJuSffD027Cwg0hYjoP5l7wKcFJjRFEoT4fNYC73MTTlHOzY27enCrAdFxDQi2y
	 qhaId7mhXTc2i85g7It/2tf+E1noJCpO3GT3L+Uv3VW/LkLAcwqJSXQPkUq6CqHHEvIUZ
	 lC82FDXH9jNyTt3H5As9r9Y2u6SE1IjIUXlPvOUQfa4p+SNIMngjUN6K7T6ft++CskNra
	 RbyL3dKolnmmBjzfvpyC6LYLP5Y1yJ2FbphZwyGTcb9k1ii53qaEiRQf2d0gBNRGwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7L27lO7EHCSlvvItOqbqCic+66vxgPClUrsrTGgz0JI=;
	b=gYRSnZEnAjSJfDwSyx8sRDNhI6HO8ARTykQuRICduPdG1PojwqhegFpjdcWf6cERRQRr
	 QRc3DkDDvmjMyfS+jYSCEc6/hc22o6SJt/qRw1aPzss+w+/ueRXlsw7NNJAOO2lNko1kU
	 i6f5875qPgTYbZmyyEACRQLBVyE6By4VXR5VpGB35zLbrf79S/bmBjDHJoliYcPoD0+31
	 HnexN2g6qqPaNfntPPw8YTFbciISvzuPKNg/dDAnytzQmJuxoq1uUqKhEZk0LkGuChHh6
	 z7JMM6BUUiavhrN1l9YdsHmre8+kXtuwgtWNtYkc3F98zAlbt9x094waoVl6PSuRvLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChG3ZPNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64445606A33A;
	Tue, 22 Dec 2026 21:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChG3ZPNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2ACE1F000D9;
	Tue, 22 Dec 2026 21:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975609;
	bh=7L27lO7EHCSlvvItOqbqCic+66vxgPClUrsrTGgz0JI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ChG3ZPNj6VxR4uU/99htOf/tSzqgVrybeExejG3asnsLLmhkHuk0vgFnfi19HN7Vl
	 LDn3vFKdBtq+PXqvSQYW5hRojWY6qlvhTR7HVTM+t4YHde3nCOoAXxjpFCXlni3eBR
	 kxIObOqqtaSJyqMZdV/wc+FvfXy/Fy9dLk318FfUJ2JOzaXrJO2pX7B8vVN3JoxX1D
	 Ehy6Pn1cHTbOXkvII1ZqX7QDI+o1A2jSr+Ao5OHEPQwuQtZaLvGtiB/v7DVqzz6jHM
	 zZbbab0m9tZDzjoP1NwBiWd6rkoxlak1UwDTj2hvL6dQd0E37H+mlrWXqt7kIxQeCV
	 61Yp0Ug6RI7OA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C533808236;
	Tue, 22 Dec 2026 21:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE
 and
 SIOCSOUTFILL
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797560749.1300017.17513702448637664316.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:07 +0000
References: <20261212024306.8691-1-zihengw03@163.com>
In-Reply-To: <20261212024306.8691-1-zihengw03@163.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 10:43:06 +0800 you wrote:
> dev_siocdevprivate() dispatches SIOCDEVPRIVATE ioctls without checking
> CAP_NET_ADMIN, leaving permission checks to the driver.
> sl_siocdevprivate() allows any unprivileged local user with a socket to
> modify or delete the keepalive and outfill timers on an active SLIP
> interface via SIOCSKEEPALIVE and SIOCSOUTFILL.
> 
> Check ns_capable(dev_net(dev)->user_ns, CAP_NET_ADMIN) before updating
> these parameters.
> 
> [...]

Here is the summary with links:
  - [net] net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE and SIOCSOUTFILL
    https://git.kernel.org/netdev/net/c/559c21ca503e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


