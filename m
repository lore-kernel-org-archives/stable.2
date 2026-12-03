Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340013;
	b=knaZOZUbK9oT2onceJOioNmrT5UTjYlfNyclAK4lNqCpYjjwNKPuATNwkpyWgDPJB1U2
	 KFjEegJjIN2GiSL9yCAAPpstTNSvL5RZ3x7VnaZQApGn0aHsu8TnCq0X865fQ1uOMyJQU
	 eBMlZUQYLvcI58Xpqzm0nwYTwbg6dW5T3SMP9xvE6p2Gb/lQxKkLbat6L3H29cjtjXYIQ
	 BUcci6F1CHYjKsjSFy5pcDdgfanVW1tGRh+wC3PRHkJ/XeFhCOzfk39qyfDYZlDY7ggbZ
	 W73YyCTEzmHmVB4C+hoqhNkcmEKv5QQ1nCCq+MwbFas1F75RRd7HxUS+a+cQSR/DWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340013;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ml9vgaI7EAR8/UvfZgxwYqGl9s30GUqVsBZQDoptu+0=;
	b=ABosel4WRzHwFlwX5iqrg9VU1dnrQLavMXsgwXj70VNyMxh8TwL7+ZQjXpoQs21eEr8M
	 KFvjayfP4eVTnKBuFBzdOd0unNH+lpj5SAX8ZGCqqYxprDMHKtUmHOTvgVPeKq1ag6kNJ
	 /EBMtKfEZLyeT3um8u3uJ4eF4F/Y8ShO+xHd/DKIhVHKoypinc+oyrnXB0y9cI5sEXuN2
	 H1eczrjLUVps9c/DAqC7acl/C8aDfQ+PiA3jkxakUd+0oILxvj07iZkDX5uuZ5368VMgI
	 lTLOpbwiSNH9TKfsq9QxAGDHzUxonlGzN/he7C34x6vG+r6T1sT+ZZ46UGFfbgZcUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGEgletL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D785606A339;
	Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGEgletL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F891F000C2;
	Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340013;
	bh=Ml9vgaI7EAR8/UvfZgxwYqGl9s30GUqVsBZQDoptu+0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WGEgletLljLotgbhHfrUCuHWpx53Vxd2KoiflNjNtpmTTtnrmDO8n0NlSkosIXJCm
	 dT1QKl8upUXmDhW6d7vvyMNHVn1NhN1qh8zdvR9QDGiWi7eb84hLZiKMYbHuNcOtw8
	 4eWzyz3ZwG2tyoZp67iVYoAE7dEf6dnkyQRLb5FJNxjswo5SIu3qEDgSV8XvqgozQC
	 rN5DXqypwh7HLoeGFkaGUCtfQ3ik+iZGNA3ktKJfkP/oDnCEj1rQw/EgRakVVfYQYM
	 OGp81/kxGXZ5D2Clw4dKRfq/AkB9U8AQJgv9KLjQBEH64XGn87yxLLk3hsv+o1tRoI
	 uBa8bPx/lDetQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C952391B141;
	Thu,  3 Dec 2026 23:20:13 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: write a checkpoint in fsync after the
 warm
 node log is moved
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001164.710291.3838589905045635806.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:11 +0000
References: <20261115213540.2100311-1-daeho43@gmail.com>
In-Reply-To: <20261115213540.2100311-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com, stable@vger.kernel.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Sun, 15 Nov 2026 13:35:40 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> Roll-forward recovery finds fsynced node blocks by following the chain in
> the warm node log. It starts from the next free block of the log recorded
> in the last checkpoint, and each node block has the address of the next
> one in its footer. f2fs_allocate_data_block() fills the footer after it
> moves the log to a new segment, so the chain is kept when a segment is
> full.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: write a checkpoint in fsync after the warm node log is moved
    https://git.kernel.org/jaegeuk/f2fs/c/71cfc1de1a80

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


