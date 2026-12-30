Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652410;
	b=P5XElo8bwK3sUWSq2rVaNWbLaXB5r7VbMMwiYAPFAYvr8dwQMtrfYFVMTKK7dhnD96kL
	 q250dYNNRZURerUwf1JarMwsUwCWW092DUlqm7yIiyuU3EWeaLa4j5oW6inXlgEQfvJi7
	 PGcthbDgyuXFY9xFuZWj4l656cg6d1ZS//Kjd6dhqr52bm/dYM/DJa7T7vJhEmo+gcLMQ
	 Cnprcxyi8dxnJ59nzBv01urpLCjSviXkMJzsZZnB2FVYj8sDccNdv4nwEUfhAbe3zFbyj
	 HePfs68ww8RDY3DEouthDOZhqM95au4vszHqWwA+63168SJD72fliJbAUgsA3JmmQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pc905bc8a1Q1YfUW9B5dU7+sWURwmvfJHOltASzaPB4=;
	b=RGPOn0+oBELRFe0lUoklwieSt4STbCK3jNrAoPQwpFn28pHHEuNxYPoby3rtS+nQPZKD
	 E5RaL93HIRwWyQUCW1m3OxnguG/QTaaTrIaXGr6Ibljz4mje0bo/tuDfsHfvGLDKG6Nda
	 5EEPkGl0I06W0xMBCARdJUeK+U9Ha7r5ZSKdGFGekIrr62tUKSThlQqgtu3RalMvbO0no
	 sbS3zIHgPrB/y6YH1qIutJoqjVKCle0BbAXPmAvDa7IcqHKbhTaZF4wccwm9Pg6j6S+WK
	 tYguSVGfk2wi0TWmptcH8MuNQJi8qeF2DtKNK62BgJQb1mJBFRpmrfGI+yybOot9+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQVEWRzb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60265606A69D;
	Wed, 30 Dec 2026 17:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQVEWRzb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0514B1F000C2;
	Wed, 30 Dec 2026 17:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652410;
	bh=pc905bc8a1Q1YfUW9B5dU7+sWURwmvfJHOltASzaPB4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lQVEWRzbOtfFlYZJiiYeyILjtIzeQZJ8jv/zHLC9ZaXnGNQrbkaXLrb72MS/xNtmN
	 NnH3Ay3cuNHlgG+KZvq8gemsevnuczIygcB54S6YjTM7xz2y65TOoPeYP4o/S6wUdb
	 RixLQjjoQGUsvn12726irKDMdIIwcCi8n+mlHG7w+6W9te7SdBn6FSa0MfjBheDrfU
	 M8Js2OcTnXgeFesFsXlg8HCn/AldSk81v3hi2kBQFnDEHyZqA6gQtL5uztpUbRGkMO
	 I9DNhDbE39mamDWm/DU2Qk49H9HptUyDkDZASGW8OWXHN/We2SEm+7h5Vo51Es41/Q
	 e2YD3rTiZEJTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CD5380820F;
	Wed, 30 Dec 2026 17:40:09 +0000 (UTC)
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
Subject: Re: [PATCH] net: bnx2x: split SFP eeprom reads at 16-byte block
 boundaries
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865240853.3603518.966895078733935854.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:40:08 +0000
References: <20261222091826.1279787-1-liuwb@xiaopeng.com>
In-Reply-To: <20261222091826.1279787-1-liuwb@xiaopeng.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: skalluru@marvell.com, manishc@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yanivr@broadcom.com, vladz@broadcom.com, eilong@broadcom.com,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 17:18:26 +0800 you wrote:
> bnx2x_warpcore_read_sfp_module_eeprom() fetches a 4-byte aligned block
> into local u32 data_array[4] (16 bytes) and copies from it starting at
> the block offset.
> 
> The length check only validates byte_cnt, so a read of up to
> SFP_EEPROM_PAGE_SIZE bytes at an unaligned address can copy up to 3
> bytes past the end of data_array.
> 
> [...]

Here is the summary with links:
  - net: bnx2x: split SFP eeprom reads at 16-byte block boundaries
    https://git.kernel.org/netdev/net/c/dfadef91e8aa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


