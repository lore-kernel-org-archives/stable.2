Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475207;
	b=cODPRs2zkRoiZmA4t5pJyCXf6/UEwCceHeMspYhaUX2gdgLN2VM8X1+/HzarnBEXREvu
	 Pnbh3TpBmEdUX1UNQJTuvbNDq9OlXm+Vxd17LC4bDxBDltnrXnwgU5whyjEfv9dic0cPC
	 c133wtLfhnIyRggt+8IOxlFlpZBh31n35AzZ4CfWxVD3E9rmPDWFAu73h0mEfRMBQEBtK
	 4SNO+PM6VccAR04t6/8mILdM0Z4JHiFuslY3KVpxTa0JcxH4zeFUlEbUTf6Wwp6/Tg3zP
	 RrED49ejIfsfEf6Vs6OiYB/rYyB8W2bFHa9TWNAYNwyo2we/ju1LUdUz90cSw7r5zoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9uFPrT4+DmDoAbPUTRp41gCLJdKzfqigRrMKpK4MJxo=;
	b=P/Dj7mGPb96Cd6Mn0MYcFNJL+rXAgT071RuL6Tmy9HDzfihS1tFBoZcwhuac6pDyWA9Q
	 BvGHMa4nZaR+zYmjJMTzzMuKxz4y1OxpzwpUipbCmptn025Du3DG6+pKlAaD8h+PK9/+N
	 YXz88BtiABLj/TwpkS3fozSTrNLPRPdLgD8KRXgqJE8/h6OK4jcKn92Lvk8CpFJKYgpUD
	 7X1DeUXtqKLp3OygbVcRhNoK9dwc2JDZ3Nma+KwPDbYMe0k0VIhxhWKH/C1jQjay96Bpf
	 WpVO0pHT5ZVpWZ1ADeLxN/1TCV4ACnLgVzl9LVTt7v4I2OaMeF3GYo2bP4WywtIRJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdKlbTA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FEB606A31D;
	Thu, 17 Dec 2026 02:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdKlbTA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64AA61F01564;
	Thu, 17 Dec 2026 02:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797475206;
	bh=9uFPrT4+DmDoAbPUTRp41gCLJdKzfqigRrMKpK4MJxo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cdKlbTA1gMI5o3PrCq6bt+Ka+7jbl831MArBrxLVdbT8kJmz/CjzZduF1mdPKscSj
	 9tJOg16MrN9kKPEBFMbuB5KsA4fddoDS9BQ2s0Z36VgmHb71w9kqLpHesRxLLZULyN
	 4sYgsObUnu0aEDuo93QU3zROZZdTuVki2hOyTrxkVnNfYk3IWUN21iS7jfymkj1Uqd
	 3PUYTBxbaMOIB4afhmTGSBohoKI5onRGlRsDtOqVhg1WbEGYs5WReW80Kmf7fa+ZP9
	 WGSej/OxJN13zY/YL/n0FDfQR0iObTcfeC74zyZRpyO3sSoYGlxqEJA/tauLDZ3eyl
	 U/2x2BCRfmFag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BF33808236;
	Thu, 17 Dec 2026 02:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net] vlan: Inherit rx_uses_md_dst in the MACsec offload
 ops
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747520515.2072046.13846144439943839496.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 02:40:05 +0000
References: <20261210-kbug-l1985-v1-1-b68ee72a9b00@gmail.com>
In-Reply-To: <20261210-kbug-l1985-v1-1-b68ee72a9b00@gmail.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, sd@queasysnail.net,
 rrameshbabu@nvidia.com, bpoirier@nvidia.com, cratiu@nvidia.com,
 netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 16:44:03 +0700 you wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> For an offloaded MACsec device on top of a VLAN, handle_not_macsec()
> reads rx_uses_md_dst from the VLAN's macsec_ops, which forward to the
> real device but leave the flag unset. Frames the hardware did not
> decrypt are then not skipped and reach the MACsec device through the
> destination address, multicast and promiscuous fallback, although the
> real device marks decrypted frames with a MACsec metadata dst.
> 
> [...]

Here is the summary with links:
  - [net] vlan: Inherit rx_uses_md_dst in the MACsec offload ops
    https://git.kernel.org/netdev/net/c/11c49aab6956

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


