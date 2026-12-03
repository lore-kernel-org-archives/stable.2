Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340010;
	b=Kkmv2a+uzL1QGWmd416V/nUpGZEoxIpx7v5lYzybYSG1w9lAmRvMmgnCLTyLPKdhPEAn
	 lPbQtdqY+b+R8pSmr2bktTP0znR9U7dvRPEsMYKgVGhyKt9xMSkh4TKwweOcPs86H7WzI
	 0K2WwivHXIpmI1Fau9+Tz3wlPddGtwm+KjwTb15A98gAAfd3HDvISJ+S4/aktRqn9C1xw
	 oCy//6vx3fK870AfbtNiQDQGQKNvY6q/DeOV6S0R5QSKmobIRDCsYTN0uRZQFexNPpfHh
	 LzGSsQckZYZNgbpFXsnAJvc+gLZURNY+AeNKj9ag8rTDYMC/1XTa9As05ejyXQdEA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KOtmEJHLazOIwgGr5mlxUUVNv46a1+byYsaBiOXrnU8=;
	b=CfsF/agWHqXd6ZV51MWIU/LSeynm4VISDk4+iLu5HPRGOzugKbcDrrSF+BNWXhJEjBjU
	 tuivv/xzx3LXps8QW/VB040Kkui1H/qUWSs3s2/wp/cvTWfaOBt9rWuoLY0n8P1w1Uz5m
	 jxtp4pC/M7KdHcLCrmBjSGf8M23Rbzo0vrGi/BkZD1+s/Lwt/dMmHzskH+qRGmk7LNHLw
	 kiDqFH37u0SM2RB+Sc4IWH12NioQDIxPyfCBhVEYaapinixAfTCiY05NwhVMQV0B5r2Es
	 eDWqIXZzgzNiiB8r/svopH3fhVA8jjFMvCJ1uUMd/Z2yHFtPOC3VRXlCJuOjhnSCtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzoGQPzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FD2606A33A;
	Thu,  3 Dec 2026 23:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzoGQPzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48DE31F000CE;
	Thu,  3 Dec 2026 23:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340010;
	bh=KOtmEJHLazOIwgGr5mlxUUVNv46a1+byYsaBiOXrnU8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZzoGQPzRK51krDjvU+ERymtjQswdVPc2Pify1/b0fZHywA67+BuphheqfAKUHr9EG
	 GTXMKxbyCBx1EwprsDUrxVx97fg0WwqUIji2nW30l45hVq+UjO5KwRWJPu9QBNx5fr
	 SgKdX4yqZi8Y8be7aqZU1jxnmqa+YDxugKww9LXTZrao9xyu2G/5104jw9mcDuePBz
	 LqQXjJdpPWxHP6F6xIP4q5hZS+gLoalOGm4o2vbqXKH403TqpHz+Im1Ju8dXMMhXTK
	 3Tl313R1zOdi2p3SxqDcoVO/1J5ei9hpFSmQn4zUxe9M3jojcl022ZsRPqBIcTqZCc
	 yRadTSPaqA9yQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DE59391B141;
	Thu,  3 Dec 2026 23:20:10 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH v2 1/7] f2fs: fix to persist i_size extended
 inside last block for fsync
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634000889.710291.18168905853695659276.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:08 +0000
References: <20261127105608.537148-8-chao@kernel.org>
In-Reply-To: <20261127105608.537148-8-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 27 Nov 2026 10:56:08 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> generic/737 fails on 16k block size f2fs, after writing a 1M file w/
> O_SYNC buffered or direct IO and shutdown, the file size is 0xff000
> rather than 0x100000, i.e. the last fsynced 4k data is lost.
> 
> It can be reproduced as below w/ 16k block size:
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,v2,1/7] f2fs: fix to persist i_size extended inside last block for fsync
    https://git.kernel.org/jaegeuk/f2fs/c/3ef37c421f2a
  - [f2fs-dev,v2,2/7] f2fs: fix to return -EIO from f2fs_sync_fs() if cp_error is set
    https://git.kernel.org/jaegeuk/f2fs/c/391f690b9167
  - [f2fs-dev,v2,3/7] f2fs: fix to return -EIO from f2fs_write_checkpoint() once cp_error is set
    https://git.kernel.org/jaegeuk/f2fs/c/4f9840ca68b0
  - [f2fs-dev,v2,4/7] f2fs: fix to truncate stale meta cache entry on in-place update
    (no matching commit)
  - [f2fs-dev,v2,5/7] f2fs: fix to truncate meta cache entry in F2FS_IOC_SEC_TRIM_FILE
    https://git.kernel.org/jaegeuk/f2fs/c/8bfdea283394
  - [f2fs-dev,v2,6/7] f2fs: fix to serialize truncation of COW blocks w/ GC
    (no matching commit)
  - [f2fs-dev,v2,7/7] f2fs: cache: fix to initialize f2fs_writeback info at mount time
    https://git.kernel.org/jaegeuk/f2fs/c/e011b4e707b8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


