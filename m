Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627608;
	b=TMOgeR626e7Se/p6ebJrzUKFCBkoAUb626EnzfX4uIVu02V3XHqdGRciOzPy9txVCnJW
	 sMliGjpEF6cUdjjVUxfGxfEhoZrYoybAh3asc98YMNGwSZViCbzbSgLWlBdyaeQNMrhHd
	 hxMzuWbJiPrIxfL3qA171DTqjUQvkBs27hUiiXMxb5sF6fsap+CBmuia7Fr4d8hefRDug
	 J3Ucb8Z2uuuA2hItXfAbRnzw7uYxFjWysYzj4Mof9usyicf0RCiGC+4zsRaf/ghoNFDAT
	 hCePzVoLbDKJdPsTmzgiaHXTjP3+7yDA+HdhIUjuU6FZTSWRxAgBlcqlNupmV0/vTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XRuMcMoXq4H8Db8HocR8Xq8n0YCAoWYTmJpF3dbSyHY=;
	b=dnX7MF9n3QqbzExsIGR8y3z4B73ArJbZgiHX5uaJxIe83y2wlrA35BeOz6dQhyFOuB8y
	 nBnodgq12A2n+p80uDC89HueHAZwNcSU5w8m75CzyC5HJp5S9tsUPwSZ4gCmuHSgQ8nH3
	 6oKtMAiumhTVF3aaKUpUgpUpAcR/QEZp8pArBvETrdtw85VZazIPHXPMimFmPbKlNy5bQ
	 Epgwz9MXkwloNc2z2+d1+j49ET3cH4JX0z4rlJ2PvIDv9F6QjF778lvLRXHwJ6gpXkalY
	 uKzXs0dxktKbPoy7g7MJtvHZtUUn4/vZfK5Y/Y7xIpKygyrbIrbM7Cva65oksmMfzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcy532Jw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3593606A695;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcy532Jw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8711F000DC;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627607;
	bh=XRuMcMoXq4H8Db8HocR8Xq8n0YCAoWYTmJpF3dbSyHY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bcy532JwoDITRMFTJdaHgSjU9awy/sLa0qgmC6Nlcnen6XMpnbaNWRLA7Ur1uFf9r
	 AhqBozpPmc5g300bZ8Tp2r9VgzQ70HaQXKSBc9OVT4jUwAIe35Su9IOSJ4+8Okrdxu
	 RziKZKJPY3081Ow+ZFPbgOKPXd+gaeQ5MzLbbJrxt7gki3ldwrIe8splONtjtWMv3d
	 zfJcrFyOoreg63RV6kH+D6pawOXUDSuxOa7Rm8Iq2a0dd7brXhmIJ+0NPkQpi5SpBY
	 AgYnHLRTuM3pvuneFsJMXyK0ifi5RNSVW6svNIK5s9bLKddCfWV7O0h3+9lkUNhBLe
	 KnKCa70mP90SQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACD43392ED58;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net] bna: Keep debugfs accesses within the device resource
 lifetime
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762760626.1954768.10213914494732414640.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 21:00:06 +0000
References: <20261212071241.166589-1-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261212071241.166589-1-23159100078@stu.xidian.edu.cn>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: rmody@marvell.com, skalluru@marvell.com, GR-Linux-NIC-Dev@marvell.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, byu@xidian.edu.cn,
 wencheng@xidian.edu.cn, 26031212453@stu.xidian.edu.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 15:12:41 +0800 you wrote:
> KASAN reported a use-after-free in bfa_nw_ioc_debug_fwsave() while
> bnad_pci_remove() was tearing down the device. The debugfs callbacks
> can still access IOC buffers and registers after the driver releases
> them. The same ordering occurs on probe failure.
> 
> Publish debugfs only on paths that return success, including the
> diagnostic path taken when bnad_ioceth_enable() fails. Remove the
> entries before releasing any resources in bnad_pci_remove(). Keep
> conf_mutex unlocked while waiting for active callbacks to finish,
> since the driver information callback takes it.
> 
> [...]

Here is the summary with links:
  - [net] bna: Keep debugfs accesses within the device resource lifetime
    https://git.kernel.org/netdev/net-next/c/d1f0612dcc29

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


