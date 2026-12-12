Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109206;
	b=3oZxyLnAs+Tz5NCGYNugQwimgnTSV43jMjK50Ypdls7zxlE0H84ySCZCTshzCO+K77Yf
	 g6g7BrrK35hZ88vMaoIV4hAe3Jja7tD6/VGOatXY4jLtsz5PoIza5L8qYPEETARhuly7r
	 dFHhDiE2QHsRlcv443Srj7QT5RbwQgXQ5Liaew7QLuWl02G9inRO/HtLVuCuuD/qWUQH1
	 hupkjqqWz/jXYDmOaE+YinmRteYugz73SE4YS9tUWsfUHXSAehMcsYztiCHm6uw5O6MGa
	 ZaXXLb0l0NCPODfAKh95+eDYXB4vPPSGaasFq2bjMJ94tTYqJTn+TvKoaUZ+WfNrplA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yMgGY8+kh/3Sya875yC2ZXPeKb0j8Qqpv7BnRrcSyxo=;
	b=j1pPzrV/vi0rkn0ko9n5+K7MGyrjKCgQP1FQ3VHulZ/Gtrb8YgQY2Js46kXd5VB8s+So
	 qOMx1J6qYeY1fFOmzq3gSPmyy8WLSgFy+mefk/V60i4Us0cKbG1wf5vrikl7W6jtwhoDj
	 U5j0EBbLJbILYSLa/e3vub5rNqZz0bTJJarF6YazImbDE4C0AHYynxgXdtLG4tTcYokVg
	 1/iOQAKLc4EP/2Wd0On+WNmLVnGQ8NaWGn20gimbkNldPkTGF/yMZfay0yvnHlQzax2wq
	 Wj89ZQUD+AOwJdJ+wAPoICumrhiLehf0pax+g/eDKyTsKuRFj/zD70lis+oM2pg2zKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5KBmkos;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED6F606A327;
	Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5KBmkos
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B23D1F01562;
	Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109206;
	bh=yMgGY8+kh/3Sya875yC2ZXPeKb0j8Qqpv7BnRrcSyxo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=c5KBmkosA8Vh5ZNeR+F7B1w5/xPiN9dO2Mc91dOqveHLS2UzuHEAiDv+sisr28BtZ
	 8JByuLCiPL2Msy7aD0WtZMgeAbIDtDZcH59nTpLjNTsa55+8YV1+SZrsGMnu3RcsCA
	 CTuN90u48R6qitVrpBdTqUu1IzDK8Xp3hzMcksTT8Yy5CHnx5Ed9dIUoY2+ZhYIgLq
	 AnZmoSQGxDjQzxxLVPfR+Y+5bYRx0jRAl/SyvyJyxIwNKuR4EYzKyvPVZv6mOMc+f3
	 Pc8XU5d8VNu4rJepnlAY6Z8L5y6WTU8TqqFU9Vnwh+hnzqVdi8vTBVQ1n51kvN5laJ
	 AfcauVvBr9EkA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB7F3808236;
	Sat, 12 Dec 2026 21:00:06 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix to add missing
 trace_f2fs_writepage()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179710920464.1484378.657240294688999467.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 21:00:04 +0000
References: <20261212102255.1236734-1-chao@kernel.org>
In-Reply-To: <20261212102255.1236734-1-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sat, 12 Dec 2026 18:22:55 +0800 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> We missed to add trace_f2fs_writepage() in f2fs_write_cache_folios(), fix
> to add it.
> 
> Cc: stable@vger.kernel.org
> Fixes: ea3356a5f783 ("f2fs: support large folio writeback")
> Signed-off-by: Chao Yu <chao@kernel.org>
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: fix to add missing trace_f2fs_writepage()
    https://git.kernel.org/jaegeuk/f2fs/c/5d0de791c313

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


