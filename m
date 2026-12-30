Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598486;
	b=3nEkt+jz66SKh2y2yimgutZpRw99K5aSYlEFJXOpdHB1otNhu9LbL5RdJFITlgG4aEvo
	 bGSxkmkhcTdibMmu0rbTsDqADwSqARNbkNOjJKUH+ITcCulxZLH3Q4AhfaTBIbKoqEkkQ
	 Rj2koCXDPrmt/mEo97Pluv9wcAjTEmR/vpiLSxJy+OykD5SwhGVdrLOc36i3UM0L+u65N
	 h12QC/U/UXWwOekqQ5EWzNEJVCFLo85W6a8PI1tjH00trSi2yP5ocU4NbNZQY1Z6Em5K8
	 trvjIqRpcUIY3q5DaR3uIZ4yj8yOjK/vcDiU7Kx7MzZhJ88mS76YHGmO4OD89LsQB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598486;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8/t9STwwFG0XjnEu/JFFM0007urgxGAN84VvXos89ck=;
	b=Ug5FO5+gz5Vkkw51TvCxkKQ/wiUAQ41SEDuMrcHHUvUEdfhMWBHOU6hFs4aFBld25tCC
	 lVa1p3e5wDvFsyqafEl+KQZWRLKPONdeYiPh0zktB9RBHU9jBVpG9Byj51F17g2ZZKgq2
	 DHzog6lqdYaRk9LmRf69FwA0Q+GUAFX1lFLBLvm6YIMFCYiA/c2AnrCG993KLZAveBMjr
	 ddw7ZPHiDVqG6ebZCYbNOp/u+sx5NhoevoR8hdlLNlE+LXo33yYlN5ursYc/+80UnWADb
	 kvQx9sKj7n6qY6XAbQIUNQExCK1gfwj2GgRvG2etJgMamqIBOvu/1hoKe2PEkLQ9wuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaRFt9xX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBE6606A68C;
	Wed, 30 Dec 2026 02:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JaRFt9xX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4761F000DA;
	Wed, 30 Dec 2026 02:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598485;
	bh=8/t9STwwFG0XjnEu/JFFM0007urgxGAN84VvXos89ck=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JaRFt9xXjsCXqQpcONLkgz7wfTpFYUHtvKRKmxfGwgg5jkxUtFcYLWmjm8C9CVxJ+
	 0AWnQkpfSc9sWGGhIJ+r2KaOHszbQIClLasfccEjaY+mMnPFV5fVntBdhKg6hJFKNq
	 upUjG+te2NgIC+m8/MqpzOZeknfjZIYHYVCVTOsnkjR/mgJsqeX3+dtV69JqH9U+Tz
	 94MvuApE8oSZHLzuGyKs8pKZUryAUoMpkJH6OZYpG1t2CLN6jtQRG9UuVWvsn9+GLK
	 vzvzHaVBfEgSE3Yef4AFPE4itREsErdI2D64IiqeDvr00yMKnQ9lEROPEOGECAB2Pe
	 BGBc5sl//XweQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6CDC380820F;
	Wed, 30 Dec 2026 02:41:25 +0000 (UTC)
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
Subject: Re: [PATCH net] net: wwan: t7xx: reject a link id that is already in
 use
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859848429.3146947.3002953213969350870.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:24 +0000
References: <rc-900-20261212-vc-506-5d9325cacaae@gmail.com>
In-Reply-To: <rc-900-20261212-vc-506-5d9325cacaae@gmail.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: chandrashekar.devegowda@intel.com, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 haijun.liu@mediatek.com, ricardo.martinez@linux.intel.com,
 johannes@sipsolutions.net, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 19:25:48 +0800 you wrote:
> t7xx_ccmni_wwan_newlink() stores the new link in ctlb->ccmni_inst[if_id]
> without checking whether another link already owns that slot, and
> neither the WWAN core nor rtnetlink rejects a duplicate
> IFLA_WWAN_LINK_ID. After a user with CAP_NET_ADMIN adds a link with the
> id of an existing one, t7xx_ccmni_wwan_dellink() for the older link hits
> its WARN_ON() and returns without unregister_netdevice(), on "ip link
> del" and in wwan_unregister_ops() at removal alike. That netdev is never
> unregistered, and after PCI remove or unbind its open, stop and xmit
> callbacks dereference ctlb, which devres has freed.
> 
> [...]

Here is the summary with links:
  - [net] net: wwan: t7xx: reject a link id that is already in use
    https://git.kernel.org/netdev/net/c/2b6beeb67166

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


