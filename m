Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963399;
	b=rgychG3FRb0PLdWZtMTxrcdBRmgPcdyzNRPELKiV0muGmND+J2dS7KDqm6Ht2p/0jN4d
	 1XJLpoaRGAUNjSGOAFACzISVbVyv6T7ntOgaYWdLXpJrMYTnZO3P6ZgkeGpwk1pHaFfbB
	 6IIRpoeh74tT7qmqppV12iOd2ANNTwyBXk8T32ELdc+VXfyw6QDM77SdFpcIIKjlsL/8f
	 8whsuWWxjZB6990jkEPs+7aSSgJ4aHO4l3WFjC+U8fSRNToVfWES4+iXbHxiHvFyB1kgj
	 OzC5N0h6FSZV8/qsIrteDIRSLS/GIwqPGXyU/qwXMRd5bEKgaBVy4mwFvqroCHqVdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963399;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=plh+ekmHnMyD8YTAcvc0PuXNG7WlI8hVIpSSuyM0sEw=;
	b=uXRRU9blj7EgTg/qFwEd9Gd8aUmVRLWcDLX/D5EyBNQWThDWl3EiikJRhGCkdEsrNrkB
	 ePXp/D5283BIK7g36hCmmXKCIOmvVlvSPpxGdd2V47eVyL+1UExqYgVMJ0qR+MUZMR+lO
	 ZlrIskqIHNRkwLpMPxePtW8Lv3YFL2oiarzMxI/z1pv4QxHID1QmuuORqkv8IpSSNOUAD
	 BfXHeTIcf/LTJx/89pGaWR3XUfRCuvUKzk2KPXfX1NCDbJGzilVVRguvVPH3W+nbb2ZwP
	 UitQxaiNayVKgY+3UdH4mH1o32wAqD8bxZNN0mMz9JmA1E5vykGQ7xBSv4WpX6lUVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcRCBzVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291C606A333;
	Tue, 22 Dec 2026 18:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcRCBzVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7CC51F000DA;
	Tue, 22 Dec 2026 18:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963398;
	bh=plh+ekmHnMyD8YTAcvc0PuXNG7WlI8hVIpSSuyM0sEw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VcRCBzVf4SXmUIGRl30sLAOgYDZzokOitDil94eGtGV2sWgegipi9A+yJ3ZRs/Szc
	 +K2bEXIbV+ZU5f1ZMoEYKDDZIbYjMYdDvgTPDkAH28dSqJiBgOavMfeWJE2Okz1lyW
	 8TT067t64XU6W235/2fpK7bjtJRVgEtTIQFSIV4ejovSLwqqF77KQA7QhudzvtCalZ
	 YBzjEw5lOK3lyka5DiB6iE5LIdJ3pnyBoUuE/SAouWRt5gpKSXXGm6MV7744r7m5U6
	 G7J8fElHiDnLvKAp3io0Q6x0cdeEUqn4zKJsTkGB5R3Slwlrcr9/XhBUdABAizvvty
	 FRJgyiQgVIyrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB9F3808236;
	Tue, 22 Dec 2026 18:16:38 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179796339724.1050289.3659687903056901566.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 18:16:37 +0000
References: <20261222085857.14297-1-d0b34y@gmail.com>
In-Reply-To: <20261222085857.14297-1-d0b34y@gmail.com>
To: DeeBumG <d0b34y@gmail.com>
Cc: elder@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 22 Dec 2026 03:58:57 -0500 you wrote:
> ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
> and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
> assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
> always programmed as 0.
> 
> Use |= to combine the fields, as was done before the commit below.
> 
> [...]

Here is the summary with links:
  - [net] net: ipa: Fix programming of QSB_MAX_READS
    https://git.kernel.org/netdev/net/c/28180aece46c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


