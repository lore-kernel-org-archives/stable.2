Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340018;
	b=u8NbmbGXRlDx1U/L5fkDSfBnluWxMvNY56WcCnN8wAVdBk0zBwlwauRwHEMaHjCoJVdq
	 R5XSgdZYYxVC1zGPiGYT7HJami4+qMfz2TBpX6krW7RKUnEi5a1LAq8mCW8qs/EOIIYP7
	 MJy+Bo/+RH3gPlJizI7hvDo5JGip/KpERGZ2q/jpnfXmDN5gCYzQMjH0evdeWJTaAM5Mq
	 eatLf+4FlnCMuuImVAvkqnXLsrAQ7R3xDei/a+zBM6zMZo6eRgBNeZiVr5JAooUeA8nz2
	 0ZN20bTnPDXn11xRLYkRCAaoebluGCsbdhos1/Dt2eBIvOE7moZK23L0GliJsUY5Q7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6mFxFcLS7h1XmlJ/BXZc7Qz3uk1Mm5yLxeik2a66Vbw=;
	b=kNuQ5KIPcgKqUAyZ+7qHjp9e9wGoyRH3COHkkEDiUv7WACi0oSJPAiY3TMl8Qvd4TKxe
	 OHC3kbaPV8eoJk5V1+1VbaTxK/8mpTtmK9dHEQoi79G2a7AZ+rL5HCd8/Ym6jAOC257LC
	 aqYUds8iugM8j+Smwelb87HZvtX/gUtzj85xp+WftdkWcMjorthpa2kI/3vqPe36VuOrO
	 h/n1vfxqv2ryhzJ9GE6+WLx6/kRFR9x3Fn2TxDt0GMaW6Gn9Go5s27ROeUsB6zRazFH7F
	 nEBq+f4RHe0DtKsFQ1yR6iCm86TBVLVeoAbonkDyZgtzeJU9URZXU93Isk63CePwW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi2eBuyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36BE606A335;
	Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi2eBuyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F51E1F00934;
	Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340017;
	bh=6mFxFcLS7h1XmlJ/BXZc7Qz3uk1Mm5yLxeik2a66Vbw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qi2eBuyxawQ2QAqQULSGPq+osnWBsgN6zTo9yv522rYOtP9DTySYA6D09Mc+eWk2J
	 WPbBNJnL1C+Y+oQVfWGBvoXAxWI7cES1hCyuxSg5/RSw6XLE2q4BUrpCK5DKooFC65
	 hMSg2wrGGuR5j10XPty6/YB6nktoO086g5L+zo2B85dwjMSIIbNSBZ8wr8nUuTFm2B
	 FqUkWHsMZfpyiFhHJeg57uule2mLGxVWFJsEUOlwPjiu8O5ytiZByp+bpvMmDiQSD6
	 OIYzf/RyThAT8kzYUG+jSAx5VkQz9Wn5ylM4Z+U5KIEe3whrFZ8+9hhjUPA+b0HWSg
	 B3cU/IJvSiCdQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 969D5391B141;
	Thu,  3 Dec 2026 23:20:17 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2 1/3] f2fs: fix to account entry_cnt for all
 write bios
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001614.710291.2152586153306505582.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:16 +0000
References: <20261127105640.537608-4-chao@kernel.org>
In-Reply-To: <20261127105640.537608-4-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 27 Nov 2026 10:56:41 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Commit f32744a8b83d ("f2fs: introduce max_atc_write_bio_entry_cnt")
> tracks the number of entries queued to a write bio via entry_cnt, so
> that f2fs_write_end_io() can offload the completion of a write bio with
> too many entries to sbi->wq if it is called in atomic context.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/3] f2fs: fix to account entry_cnt for all write bios
    https://git.kernel.org/jaegeuk/f2fs/c/bf4e3b1933a0
  - [f2fs-dev,v2,2/3] f2fs: introduce max_write_bio_{folio, entry}_cnt module parameters
    https://git.kernel.org/jaegeuk/f2fs/c/f34fa193cfa8
  - [f2fs-dev,v2,3/3] f2fs: remove max_atc_write_bio_size
    https://git.kernel.org/jaegeuk/f2fs/c/a15dccf1aeeb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


