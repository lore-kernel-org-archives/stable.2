Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136824;
	b=UhpKFmqnErB9MOklunr5FyOyVHNLaiybTBBeUcM30lEqVw9+ow2mDQNOB46lIzWWN5wL
	 wORlcedSaKPoEr/92EoAgxpHgC5LTgmB+dCj42UMld7dJyCLHVB9Jme2teY1RK5Nkgxaj
	 q4Q2uwPgUw3bOqO+1nDmkLau1JMlVAwqLLkOtzAnOxnbECcy51d6nJ2XaQdGmvLPN365t
	 xnVBJjg8BekFaxdH2luTZFx3/FT1Cf8MrUlt17uEfR5vznO6FxALlbL9ALklbQYD2SyzU
	 vSv9fHCoZISR23Nbh+ii+Ez3tf3RG47YcgUAvf363FoferVLlqxCMXu/NWpvW+A1xUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136824;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fdfzlG2RsEF1RCw0XFc2zbEOOlYUmwuioY/CcsosBws=;
	b=r7GJVYZOXWigNsG+UymnXj9Q7RngnCRlJ6Ceh0kavA4Ny62XkUPXwoXZFFYTzKcM/2qe
	 rNc0DDJ7+Siga2IhSLHX8l1NWciXKNenaCzQ2ME02pnQyB+sa95Om+6Pzhf0wArWLN40p
	 nvawy9yqEpASi1E2sFdPGkVRzDBSEXniaqdMSZtV90BrBrxMGNbAPZmhauch1yLNPKTnX
	 Xf7P5nG3hOt5ZphYOO/RsR78hyovi8vljQs2V/3FiZl9L1ulE8JSxlag8aM+iR5Lvy4Lj
	 Rb5n3+hC/hkfz06qP9x/ECkq8xY7xFFche8BRpgKpOn+P4fv+AIxnU1Gko5DIoKv1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAOF8VEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB9860A260E;
	Sun, 13 Dec 2026 04:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAOF8VEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3361F01568;
	Sun, 13 Dec 2026 04:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136823;
	bh=fdfzlG2RsEF1RCw0XFc2zbEOOlYUmwuioY/CcsosBws=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UAOF8VEfmeHfwX7mBJzC/P2XS7nB2I7rGYXiub5zX5sAhbZLbENqIEymPk2P8utME
	 jfga5kLIrkaRv+787Q3dZ3vf9KxOMktzpukPegndNPkfNNB2FNd7PBrm/OOo86m6hX
	 LPcUPOOJE4n5p9GzFVmVvU5OaCoQMwXfZ4wvHRDN2FzWWmN7/XFY0XeeObgSje/qo0
	 2piE8XS2aa1Z3RUtgPDD6eKE2wvVDjJbgc47ZQcawVEbnsK7L4JghbeLgaWyqEszjo
	 O6cr1P7KT244PbrFnqog+734/PYAueqBRQfPdoNZElXtyQID1C+r/FsIXUjW6/VIy4
	 dsMaSAInmAeug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AB23808236;
	Sun, 13 Dec 2026 04:40:23 +0000 (UTC)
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
Subject: Re: [PATCH net] dpaa2-eth: defer freeing S/G table page until after
 Rx
 processing
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713682214.1630761.15923912294611450229.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:22 +0000
References: <20261207080748.3315082-1-0xbeac@gmail.com>
In-Reply-To: <20261207080748.3315082-1-0xbeac@gmail.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: ioana.ciornei@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 16:07:48 +0800 you wrote:
> For scatter-gather (dpaa2_fd_sg) frames, vaddr points to the RX buffer
> page that holds the hardware annotation (fas, ts, fapr) and the S/G
> table. Both dpaa2_eth_rx() and dpaa2_eth_rx_err() call
> free_pages((unsigned long)vaddr, 0) right after
> dpaa2_eth_build_frag_skb(), while later code in the same functions still
> reads that page or frees it on error:
> 
> [...]

Here is the summary with links:
  - [net] dpaa2-eth: defer freeing S/G table page until after Rx processing
    https://git.kernel.org/netdev/net-next/c/c7213c984a3c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


