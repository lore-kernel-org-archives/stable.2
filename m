Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340009;
	b=GCCsNzBZcQoD7I3XAh2oqphNzzRBIMTlH6emXtSN99BxOUXdf9UIV+VtoDbCi3889D+x
	 t2tiAizA0UiUL+NbT7QrTLuG8RxDNyIGP7aGnka0zdujxdcSM3GCth8UqPMJzdhtzfdji
	 OWn5OIuAvd33J8xq8a3KDzA/eA001WTJjdLlBskHGVBtN22lruyB6yaQxejoXGR5MYCLl
	 CJ+TlKoOFHBoNPPcaSrnI9kJQ4Wysfg30WLx1SzGNEoeq7VkMfgBo2ez6c+mqgehCz5Jp
	 kKz2gdVN+PpU360HGoil2QzSzCi9Jh6hDM0UMvYD2zKzDKxz7ADuq9EUTxQeiSVweuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Hqrsk/pOFe3RylwTTiQUMUxPXAm3ftsN7lB99Lv6Ne0=;
	b=maPNpFA/VYl7I4UNL16z+TOwRkjPoUqOsAD6FQiiKCYdyaLY/owpbENHetdkjEtpLcxi
	 FD59yyH82cYAb/3Ob6vJmP8OYJ1R/F7zroGyq96xCH43+SDeQ4kb+86Bnc+E7v6EHSB4g
	 Q6WkszqhiOGHMugIfsSvi0BHlbXEbc5qrsLoLlXTsrt4wHt52Ya8bTQ8d++vjDGA4ihgu
	 vawaob9dCPIM+Z/w44G5c7gUOfnKuMesdUzzwCfkRYbD5jVCAn55J/0NjsZJP6szMs+bf
	 7UoGws/MNPt1g6solzgpbE6MEzkfu7QYT9c+euM5rrX6kqJMRxK87SF4WlLQOa/7fuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHgrC2ZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D14B606A32C;
	Thu,  3 Dec 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHgrC2ZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2E51F000CE;
	Thu,  3 Dec 2026 23:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340008;
	bh=Hqrsk/pOFe3RylwTTiQUMUxPXAm3ftsN7lB99Lv6Ne0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UHgrC2ZSwXBmIj9qs91xA4H9r+Wup+shdHSjR2jz1xV1ZgynOUoNMrB9rPiUlKI0l
	 1RXwv8hZ/8Vvo3ZILdkd4tD7l3llYK3U4S+jIo8cd5YanzKdn/wVJj6xgavVO6UF+f
	 5YQbHk5RRgmm/4bjk+OP8YzKVzbWI6DbbfdztKQsp4EnVTiX3kGnjFX/1K+cBfnEPv
	 0pu59KsPRFJ25/Ygzv68YIpqrAPeEdge5HMQDhObsXdkRCTulaC0QM9DxJ/XErgBOh
	 /UyhbLc2/qYr2O+J1hOUKSyUHk2v0PuouASb/GKLDbtevxHoS/R9KrtKz6Uedmn0H6
	 EO6QesMswpzqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CF3391B141;
	Thu,  3 Dec 2026 23:20:08 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: don't run out of free sections in the
 dry run of resize_fs
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634000765.710291.3354531576091728792.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:07 +0000
References: <20261201183649.4162618-1-daeho43@gmail.com>
In-Reply-To: <20261201183649.4162618-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com, stable@vger.kernel.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue,  1 Dec 2026 10:36:49 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_resize_fs() migrates the blocks in the range to be shrunk in a dry
> run before freeze_super(). Checkpoint is blocked there to protect
> MAIN_SECS, so the space freed in the meantime can't be reused, while GC
> and other writers keep using free sections in the remaining area. On a
> busy filesystem, free sections can run out and we hit the below.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: don't run out of free sections in the dry run of resize_fs
    https://git.kernel.org/jaegeuk/f2fs/c/029b14ff22f2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


