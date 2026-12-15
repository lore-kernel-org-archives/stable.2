Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354017;
	b=YCbOO6NpQNyn1ZaqSwiRwMbJEC6ttjyB1/hmuEU9BAbswjJo0cjpZYFuYgYLvdTh48Dt
	 smXqNikeov1gMZviXfySySrlctdg/rm5HienY0lbC1dt+LNovUJmy2FeGn3yO7HYQjXDU
	 KPNYWmV8638ct+bicP/8uJpXkuDpzNSoVoDxFLvTgoSv+5KNBicPJhGTv9gYNmHSkEkOV
	 VpxwViSNIXWY/OoqKPPNyaEqnOXfF0eXWHKD/b3WJYDM2GxTtZjDRyhmve+6RSiDtTB99
	 Sjgj7p/MjWhOc0NlVErnzatzXeBOHoHvyF8rNV2ZfetOcWQir9YxXEWM06Fi39R/crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OimFwwE2LGar0rwySkAlcvm8wDixoz3VUcsK7Rv+H0U=;
	b=4nq+HRMjdpaBFNMIkfCa8QLr7fnNUvx1YFleOOzRthuk/+0IiCOMZ1y7VREBNz6PSSi4
	 BzrD0dDSw6qYuPMwlWwoc0dtEkUlbxAvD7LhVy7VBJDJVRMB31xE5XiqFR6V2tZ3e+h4M
	 rboTOCr3zE+XQ9F8CnNh07H7YJo8X2fk/nTyfss5+5NLDiNRtmPy7v79v8KLu2/qDf/Ou
	 67/DCc7rbhdh6h+d9RETWioIzRjKd1SUv9UHwjwn3ZDxb1bhAqdHwDHrp2T06v2DMNBWw
	 9jSVoZMotqOZMpiSy+P8XCW/4C4sT9E08G5ZRZlzxXjzgUvidsZQbtEb51mjzMbRafQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTmzIC4L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D7E606A31D;
	Tue, 15 Dec 2026 17:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTmzIC4L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E105B1F00936;
	Tue, 15 Dec 2026 17:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354016;
	bh=OimFwwE2LGar0rwySkAlcvm8wDixoz3VUcsK7Rv+H0U=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RTmzIC4LCEqDcFZRoEe/UxHltkrac32o/RRQhD+kIpdRX4kPg5H8+K5JDJrNEXo55
	 SyhuGFUkNK+YH2oK8G4cMCIjuAupmwNWUJUy9LLxMsgPndcbde82nMIK6pdpJBM48o
	 PwbHlr87z0ai5XOsFWkn4nBjvBfX+h6I+d0K6KmHB6FPI76MkqZFcEaI4OJisxudXt
	 FmwZdDY+FjMfwGp1kwkt/7qJ/p8hIie5sv6Y9l2O7maVt9B/6WbVkMOh5Jclasr5vj
	 H9vkhDBbL7e9I+d6/wkZpxggIKClc2IgTrtaWnDkdrk5dh29OwJvNrWnpY3kzRUaI/
	 F0z5Hhfj4QYWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B46392ED01;
	Tue, 15 Dec 2026 17:00:16 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix multi-device resize div-by-zero
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735401539.545658.4182407241417440539.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:15 +0000
References: <20261214230238.4139665-1-zhengdaniel@google.com>
In-Reply-To: <20261214230238.4139665-1-zhengdaniel@google.com>
To: Daniel Zheng <zhengdaniel@google.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, daehojeong@google.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 14 Dec 2026 23:02:38 +0000 you wrote:
> update_fs_metadata() updates nr_blkz of the last device with
> div_u64(blks, sbi->blocks_per_blkz) whenever CONFIG_BLK_DEV_ZONED is
> enabled. blocks_per_blkz is only set when a zoned device is present, so
> F2FS_IOC_RESIZE_FS on a multi-device filesystem of regular block devices
> divides by zero. On x86 this oopses after the shrunk superblock has
> been committed:
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix multi-device resize div-by-zero
    https://git.kernel.org/jaegeuk/f2fs/c/10ab31da4dea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


