Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764007;
	b=yQlgAXTeQ94eNBFaH3oclEcPkL/3QpN01Y+GBa3qLEsMurwOt8kUSoZLN9BEgLEXhf+2
	 6ZWJfBjA45JOA1l0ncOel5aP0188++eRC3NwF9P4v7i5t4ZITPuSCX4v7vHDAgIZ8bEnJ
	 Se88+EnA1JgFYvptqRqoc2TUxITqXShdlb/yhfWJmlgweQQeQWHo3clQiJy21oY4uj/ct
	 rxTlCYrlAET4dVh6uAkQIs18qfB/wwVtYRxrD/6ezHa7th+XU+Z+/rVeLRW3y6emODLQK
	 tfqcV7Ws47qY2g8Mr67JsdNDAcuu5PTrVSKJeGd9YyztoDuN2D43MMft+YgK8rPUaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9yoFTwFb0Dlpjdg8CcwMK/Ld+vyhLY50f2Ah2G1uIkw=;
	b=1vPHrRGkHINEkX1XqUQxA4ygFm1vQm/5RepcXOuZFMm21/I62rKt/h1luDW8wIxOzDd7
	 GtKfnfXbsatLZJJO1TSHTfH3zNfVodwDNvOta+inm8tVL/RCpLQCZWe+Gvs8UK8LjWTgT
	 /TIVsA4RzsGg9hrJl2VUAWKriEj8Wy5vhVVOuf7ZjAbwzgKyYdmHWnNt712/BqbAIC1Jt
	 xyA9ccj9MmAMluA1DWyVcVKNbQY773PCSbeNtBe2r5DFVUAgc6pbB5Ix/efxxscMXhshc
	 uopDuPtCUvwsEOSDJwE1UkM4p/UrINmyDIPkEF6SeFyPAMd0E/v3QWkp/ueDK0jABrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv9QCsgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D891A606A68C;
	Fri,  1 Jan 2027 00:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv9QCsgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36BA1F000D0;
	Fri,  1 Jan 2027 00:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764007;
	bh=9yoFTwFb0Dlpjdg8CcwMK/Ld+vyhLY50f2Ah2G1uIkw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Tv9QCsgZ13ss1Il2i1b1osVeuXcuVZPIVdeOpOnMk30h7la3eWjVLDYVRDEFZbO7a
	 KKyW8GclbHYbosSa5AZuVzH5ejdVjN0EQPR5VE1mkDjAgwkorGS6duFYWMmf698Efp
	 17/Z00tADIPtVyR2yEUgG26WmXdF1hpp98SrdD3zxuafW1VQCrotMKxgN7yFHaKZ68
	 0kpx7I7Eyy1i4o/7/wQxMMAvF8Dm+xiHaKmRuyF4fwQxIB3mjVeTwqIxOhCPxQejqc
	 yyLuJNrChu2U5TZxf/jM6ggHEJ7rm2Vj5AFa4M+NxbBx719g3ZlsFVZz2zbqTIX7Aq
	 TXEvVXtiR9lFw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AB7A7380820F;
	Fri,  1 Jan 2027 00:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876400628.108352.7366260225727048039.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 00:40:06 +0000
References: <20261226-b4-rtl8211f-iner-v2-1-5b033956fadd@iav.lv>
In-Reply-To: <20261226-b4-rtl8211f-iner-v2-1-5b033956fadd@iav.lv>
To: Igor Velkov <iav@iav.lv>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, biju.das.jz@bp.renesas.com, shenwei.wang@nxp.com,
 f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 26 Dec 2026 23:07:04 +0000 you wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> rtl8211f_resume() writes the saved interrupt enable back only when the
> PHY may wake the system, to undo the PME-only setting of
> rtl8211f_suspend(). A reset of the PHY during sleep clears the register
> as well. With MAC-managed PM phylib does not program it again:
> mdio_bus_phy_resume() returns before phy_init_hw(), and phy_start()
> does not call config_intr(). stmmac does not call phy_init_hw() on
> resume either. The link interrupt stays off, and phylib, which does not
> poll a PHY with an interrupt, never sees the link come up.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: phy: realtek: restore the RTL8211F interrupt enable on resume
    https://git.kernel.org/netdev/net/c/ca27143843bf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


