Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707417;
	b=YQ9TGfTU0BmA3HvFSbneKrMvwYcfrw58lCRfEm40Hmx0Cepq2yRkcuC3hgTeCI34+pw8
	 wzyIM8FWKJ9IxlbqI579moFkcsYyp3/pbviYsNN/65sg2WGepUNSIsRToXh9wsLMvURmg
	 jTJKPdKlzJmgSpwpct2RrUJzbvbgJc7YQeq+isO/UsPbi34C9x36susp7ECuqGIAkhJ1s
	 NP8r/47sOwCVeycnSQpuZrbF1A/I6XRHbldlTBn5tUnL7jDNvkYZc3kHwiMog9BNdtuJ5
	 smWy0soJe5nrbPsGubjCoUz9KaPn/kHdl9JvQAhTTCdr5rOcWB75YIBEqV9ekLTXjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707417;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GJUPzWkRWprhBatUEJFkmbH2FdFGxWeYs9qGkaeyCa0=;
	b=zOqtDeaG/zCB4t+dDv3Cuq7OgKNbh10pgoRtgx/KTZB8+qIFVt5cifPYBmSyHzqtavrI
	 KzIVBGZBCglBEeSZXhMWQcmO2JeP73f6LE6I7OpClmuf7x1OrZvHnN1hcJ8PuI2OXmrNR
	 B5VziZ+GwuAXOnfJPdjEgWkV79tozzJnR6oVVET8qrps+aeYGwIIoJnQOgkVYpOShVOnh
	 SCQmQAt0Ek33HppPwvFd/ZyfBqzCaHipWib4vh1UfFA+0CD8rc0nnERKXAVQEod1pND85
	 boJC4Dft0g/z4fl9isgS3PfaqogQJ5s2I+pzDAtIan8GIMIETpV9goLKjzllWG+uoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9eAwBrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565DB606A337;
	Sat, 19 Dec 2026 19:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9eAwBrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1C141F000D9;
	Sat, 19 Dec 2026 19:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707417;
	bh=GJUPzWkRWprhBatUEJFkmbH2FdFGxWeYs9qGkaeyCa0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U9eAwBrG0cBVg7Ud9XRrdOBlsTPJ6aFV1mSK6tNfoCPyuj8jlXnvV9a7U9OM6bPbA
	 EpCan+go+o5fB43bXDD8ysjSdK2o+72+YbxHM5ERZ95rfvmg7MEdlMh/xaaK1THyZu
	 DARyNOIsBYTqLb3Whay1y90VIM89vjeucK+mQyPwyZxCb1rIq0ZOy1F9xeRi2Iy0+5
	 MZImTH3npUuRues9iDkXntfpBjoU9pPCjm4KtIT9AoSxnxLpZ6mEGC2oHhsqaXnGHg
	 jML3UXa++07A0D80TJYVtZ9FugXOfhC7SlV3uYl7NGg8GAQrLpv2/MeJ/Fqw1ke+Yi
	 FK6A453VIKDzQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C6F39D0C3A;
	Sat, 19 Dec 2026 19:10:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ksz884x: remove __init from netdev_init()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770741549.2441635.12625849050513470711.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:15 +0000
References: <20261214084303.519437-1-26031212453@stu.xidian.edu.cn>
In-Reply-To: <20261214084303.519437-1-26031212453@stu.xidian.edu.cn>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, byu@xidian.edu.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 16:43:03 +0800 you wrote:
> netdev_init() is assigned to netdev_ops.ndo_init and invoked from
> pcidev_init() via register_netdev(). Because it is marked __init, its
> code is discarded once module initialization completes. A subsequent
> PCI rescan, hotplug, or driver rebind then jumps into freed .init.text,
> triggering an Oops:
> 
>   Oops: int3: 0000 [#1] SMP KASAN PTI
>   RIP: 0010:0xffffffffa0020051
>   Call Trace:
>    register_netdevice+0x635/0x2370
>    register_netdev+0x3b/0x60
>    pcidev_init+0x2fd5/0x46a0 [ksz884x]
>    local_pci_probe+0xde/0x1b0
>    pci_rescan_bus+0x31/0x40
>    rescan_store+0xf9/0x130
> 
> [...]

Here is the summary with links:
  - [net] net: ksz884x: remove __init from netdev_init()
    https://git.kernel.org/netdev/net-next/c/63b34f2a078b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


