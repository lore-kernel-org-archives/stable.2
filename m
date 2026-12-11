Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973617;
	b=O0ymZtkKKCafCzeQ4QbpuzBK9mL8StYnP21VeTu0zT+pJEtiQ4LRHzdkiyFvbgaAJAmw
	 hlO3MmxHNW6XjEA1fU6NxW5z0P9VY8XGiXtvEW7AJGTeRt9JEuM1+zizd6d67Hsb0SE3P
	 3uv8jYNj+hE0H2krYxoRS6nokY36g3ZfiDZKzRgJYSVrVvls/A6llMEy0XEUWRQo8qElc
	 Z+dlR86dMokqgUNnWa6iXwFYL69ZYLwn9ha9BTU68hEXDLz4PEOVu3m6tbxxMR4FZJIWf
	 PXzLmxnBN5HLg96prgdRnX7ImhUZwFUXE/ktyldlJQdrnyt8FGx7hgyCY6UYy5qPIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973617;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=D0b9Zc+2L/yi8gaK3gbkINjJGsKHBkKvHzFt4KqZ6BQ=;
	b=4e/NqmnYz7ULUy3kPiZwV/XWK/vvwmsCaLa0tG7HMrpyGOkJ3G5NRfByj3OEWYmtFI6S
	 N6nHS8WF+qbVdi3fnijauhpzqrn9HR6dMgjMfghGuWC3tyt/LlBetW0BdRqdo0zGbybmM
	 Pcrrh2EfvE6dK9qKIfc+7tKrLOYeSg8/M7fdgzL7btDe6OBymeDgUEy9US5I1HohvE2lR
	 ZFj5Uz4dl53nH3At/xHUdRNmkotuZM47Hz+awsBxqo1Mn+9cMscDp1JMHdPUT683G/7yy
	 fE907d5YydKXVkhTlQtxZ8pZ0A9ItL1hnS6CeTzA9ioSvUoBHfxWc2bMk+yK1/Zkngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px52FYMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863AE606A693;
	Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px52FYMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F491F0093B;
	Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973617;
	bh=D0b9Zc+2L/yi8gaK3gbkINjJGsKHBkKvHzFt4KqZ6BQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Px52FYMHV+DUQu8BEuCUDc6c4XnDXL5G/j8nW+4pvcuIAQkJgX1QaYnL0hpBWRcRC
	 3zG1GX5+5+Ybu/FNqb/Md89hw/CWJ2cKdbSA4DiP7mR5B2Faux/SXu0p7SCiPoJPF8
	 EVsithH5iaA6hS9hm4FUHFFKoPWm+pjBGvk2HiBb1RSrOtQovnr7IntgBJMlm4COzC
	 +S4UcFcURXC2QKJdty8ZCI/3dfrAA+UuTUqSFNlb5YSLaxcblr4faPzKE50Y6W881x
	 4c13QiJBTZZKmLNN70TM/SUqH5N2DVNUQQoTg/4fweexr45UIzqmbsF2Iga/+wyW4U
	 6BmcQAXj6Sv6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599FB380044D;
	Fri, 11 Dec 2026 07:20:17 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2 1/6] f2fs: fix to clear SBI_IS_CLOSE in
 __f2fs_remount()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361589.4142832.14036904425904301032.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:15 +0000
References: <20261208085814.1779213-7-chao@kernel.org>
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Tue,  8 Dec 2026 08:58:15 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> If f2fs_sync_fs() failed during remount ro, we need to clear SBI_IS_CLOSE,
> even filesystem has already shut down.
> 
> Cc: stable@vger.kernel.org
> Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
    https://git.kernel.org/jaegeuk/f2fs/c/b46518f002a9
  - [f2fs-dev,v2,2/6] f2fs: quota: fix to recheck quota flush after taking node_change in checkpoint
    https://git.kernel.org/jaegeuk/f2fs/c/a7105252d5c9
  - [f2fs-dev,v2,3/6] f2fs: cache: fix to submit cached DATA bio when waiting writeback of meta cache
    https://git.kernel.org/jaegeuk/f2fs/c/413cd6cf0574
  - [f2fs-dev,v2,4/6] f2fs: atomic: fix to avoid preallocating blocks in original inode for atomic file
    https://git.kernel.org/jaegeuk/f2fs/c/5306ed022942
  - [f2fs-dev,v2,5/6] f2fs: atomic: fix to keep committed data of atomic file in f2fs_write_failed()
    https://git.kernel.org/jaegeuk/f2fs/c/6e152a19aae3
  - [f2fs-dev,v2,6/6] f2fs: atomic: fix to disallow shrinking atomic file via truncate
    https://git.kernel.org/jaegeuk/f2fs/c/e3ad390f99b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


