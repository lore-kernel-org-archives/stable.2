Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476408;
	b=spVHXezo2Yl5memI9qFp2OaHiDT7EkcbxwLfIkrfkogXTYajSrGxElZPRB1WiN2VFLmH
	 RvavcpyON1edUAvQtwp47YG0bZGttm4wM6FQhBGRi+b7G0GfTHGB3QU4uAzkZOuS6bavw
	 R3n4vexJ/Yc5E9Bkc899fPTFHmpM/iXsurfZW5qCyLUMKZICIW5yjsFGM2Gcw1cQBESsj
	 5qYxjDgJZC/bl121/i4mIJ+xM3KA2R3pxuLE6YVVP22QfzBPWkcvznKflSR1h9Q4Zs5G0
	 sjn/d2zlScGLeVFfLts730OENundW17ayIT7F/kyb53XqdyijMk03NE6QNLD57Zr5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=B5I9nyNbeXSmm5htJau/OG/xIDweUIEbAD6vgg+/mW0=;
	b=u+MXWCVE4I88E2a67sqRmkforlMSt3q40tjM0myRmeVrDdetE0p1qy26sBCU19ydcjL9
	 yiwx5/G3+K2/KfLa5BQLOafjO6JSTHDYSAt3jEgMm9Tl54yJ9w8k0AcdzQjynYpwMxBgF
	 J1X5iBUNZig65SwKonGTu/Ld2ic38wduEdrQHnmTVpnVmFhWOkultG9sQQITofiqMIEKH
	 9DuNe/kSLFsq6bBKWAls3xOUfqWxdfdFcrwRHT8BoAc7jaDrde5NVYg6MEimx/otcQa/Y
	 p0CkLLrm0AnQUw828pEI+Ftvn18Hz7+aYA3ooULAyozwsvp2JWR8n6S8aJ2grXxp2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Axc5tVE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B612606A31D;
	Thu, 17 Dec 2026 03:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Axc5tVE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC46E1F00936;
	Thu, 17 Dec 2026 03:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476407;
	bh=B5I9nyNbeXSmm5htJau/OG/xIDweUIEbAD6vgg+/mW0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Axc5tVE/QnuJ1eFjvr8Vg2IR/uES+k/f1YCEitcq9kqOylPbdmNEVj5AEKHgdi2ak
	 hHj9e5qSKG6KAbLwSjTKykvEHIreOQXj/l9CU+wCdiLxgCvk8rfPYBis5cTsum0yeW
	 WFbCnZCFbz8EFoDQoW4zPhdEazwKYS0+ypA4SOT37EjH4LBpUwcT0TeIHIbKD6GzEj
	 Q2jYpM4ruuqR40IClOahAVsW3Gq3iuA2cdx3TFiwJUWHcno63biuG2z5u9Z9glsbLx
	 QMZlxGBctIJgPuqNo0IUBGJjIbR+LZWPF4Wkj8VIUXyxAopFH08kwyKJojd582tynQ
	 DqXlmraZR3uag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B9B3808236;
	Thu, 17 Dec 2026 03:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net] bcm63xx_enet: init pdev and net_dev before
 register_netdev
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747640639.2081116.16222890442980839271.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:00:06 +0000
References: <20261210125054.982004-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261210125054.982004-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kees@kernel.org, hemanth.selam@gmail.com, florian@openwrt.org,
 ralf@linux-mips.org, mbizon@freebox.fr, jogo@openwrt.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 20:50:53 +0800 you wrote:
> bcm_enet_probe() and bcm_enetsw_probe() assign priv->pdev and
> priv->net_dev only after register_netdev() returns. register_netdev()
> releases the rtnl lock before returning and the new netdev is already
> visible in the global device list at that point, so dev_open() on the
> interface can reach bcm_enet_open() (or bcm_enetsw_open()) before the
> probe assigns these fields.
> 
> [...]

Here is the summary with links:
  - [net] bcm63xx_enet: init pdev and net_dev before register_netdev
    https://git.kernel.org/netdev/net-next/c/1e0162a59a7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


