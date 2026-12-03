Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340016;
	b=iHlWUNvzNG/+G8wdtcyDebZQmefyJOR2kkASwOoYgvC4OB5sblCorLbIOuDKbr+RnJut
	 9gQv32sQ9aEg7kzPwLOVy0qMnW12KOxYNeafNd1xVmV0RM0naIbHQJd2INx8HxFbfHcsX
	 nk5trbhp0v8lL/Whl0wo2tB0HbtPjjInjPliooBJigmFsVdz9932zU46ETxKQzOLco1OE
	 kLYJEIZL7xSAt4AS9tcvaMzzCVvnb1uL4yPrimOcKgH9kK3DtfrEDLnL6aNLa6dlHxaNr
	 /jLzlcB5RE3Wmb5Ps32jO9RZKP0EsoZaQYrcjTR6MYxJiXMNkNCnO00RAHH+JI6ggnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AvOlj9jrMYyN9mJ4gvlzzNkGUR+9ftGgB7zSjhujna8=;
	b=aCEl/bcoo3C45b9CCrlMVYK43EUfAOpb0drA6sK3o88szgDUqBVYUZ9Sja7GPeh4VI54
	 W1qV+87xTMYDglFQ8GdymJHock0Nb7t4J/lhqfEwtuIZT/EkEN5HiSOOj7OPvvz1wqhrG
	 rTNpEX2+TfNu7DV6nSJ2aTYSM26xAEq73vwvucEmwZUqY7JY7pDOOuNaPlMppH9WxUvdZ
	 9a1c4eL9uCwGWY4NNlztFlcb77iIP8DhsiEJm/DLDdHdund2omfdoHOVP8jXZ0HwTDSVl
	 EIFtTMSh43Tbp1YueR+tna4p1/kH5C3qfPK5gmg9Wn9EnzwB63FVmXf1tNSklQ+SCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am7zhziz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D654606A685;
	Thu,  3 Dec 2026 23:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am7zhziz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 254011F0093B;
	Thu,  3 Dec 2026 23:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340016;
	bh=AvOlj9jrMYyN9mJ4gvlzzNkGUR+9ftGgB7zSjhujna8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=am7zhzizXPfmS951as32C4I7iwJIxpWXLn8Ycz51RaA0OBhWA+aCGT5EAVGnyfl3e
	 PFN+vLxDv8G9WbCkFXAO1Y7H2DItIiCWE8KwKgOBt+RdDI5EvqCpH0vmNaHallYDrD
	 3uzzTCVSPros24iICQKeM+yal0BzWfTqI6ZvnU7C8uKdLLnqMXVKfCKk080ALdjFlJ
	 6axksbk/SbYDcPb2m0NJq3Qg3IQhGVeznqG+UwcqCOqbiDTRUUjpXYf2aBL+Bc/+vJ
	 LJ+0lFMoME4/6qcQuiPKKkUIZKUHHyQcSoVO4Xh68dt/DN4hioxvMiDGKp4yORAh36
	 7X1Xj2apVM5gQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C906391B141;
	Thu,  3 Dec 2026 23:20:16 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: avoid underflow in
 get_available_block_count()
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001464.710291.9991043901048783305.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:14 +0000
References: <20261114011734.3806377-1-daeho43@gmail.com>
In-Reply-To: <20261114011734.3806377-1-daeho43@gmail.com>
To: Daeho Jeong <daeho43@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com, daehojeong@google.com, stable@vger.kernel.org

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Fri, 13 Nov 2026 17:17:34 -0800 you wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> get_available_block_count() subtracts current_reserved_blocks,
> alias_reserved_blocks and root_reserved_blocks from user_block_count
> without checking the result. Only unusable_block_count is handled so
> that the result does not go below 0.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: avoid underflow in get_available_block_count()
    https://git.kernel.org/jaegeuk/f2fs/c/9d6bed44b6ed

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


