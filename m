Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973614;
	b=ijHc5wxTa+ac4nPP2zQiPtG48XcOVQVeNMGCxEb4KO7nMrEm2WW5Y54B3SH1ciOywrsu
	 uoamFnLfvTOjZd/8PWuSYfAuNJFi+6FBqg+hR+sATfZ5HMlJD0B7VefNswkExN1Gtavrz
	 VrfbGSPrHvlKzQTmjeFESHAKT901jwUdcxpBvGPo9qXoNhhQ4pU5qnvlmoTTEy4RHMJr3
	 htogNrdnIEi/uHk59qqGPN/E5ltMp64O0liPTseqXrLUopR7NU3bx+eUnx+Z3gT0hKh18
	 SP60cqCy39uAhs6MfMBIQoG7F9WCo3IsSX6sqhlWfNO2VmhFEc0t63RC6vmS8qwm4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cZisw8VfbZIuA0DQX6P2snlBvAOOeA9ash0zIyZWvoU=;
	b=Cp7HkNlcpNyiwxF2mSXJMSgq6n4D6fNjcLsT2xaRgvHEERq1l20UzGe88GCkzTZUPBuz
	 e/V7NipPXOmHnkO/bI/NmmmmwER3NlpwJvwiqwV6Lu2cePn//3UOZqDFUuXUFa1Xcn23O
	 4NNLPaVA8++FBHRtZfw/ncsBFBIpuN+0VXvwbygxYAJh7ooPFwnZvuDC+031KlubNyE7X
	 61DL4ywLY/Fm332cCFomRbGExL2atlmmGAGvPsjYW4KbfTSn9CV3A3EgNJsIf91kBKFn5
	 m/IK6bWM1Ko637EP5D8sUwg3CAnLBDLapSwXrx7XHM46chZDgpVDFAoPmIhIUtOV15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIt6DhYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB32606A32E;
	Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIt6DhYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647941F0093B;
	Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973614;
	bh=cZisw8VfbZIuA0DQX6P2snlBvAOOeA9ash0zIyZWvoU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BIt6DhYb1frFcmtbo3LxNwxF4tnSNHmahEMBMXIWRLfDwNbcScPRjoba10iNxL5wW
	 T/OLtRqt9GdW7bmJ7mqlTIJecxR/RInGUkowT0Pqdqm1I/Bp/2+Nw+C3HZlZAQaT/X
	 3LBloAI5tbpoBJdSaRaRZaMkELgyRY4pWbPSBLmQ+q09+TKLJ5px7vN0l0ryK0QriK
	 bTS4bbziapu+SJsURlenMvpiRIDtjW6rcEuKQ41k/wuZphwiWv3SX6qkRyOVbqcZPX
	 RGEFSVjenCGblpn/3zXOYaHZ4mjPYeZ1LouaD4Yjk8l2Fi6Cc5MAHY+C1uWLhLwf4S
	 UOnnbg3/LeYtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5999A380044D;
	Fri, 11 Dec 2026 07:20:14 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH 1/5] f2fs: fix to zero post-EOF data on disk in
 zero_range
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697361289.4142832.15623385403009255862.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:12 +0000
References: <20261207111801.3397360-6-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-6-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This series was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 11:18:02 +0000 you wrote:
> From: Chao Yu <chao@kernel.org>
> 
> Commit fda0c0dcefc2 ("f2fs: do f2fs_zero_post_eof_page for all the time")
> zeros and writes back post-EOF data of the last page when extending i_size
> via truncate, fallocate and write, however, f2fs_zero_range() w/o
> FALLOC_FL_KEEP_SIZE still calls f2fs_zero_post_eof_page() w/
> writeback=false, so it only zeros cached page, then it zeros
> [offset, offset + len) and extends i_size, but [i_size, offset) in the
> last block was never zeroed on disk.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev,1/5] f2fs: fix to zero post-EOF data on disk in zero_range
    https://git.kernel.org/jaegeuk/f2fs/c/6e8a9a795301
  - [f2fs-dev,2/5] f2fs: fix to zero post-EOF data on disk in move_range
    https://git.kernel.org/jaegeuk/f2fs/c/2569a85623e9
  - [f2fs-dev,3/5] f2fs: fix to avoid zeroing post-EOF data of atomic file via original inode
    https://git.kernel.org/jaegeuk/f2fs/c/730a7abbfb59
  - [f2fs-dev,4/5] f2fs: fix to avoid blocking in f2fs_write_checks() for no-wait IO
    https://git.kernel.org/jaegeuk/f2fs/c/a9990ea2023f
  - [f2fs-dev,5/5] f2fs: support no-wait in timestamp update and suid/sgid removal on write
    https://git.kernel.org/jaegeuk/f2fs/c/0d44e9dc3e11

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


