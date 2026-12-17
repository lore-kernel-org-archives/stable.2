Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509406;
	b=4kp28s3FND0ps45032AeaWRh+cid8T+orshQ2h1PoWfZvPbJcsPtIe1+IAzkzNphePIE
	 23qbHXIoQgWlDK3YdY1UjVW5p4VETErcEG/KZBoilMDp4twDBZv1aMvhIp5gjSKfwpClN
	 xvFQzG5EXD/QVPDW+tX04NxsCPLoKG9E3q7uWpn+DUEGChmitUfStJQlw1RUn/uvmmLT/
	 gdJKMeTu0c7fuJq2syP5yi0xs9THdcbAlyee3Scpe3TQLW8dw/kVe70yzXUPfTEpxZXJw
	 UnsY4x4VYJDzireMdWnfjOAq632HYd3sQWNhX53z4BNWEcTIpMXgpi/YYatRsbEIhJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ejVmsWxQzx9+IBUBjkXeyjKwp6bX2TRdKyjHHlcSsFc=;
	b=W3HHiX/W1hR5fmRKn16FFnh5p+fJLAdi9HymulPKRMtrqdNBlQMu1yFmfUZKq8zGCyIP
	 Ta6ryOpJ4SCls1CoCO+eF4TW4O6OCQ/5bs9z1TYLLeCtefAo1XlbNBwIfK112RVB7eiUn
	 xPY9yxYFgaTJ2834PzJq58gNn59G2GjN5ZN9vr8IEB4lDTa+iSDp6v0rul/Ykd8iqbOEL
	 yoZvTF6GihysPwIf3GT+CYS7hTyzQpa74GBW0DHyiUztLT2GunTJVXr1J+cq1AxyIKV0k
	 8W2yE+92wXYvXKD6kEdTwEkcDgZBFTrtM5y92my0ImAyFHv+MSB4pDkZ1G3SvKiSnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odyS7avC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D311606A31D;
	Thu, 17 Dec 2026 12:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odyS7avC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2764E1F00936;
	Thu, 17 Dec 2026 12:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509406;
	bh=ejVmsWxQzx9+IBUBjkXeyjKwp6bX2TRdKyjHHlcSsFc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=odyS7avC7hKSgscmEMGBok58hC5km6Xeg9xGGez9W7LKnNoyqnXzdeUxnWrt7Gofi
	 WR7Kpaw9cmrIQUEunWmR9kMx1KA5e+FlazySkiGnmutWxEUaGdKvyeaTZOnSVeShtw
	 S4qA/tm1GESCMozj/ZtapyufQ8xLNbRf48D/ryqq2knnyw0AihsmSuI4XNMRMkGXxU
	 DGe+MDZ5bwAmwW8/onmcmvSUCO3DjFsIfesNz0+g2jAyS2Ddwa6ckPYcVtR6hy0dSb
	 IGyW/yAwQjWMDpuKu5xXWPd5BDBwa55n4rZxNkF5uUmMLsx9hPNepeOGMKiTBabmOc
	 5/nDOToalXCBw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CADD380AA4D;
	Thu, 17 Dec 2026 12:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net: phy: micrel: init PTP state before registering
 the
 PHC
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179750940500.2357291.17262662493027125144.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 12:10:05 +0000
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Thu, 10 Dec 2026 20:50:18 +0800 you wrote:
> lan8841_probe() publishes the PTP clock with ptp_clock_register() before
> initializing part of the state its callbacks use: ptp_priv->phydev, the
> tx queue, ptp_lock and seconds_lock are only set up after the
> registration returns. ptp_clock_register() makes /dev/ptpN available to
> userspace before it returns, so a clock_gettime() or ioctl() arriving in
> that window reaches lan8841_ptp_gettime64() while ptp_priv->phydev is
> still NULL (ptp_priv comes from a devm_kzalloc in kszphy_probe()) and
> ptp_lock is uninitialized.
> 
> [...]

Here is the summary with links:
  - [net] net: phy: micrel: init PTP state before registering the PHC
    https://git.kernel.org/netdev/net-next/c/2d7c304aac2a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


