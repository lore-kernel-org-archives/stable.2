Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962818;
	b=1K57iTL4eyGDi7cKzN13m6iX1gRSonw/ruQHmwmWXIOW2PDN2AiLRQofU0n8ffTCCKld
	 6GtIYK8WWglCSTu+myE1svHuf42LUzDbzBl6ymUsod4oG6vbnJvToNuXR3bvv6ragGQG4
	 IjT8aYS3leIIkradyqdutUxuea/BM6j8IB+W96k1kqkQLs6tE/VAaEmJYasX6EYqMXKND
	 7KJjAO+Nazo5ZioH2a3tmtJpUywxAF9a4UJAjAyq1qOkHIo/MRGosc4RYTKiI/eX03LLz
	 lfPGoVmraPUmtxlcYz+AO1H06h5FJvtTUdw/cDPoBey3yjuWvMclUEbo4TUNskcZjhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CA91h+RYrhGywzFsanH0umTyX+FqGaxc8+Dewn+1uPM=;
	b=GX2AmuONVxD7v1EPYFxXm+VBMJT3BUpLUtNcUPxq/To/P+bL0cbwNTVN0X1hc7MWx7sq
	 ne7oCXHarcafRjlqDWoOfafKEVsBr5vlA0JfXRjFABqYkL4kwnlS6L3nXmncG2W2VWPe2
	 n0pYP2qm7rn5ei9BlXHp7w86kvNvb8hZTCOcqGfd927Jox4xqYEC3Y9a54Y9IQilOdzGW
	 2hehLOZ8kXzUCT3TzqWv9yA7iC/U5XlXuVwDYAFAk+2R7HDFjBLgY08QFntO1vxvveYuF
	 s9r1DJ0jSqy81cGyH5avLP5ZyaZ89E7zg4S/ucDRVzRpu2Tw8AtAyIPpuVYbPnnfdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/3vfq1n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C157606A33E;
	Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/3vfq1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2654E1F0092B;
	Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962818;
	bh=CA91h+RYrhGywzFsanH0umTyX+FqGaxc8+Dewn+1uPM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a/3vfq1nJEB3jA/7AVVozJ7ng73JhHku9wCUlbfyrzfMD57BtDbJGLx9mPsYHqNik
	 R6q6YGCRQJU2INKBBqjLSz4eYrtDYDn8CvlcPq6HzPzSduNuKrLTIiiopT0HTNAry/
	 fQJRWu7MtnpkuK2+MAswpBNsQjCIC2GhDtTKcS+vg3zCpGagEORhRGpT74hRI+Nx51
	 7Kep8rnd7N5fAhZ0DGvdFFyvCKkw9XOizl4Z2hhZKqlIRnZSziIV4F89MXWfadeGpb
	 hqwEhoZ8ca5BaAlsl0r8gxqt9EicfVUZMz71r9k5ay4FLKLNRS5Mf9czZM8+5hIXBC
	 LEtoUzUx2yEwg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9CF3803221;
	Fri, 11 Dec 2026 04:20:18 +0000 (UTC)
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
Subject: Re: [PATCH net v5] ice: fix Tx hang dump using stale tx_buf[0].skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696281665.4064330.3490795674349542054.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 04:20:16 +0000
References: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
In-Reply-To: <20261203-ice-tx-hang-dump-v5-v5-1-4a8c5e9257fa@hydroquebec.com>
To: =?utf-8?q?Choini=C3=A8re=2C_Vincent_=3Cchoiniere=2Evincent=40hydroquebec=2Ec?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?om=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, horms@kernel.org, mfleming@cloudflare.com,
 aleksandr.loktionov@intel.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 03 Dec 2026 16:54:11 -0500 you wrote:
> From: Vincent Choiniere <choiniere.vincent@hydroquebec.com>
> 
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> [...]

Here is the summary with links:
  - [net,v5] ice: fix Tx hang dump using stale tx_buf[0].skb
    https://git.kernel.org/netdev/net-next/c/bfa7e6ad25ac

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


