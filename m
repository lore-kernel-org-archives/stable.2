Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136822;
	b=Nm9RfYFPXdaUSnqjjpfoC9/Wn6SIyj1lDt0EwLA5mb9UOOxrZyBENedsgrm8DyzG/M8L
	 psZO7Mqj2nmLJd5EazLmPVmuPid2PIsJVxxvEPuAmreI6mdFrc3obC+ONivoqQIEwWVPp
	 PB8fI79Y0ym5zJrPBj0f6n44c6Gz6DDtwBTeEvthmi+Se37fLDB4v7szI6El7J4pWrvmD
	 wULOgtgTDUHY8A1clrLTnapIFY7sEw6pdzFC8QWM32ghM7t9dG86k2T4eoXawFvp1K7qL
	 7PUaCvrjtQx4qQr3uK1RzV1UTBrfXi5pzXmxaJ1vi2hzixBjifuERr8kQd9yoKSGT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136822;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wQJrwIZgE/lHn5/LerEdiqP+OUEQ+L6tYQOBeWKu07Y=;
	b=KuHBtdmxJmo4Pc2T247dvDOMM2Iq1/ILHnWwy+YYVFdPcYk2JSkg0MMqKRFJE6foxEeG
	 XH+D8GW5xudUfZO+shBW/wggI67GrH303e1GiHuE5TRmdEShPLJ/tKKyj6PfaauQ0GKUO
	 HyNxTrPlxniP9sMy2m86eVGoetaGA23FZ6xbHa2uIhdXV+CFeeMJ4rowogTtZtiE+iQ9l
	 fY0cfa9tM59ZdDLYHmmWhVhSZysIh4mNMhFrFvosxZVOWnxO4CZIBV52BgEj4uBbr/z0k
	 w2yo0dhXSZOUFkD8N0nmljSLv26U+O65BKoMjAMtSAIofKU2zzmevC8T39CKtRpYDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJkvI4ic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0D6606A690;
	Sun, 13 Dec 2026 04:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJkvI4ic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271001F01562;
	Sun, 13 Dec 2026 04:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136822;
	bh=wQJrwIZgE/lHn5/LerEdiqP+OUEQ+L6tYQOBeWKu07Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=dJkvI4ic1wfCIkAl4loCA2bjTn9mF9Ux2gkmf29t6HPcfHGnrN0QinYGJjw4SOr07
	 1m2KAMKatNdPHPbT7iepGd2w4142OmWYn63AY9fv7sjn2y/NtZNdxkYej6/8FNyUaS
	 SfYyeWmbc0NwiJ91iaLAck85mffJa/qxwpl9IqboU4wiHHfrdBbjs27GUUC8sMQKzg
	 AcEujZbnE+Q1CtMZwA4c2TpSG/P+JC9ld8ITxNzFqV04HcNPJSR/lyx6QkWKoWu0Ft
	 4nDxJwA7CDwyijEpA/eqLx4pBa3lcTEYzlYJzwZi7Jkavl7JUQjQa9VmMCcZFyRM+d
	 HZljyHHLpe+vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA193808236;
	Sun, 13 Dec 2026 04:40:22 +0000 (UTC)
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
Subject: Re: [PATCH net] net: phy: motorcomm: Take the MDIO bus lock in the
 YT8521
 LED callbacks
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713682065.1630761.16946397150803777959.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:20 +0000
References: <20261204184945.1687040-1-praneethb2002@gmail.com>
In-Reply-To: <20261204184945.1687040-1-praneethb2002@gmail.com>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Frank.Sae@motor-comm.com, shaojijie@huawei.com, amadeus@jmu.edu.cn,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 10:49:45 -0800 you wrote:
> ytphy_read_ext() and ytphy_write_ext() access an extended register by
> writing its number to YTPHY_PAGE_SELECT and then reading or writing
> YTPHY_PAGE_DATA. Their comments say that the caller must hold the MDIO
> bus lock, so that no other access to the PHY lands between the two
> steps. yt8521_led_hw_control_set() and yt8521_led_hw_control_get() call
> them without it: phy_led_hw_control_set() and phy_led_hw_control_get()
> only hold phydev->lock.
> 
> [...]

Here is the summary with links:
  - [net] net: phy: motorcomm: Take the MDIO bus lock in the YT8521 LED callbacks
    https://git.kernel.org/netdev/net-next/c/070d6fa73041

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


