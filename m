Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340022;
	b=cDNlH6/pBzzp12DtKOB4ejP++7CQPvDG6YWG+Sf270gWD0d2q0vCwQ84sQcwD24OJC8L
	 95+ni28AsQEiOgT7gvUh5mGFleUmxqZLG+4DMHCKEomiuSXXSEr8eWfp9OwkXWpnYE90m
	 ebObVrZEX3DNP2WrZwSrcvn/blRnRuCo1kOIP+8Sm7QK+ZO5h4YJwEdjlOxmvxoKKMgcf
	 IMSP+Zl/s0EtPlIuIwlHI3y6AMj6IflTW6e8qsnuV3OQYk/1UmL3X6ruSKqYyuQefCwq0
	 10NTxe9+6v2/XEcE0/+wHEOeYve8KQskWjh3r/IiModZvR83HkhCPW1LUOuKvbubjCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340022;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Hm6wZQzmtOWZUegh0OazsNgMYX0GVCzreXrTaWAtU+M=;
	b=CFYedi0cK9WKlf72akbrPbRH3QgL5IMGgsB7D8tpZ4eaQUdi5G8vWB6aDD/6m2WoODkL
	 Thdkhf92xewvW2+P6lshOmerkmakOSWV4bVfp5kcAmTXYBDg6nTdUKnbki2zHk2TkAvBf
	 3hOsOSd6Wqu6EB9SDPCI1wv06YAyJALl6ttXi0h4XuDLO8oCu558YQa3i6S/Q7oHFZcMm
	 1zJpELzfD5efjaaMwy3rrFqDnoybyy+9vr4T1sIc2N9ee+mkG0Utw9cKMe+aKeG9YmFob
	 pXFHcI57uPhW3u0yTemHyYeLFTDUutXc/YMlN/fyJXRnPcWjBxhmW2T3HphfkOQtWGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAap0Lp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF94606A686;
	Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHAap0Lp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252091F000CE;
	Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340022;
	bh=Hm6wZQzmtOWZUegh0OazsNgMYX0GVCzreXrTaWAtU+M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QHAap0LpbOvTqEuyKuXBhiGHbeWWA51Dda4N4IIG1DtvU6bS3PacZgAoJpqda1Irx
	 bkOHl+qmKv7V9HdZjGwE7HBu8thu6CyjvNEFhQe2Gfo6esI0oApHpbs1XialyqOBEK
	 OtlnnVFU12x6ncFUGH6tl4DhGyA+raDzPnkR3IFCjaZLZpbGMve53lyO6ZvgTBmONA
	 eIFRwqVZT+k/UP2kCstHjfJNOFsIRzJbrrmMNODErxrBWKiNktwKf0swcIywghEA4E
	 wLK084+CfgFJ5v1RtWuvsC7YuA+xhZLRVZAnWAyoHnZ4N3mWlamDGxToU8DgXOlFWe
	 w2XkW0wzYBm8Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C96A391B141;
	Thu,  3 Dec 2026 23:20:22 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: skip further SIT updates for already
 invalidated blocks
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634002064.710291.8743920298665684598.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:20 +0000
References: <20261107061830.30764-1-jsjlee1020@gmail.com>
In-Reply-To: <20261107061830.30764-1-jsjlee1020@gmail.com>
To: Seongjae Jeong <jsjlee1020@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 yi.sun@unisoc.com, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat,  7 Nov 2026 06:18:30 +0000 you wrote:
> When update_sit_entry_for_release() encounters a block whose bit is
> already cleared in cur_valid_map, it reports the inconsistency and
> corrects se->valid_blocks and del. However, it still proceeds with
> the discard bitmap and checkpoint accounting updates.
> 
> This can clear the discard bit unnecessarily and incorrectly decrement
> the segment and section ckpt_valid_blocks counters when the block is
> not marked in ckpt_valid_map.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2] f2fs: skip further SIT updates for already invalidated blocks
    https://git.kernel.org/jaegeuk/f2fs/c/ed3a071f78e4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


