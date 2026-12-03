Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340020;
	b=gftoiMSDF5moGYrN35pjQ96QWml32xQodlWYyyDTiQpqvv22/MXvMy0LFz0nRqroBTMr
	 OXD8/ci+u8Ak3Qd1hLoFbkS6dLpQMeWga6TxphsijHpWzLC4sRc+Nmx6HZDnkGbjkD1Wh
	 dZbDrPiWS22wbfLfiGygH6RPd6c46sgJeHALo/Kc+4hngQiP8TuyW3pdm1MDubaqmpeSJ
	 i/kmo4YfsFR+RVEsIu/yyZJhnPymY5dDMuC/AANi/YrbO7w7wSrBBZQ5LW7/TvWF7wcmq
	 u6oqVCvp9/mc4Jy+ElUfgEiFM6kgKpf5Q+Mk2ZT4daVKfwfk9apmwKPbdbI3gKcXg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dxNXvpbzb3cFEKWS1loXpbYSPs2UwO5gnTLcR4WCiGo=;
	b=u8of/c7ANhgNZ7MUCAFh60g3c7koL+DU/56g3sr48x5nrQhz1dcmBwZmSvwuTFMI/q7P
	 YfleHfNJmRliJYkFC6vTVfymTiNXR1m+n0U0F8XZaizku0SzuOv2Lzdx8nCb9QxORBI9l
	 IXGWHHIDrQm7MnneWOm5WFX2ZOMmOO2pyB2QGWFuRyj38ZCZjZEpcPtXewZe5eCm2rAW1
	 5j+NZA7rv//l46Pw/aiL0zfl3D0L/HFH9MWY5z2gha3q6foS2UEk/itUxFIJqFdGrSYXH
	 Xc/bWZPW7KyfbUch7HkQsPu+be+jck2KxTnPCPH+E0UDYDsvpa622NgRMLgSFwqjpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSScnNpn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283E606A33C;
	Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSScnNpn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA061F000C2;
	Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340020;
	bh=dxNXvpbzb3cFEKWS1loXpbYSPs2UwO5gnTLcR4WCiGo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KSScnNpnDAwB8wr6R4ocP69hflI40DW6n2/bkFcW6aRKKcgJ2g3a1r4U875vPwvnY
	 5Yd0KHGO+ldqB5HT6UY95UJ4ckcSDdzc9CIqsiznrc3APx8Bu+Okwggp6qSuQofqyk
	 kpNVg34UklbAMXHJ1jHOxAJheFmIu7kqpOf+XF0crUowfssBoxEsNeAvukRzU2GK2M
	 LEfkDl5ucRySFL9Yj7Yut83nztgtRKWGxk6E5SRbk6HCDOKN5EETZ/9huR6fi3PjkP
	 YZF7Qq1dtXd7yN2HMfesRP9Zx8ibdcSvl9tUpqlg5x+xq1ROFVjoxE2DS9UMJX7RC1
	 G6+IJKl2cl7Bw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 969FC391B141;
	Thu,  3 Dec 2026 23:20:20 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: cover the checkpoint of device
 aliasing
 ioctls with gc_lock
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001914.710291.9695853064546050193.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:19 +0000
References: <20261201171944.3919669-1-daeho43@gmail.com>
In-Reply-To: <20261201171944.3919669-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com, stable@vger.kernel.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue,  1 Dec 2026 09:19:44 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_ioc_reserve_dev_alias() and f2fs_ioc_release_dev_alias() write the
> checkpoint at their end after they released gc_lock. All the other
> callers of f2fs_write_checkpoint() on a mounted filesystem hold gc_lock,
> so only these two checkpoints can run while another task holds gc_lock.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: cover the checkpoint of device aliasing ioctls with gc_lock
    https://git.kernel.org/jaegeuk/f2fs/c/cb6e779064a9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


