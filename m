Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500010;
	b=Os+dAX0eHzxdJr1yfDmTSfARGibFZMBs0Xd7pL4Yop/4QEQSwJMbDl712oXWYZVGjG8/
	 BvjjJ4E06GkcXdmTE4suwEP6WLFeX8kbguLipDz2qFu9NZwAJ4r3l6wpokiy3fUCepUSK
	 /becC0Nz7Liu+ZvCIzRwSDNBX2gM4ipniQkOuOuaybfHttlzmm9uYJOgkIEnNdQDDSutQ
	 uMTwBqwpMgX2hVs2UooMPWy2Gamhlcgn2iVJomjET8hXvWokMlfiU8wLbP/G6AeTIvP/F
	 fDti5lmLNj6Eo7HH46wUTnSsUWf0cv6qOMheKPEMwTVuLkusJoFu3bL66xc5FBeAOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Io+fIOk52P9mxWls6ddxf0Gjm55s7t6VD2IhZHsHigc=;
	b=2hvZ39S8Ge2mbZcJ84ZB4+teJJNXIz53Vlzu2t+ZRqIjK+24kQ0qNlo0eZbPTS+6ao1z
	 xIb1qGAoi1++mKA/6LvbNlUA8Wcybqxgk90wtMxQBLshSIJjuBmLRQwi65p4GIJU19fh/
	 P+Rvz0oyg7czii5HIhktHKapEJNy1YYX3DDeum0xqCtxEtr9PksVMUk6U+iPyVgUvVw1F
	 oBQX8VW8afljHnay7ZS3nZ0FVsZUN0llG5ai8NXBDdYiQtFUtzvQChjFrXU+poozjmoyw
	 1ytcJVGYCnnsSWrJtGC5uu9+Xz5Oj1mNcadeQ1q4YNEGv/2wQQFFuNxgjny1jLxOHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaJe6P7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBE2606A6A3;
	Mon, 28 Dec 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EaJe6P7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E7B1F000DC;
	Mon, 28 Dec 2026 23:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500009;
	bh=Io+fIOk52P9mxWls6ddxf0Gjm55s7t6VD2IhZHsHigc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EaJe6P7VON1NcnZYRyFIHV2rNr9lrtndyXUtWfVHQ5DzH+vjWWFwSsIwS2wweOMWd
	 /T8aFmoET4EDbSehaDOYEKC+o2Y6uU2cT99Rg+l8MI5aE3kisaROTNlfBcQVPdTnEC
	 It4bmBMlDQYZkYx7Mgalp/i79lPDUv1OwB1IL63KDlmQF4/9rUzT58NAZ5dQ3pBGUy
	 ZMoFsGLneSankfb7twP6E8NHrhUrv3PQDOI5EGA5YXVR3yv5z2Fky5EDjEVeNJOgYt
	 Vi7POhDhGHVkpHRd9YgRgzNCkJ8szwgMOr1J4DyWimB4pAVTlDdpdaOstw8kphS5Of
	 QVAOIcCrIWQdw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79C77393106A;
	Mon, 28 Dec 2026 23:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: natsemi: remove broken dspcfg_workaround
 sysfs
 attribute
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850000804.2058907.7948031292354027233.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:20:08 +0000
References: <20261222023117.22587-1-26031212453@stu.xidian.edu.cn>
In-Reply-To: <20261222023117.22587-1-26031212453@stu.xidian.edu.cn>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, byu@xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 10:31:17 +0800 you wrote:
> The dspcfg_workaround sysfs attribute is attached to the PCI device via
> NATSEMI_CREATE_FILE(pdev, dspcfg_workaround), so the struct device
> passed to natsemi_show_dspcfg_workaround() and
> natsemi_set_dspcfg_workaround() is &pdev->dev rather than &netdev->dev.
> Both callbacks call netdev_priv(to_net_dev(dev)), interpreting a
> struct pci_dev as a struct net_device and triggering KASAN
> slab-out-of-bounds accesses:
> 
> [...]

Here is the summary with links:
  - [net,v2] net: natsemi: remove broken dspcfg_workaround sysfs attribute
    https://git.kernel.org/netdev/net/c/435776c534e6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


