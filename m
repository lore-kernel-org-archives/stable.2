Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973641;
	b=10yuGGKZ2n7OomuhtKMCdGVkONrhxP/OhQYAqeIn7e/GN+Hm12UUZSQwehfxwaaaj5A2
	 4SWX6bUAv1l60jm9rJKFlGoc4V+MPwtXPki7s99YLTFdHxTuZWbximK+BZRvTgVhw9QPo
	 4lCxHODTWCmN3Z86bQpYoyW2LQu39EuHMXBQW5L6+NFEdptQRGpj/TBIjQCi/QymVcayd
	 O7NZ6vpEyTCQGje/cJ5Z+uAu4VQwyC1V7H4+10LZoEcB8w95YpZgfhKyVcAW56lJso9ut
	 61kGdAuhndkBtEDEJWuoBxmXo2QUZb91RXDG/KrN324dK9aDos5brbf8AW/n8wazMiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973641;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wx6da51bNDvwUQ4xiGzULKixb2T2tbAy62Z9JOB2yU8=;
	b=4LMc5XErsKEimF65U1Lii27iGewW1+fqK9ND0vUBeFEBtnZ/GXiGzg8Jzd+XSFfYeH0P
	 3bxAhuR4mnoBdgoIBLfPIu/INem0qmqt+AT720yN3FGo9qykNMFfqlVlkNV9Xsvnw/zli
	 SQ953kXKVsfOYdV6/FVFhmHfei8CGfV3O2ThFiGF9AYeEiEVmHAT2Td5n0WM7Ah82k7ns
	 WmPxFj3cC9dpap9eW8W6ppx1eKtEq7ABxOWd0q0z5UqKdg2Vkh6JsN3jhcjS6hGtyoI59
	 aHU6DWmI6dU29wDOegIaD8/YiMoJqBKzJ4lAr5Ionwqxl0R+u/95U93jXuudpSkplvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SLiyKQ/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8537C606A698;
	Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLiyKQ/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617801F0093B;
	Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973641;
	bh=wx6da51bNDvwUQ4xiGzULKixb2T2tbAy62Z9JOB2yU8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SLiyKQ/QYYjU7rXdYSfggZkO/PRJvScwLglEfHnJmSIvdNMLQaTzjIo4fpx9CjC3K
	 mki9MVgG2WB7xcy3vPqGx+5uKIsyJiqG7h21NiTn5AtK7ssJMCZIjfUIY/w8hZ15eK
	 116h7RCuW11u95xrBSZoPKxmn4gS1JrJaF8bpYRJv/jNwfjCAPKjdPBkQdjWA7sAH3
	 sqP9Iq1GQoFCpwhfILHFaTjsJX1BNRuPNF3JpaSWpcqSr7Axsg7Fxp73nXtHMOhAel
	 CV7junywhtgffrgKB+CqrJMINaquFZhmYBPEsoNmjHSE7pQ5VEbS+QLBVQh5RLWXFo
	 zWPEpUOKDVpBg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599A7380044D;
	Fri, 11 Dec 2026 07:20:41 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: log the inline-data inode before
 dropping
 its reference
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179697363989.4142832.15654395250273071586.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 07:20:39 +0000
References: <20261207071104.3790955-2-chao@kernel.org>
In-Reply-To: <20261207071104.3790955-2-chao@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, vulab@iscas.ac.cn, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon,  7 Dec 2026 07:11:05 +0000 you wrote:
> From: Wentao Liang <vulab@iscas.ac.cn>
> 
> gc_data_segment() calls iput() and then formats inode->i_ino into the
> error message.  If that was the last reference, the inode has been
> evicted and the inode number is read from freed memory.
> 
> Move the message ahead of iput() so it is emitted while the inode is
> still pinned.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: log the inline-data inode before dropping its reference
    https://git.kernel.org/jaegeuk/f2fs/c/898434385bb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


