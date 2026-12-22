Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982207;
	b=hc5BgjF0HZV1HMiPp4OZTQUSp/P2QksArlFot45RjJWnTIjvkzjIDEqh2cmqUrt6uw2L
	 tdwnO1+Rr+RLGUoPzHGe99kEQrYWKWVSG/E/BwzK79y6WJ97Pi6uFDTVx7YiL2RQUllYe
	 HobtK8Q96Td4H2owxr32ll96kFun1/gPoWM/PcbUPe5vjnnStndNaM261OWDiXQYP77oT
	 nGn8oa+lxQOPAwAuXOivBoNifnc7qGiWlGKwVQtK+xuEHi15LJiVQLB3Kmy5Khrx3neBR
	 BmQrR7jRH6Af2fp8Wp+5f84Xs7CQuqUWWSL1h/F46QrkCh5ah5UcFnjR0tizmxirtjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6Psv8kvzEdrNK0rXcqTVh5xIUE9Gc3lAghZQpNQ3EAI=;
	b=m9af7z1XMbRQxeGacIID1q4kQwRqF4mnVTLDNVD75ofyL+Ig20oLRcKIsQws/NH1zH8X
	 009762N6smIr9BZMBpxDllUGYiLGbbRDCWjS/2kCbzBDf0pBhjBHDt6B+GIaIu3HwMau/
	 bFfyUDPD+QMRTGqw3cSrLOGhzq05UXI/WmFl8feNG091mXnbiyYw53Hflut6DTcM6ftVl
	 qy+WGQLzDvldW/32GUjNbjl2BkRPxHxIuEgT240eJ7+sk4hzKh0UUGF9PggVcFdqa05wd
	 NUOmy/EqICnH33dNyfGptlEk7lPyzAPCiVz3MZ4EYg4F+ZA70IgHYaqJGoqmgYdIcaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EB6T24nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F52606A31A;
	Tue, 22 Dec 2026 23:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EB6T24nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2A21F000D9;
	Tue, 22 Dec 2026 23:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982206;
	bh=6Psv8kvzEdrNK0rXcqTVh5xIUE9Gc3lAghZQpNQ3EAI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EB6T24ntbYFHpueiFX42C9eitLy3GTSLFsiH46evfCdniSqt0X6cJzXzHH/TvafzO
	 V50NFu+eD1Q8bDi02W4GyUjA8poCJ0ky+/eDDQQOYAmvEmF12YmuPKMYFCRBBrKAnO
	 8pW6ftHG04k0LMK8/WUUN0s/DuQ7q7hzCx+w1rL7sR1DEQud2hn9if9htYZbCvoBUM
	 HPfvHj+nig+a9DWmEXa7maD3v1LaGaXVn6gBHoq6P2lGuvFYwhPJeBH58k6CTcWLlb
	 coXKvDwXIuVt8rxQL9HXTUorYNCMFLDCuDYMU+5Fi0e76pzvcAXmbqRcpD0/hiLTfH
	 Yhu+IYKAbtNVQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FDAF3808236;
	Tue, 22 Dec 2026 23:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net] net: xgene: release the SFP/RXLOS GPIO on remove and
 probe failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798220525.1343351.2549077635168830311.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:30:05 +0000
References: <rc-900-20261201-vc-503-c0a8c5be4dd5@gmail.com>
In-Reply-To: <rc-900-20261201-vc-503-c0a8c5be4dd5@gmail.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: iyappan@os.amperecomputing.com, keyur@os.amperecomputing.com,
 quan@os.amperecomputing.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 00:51:44 +0800 you wrote:
> On XGMII ports with rxlos-gpios or sfp-gpios, xgene_enet_gpiod_get()
> and the link work's xgene_enet_gpio_lookup() request the line with
> gpiod_get(), but neither xgene_enet_remove() nor the probe error path
> ever calls gpiod_put(). After an unbind, a module reload or a probe
> failure past that point, the line stays requested and keeps a reference
> on its gpio_device and on the GPIO provider module. The next probe can
> no longer request it (-EBUSY), so the port silently loses the SFP
> rx-loss check and reports the link from the MAC status register alone.
> Root can trigger this with unbind/bind or a module reload, e.g. on APM
> Mustang.
> 
> [...]

Here is the summary with links:
  - [net] net: xgene: release the SFP/RXLOS GPIO on remove and probe failure
    https://git.kernel.org/netdev/net/c/093f2c353462

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


