Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354024;
	b=YpaZVpxituyHM9LGIMfeQlzPsAWAsKlmF9kGor4+hqlQaoy4Bn9+IWiK5Cwf2WngdPyD
	 14T26EI9n0Iwt9xlXTN6LDL0kUU/HeyhAdYZ05k/lIAmuhg47MyaD1Cg2ghfhEjbQIhud
	 j7QSU7XLLvV9zAMVUYKLr1BKeSvqOeF2m/R8737cXkVGS9ORRMNtZTcWLujcccyz0GtVW
	 nG74zhtsP4mufM1RnKSMG/venvWExWkJH0I/LoqJwON3BuwkvOFvuABCdRHPLQeMcxTof
	 kReMgQNZdgnj4W+WgyZbevC8lcf5+Yj8Z1RFk3+Fzc9np+vivqSit4/Nm+d+niAd+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354024;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=77pXGtvDnR7kskmSlwpSWy4OrTTcGo/fSfDKIXZ1b94=;
	b=XB9aMHApei5kDT3LkIaXRPpJbcrCO2RfeF3bEBVIWt75paAvzlvsoJ4E/f7uZNvjqx7Y
	 R50H0ZRFTUz7VMnWH9JajzwlPiCTb9U/rEF221cxXhj17Ho7j1P+groMlPRDLoTZg0yEC
	 UtCXkawSyznc1WIrQSrqy7ENzREsoA7stjWLnG29ycQmTujfbfWB4eIkCtyqgPss9xWXf
	 Z+Hh7j/LJknjQPjoIM1GvTNu8iN9enC6r2yBb4wewdhh6mnJ04np85jwSMaA9Tpbyan27
	 QqTvYWCS5Y7lS6MAfM+EYUSWEzF4PJ8O5zrsjHY8n9BCRpltlipjcua6exp8EoqQlqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asIZWUef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EA2606A32C;
	Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asIZWUef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BFC1F00936;
	Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354024;
	bh=77pXGtvDnR7kskmSlwpSWy4OrTTcGo/fSfDKIXZ1b94=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=asIZWUefUEtMgrbm3nsBHFVy0Wp5B0QKQdEF1L4vahqXH9G2I7tqru9rCYCSoQ31L
	 NMHMHrvd1Fa1oZmSk/yNfIORBpgG4OffULGqxVptld/NMJ7KgJUyEO9TK/z+0pbf+w
	 2/7zzpDW8qyD1X6H0xZxY0CBFUya3DenPmqUnKZM/f8wvV900YS7unjWXUYYZBdvRD
	 PVscUvsDZ5eY2uMO1TitXNVCY7EmlaTEBdtd/bHKhkPz+xttE8H8LXqMtEwRbhv+sF
	 iHspQ33H7bWyFUzHrz3OHFm3SiB7yC66BeOcHa4I5iMML/u/OxKZtnSZ7quVft7qxC
	 zhkTxIfhEyxGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59941392ED01;
	Tue, 15 Dec 2026 17:00:24 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't WARN on a dentry of a missing
 inode
 in roll-forward recovery
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735402289.545658.14867261174953292609.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:22 +0000
References: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, yangguikun19@qq.com,
 zhanxusheng@xiaomi.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed,  9 Dec 2026 10:09:59 +0800 you wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> When roll-forward recovery puts back the name of an fsynced inode,
> recover_dentry() looks the name up in the parent directory and, if
> another inode has it, loads that inode to unlink it.  If that inode
> fails to load, for example because its NAT entry is missing on a
> corrupted image, the WARN_ON(1) fires at mount, which panics a machine
> booted with panic_on_warn.  The error is already returned and recovery
> fails.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery
    https://git.kernel.org/jaegeuk/f2fs/c/c2bc7b4f8183

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


