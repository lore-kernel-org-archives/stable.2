Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340019;
	b=B0ik2662jX3GZJnKsBXsWLMTgtz8+PbfTdJlVNSb/KviZbE7dQK5Gp84t/Rqkr5oiX/M
	 Omrq0s64ly+oPqwenHwVnq0d8DBhhO6qztNNnHBl03cnUBdJsjQPjIOe2i1YTQxrSOPUs
	 ilJWeAAjW4zdl3AUwzQUMY3VPiiOJilQwOvGX+QEURePMJiKO6BsLOtpQ/5THlMv3AAoz
	 IuP6obi6l1v5U+oUJzRtRC6mYGETONgDKeE7Q+3UyzvpH3fjYPRBGbmp/fIhulRr/UHei
	 1q10rvPn+6EuJzNnBVRAnIbqaQtF2sZAZDtNRhY/j/h94R19yrbOvObUHCUi4q4Jrvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340019;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vEJlyONQlHnab46VfCVj/qRYoHco2aOy8oshpEtYxRw=;
	b=dffb5mJh8yKSlPrnfkGdZy8P8C5F9XZVYfnPk54wr1D028Smq9W0UVUa29DxIr/+TNbZ
	 n2H6BkymnQT5HmHuI9hLvHrXGOVgz2hg6ZF0acZtti+Bm72wCpWfS6bj9VfNT5BttD7Ae
	 MkKvwTEV5YrGipvMobSZx93v1OWFN739K0SOAbHPYq7fwGnHY5jPZlsoOhxuLbXdizYXZ
	 1UEgd5ZzAn6uwQJKMjzWPvQhbajfmQWQ1APZimdi1IDrwDCoEFLEJpLCyUsFnd5JeyYdU
	 F438IbxBnOWTZYGXTUqoJeACmDz+VzNKfjmr1dalng45GEv/qxsVVANZocqoKOzv0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZezDsRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEBF606A33F;
	Thu,  3 Dec 2026 23:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZezDsRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255E51F000C2;
	Thu,  3 Dec 2026 23:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340019;
	bh=vEJlyONQlHnab46VfCVj/qRYoHco2aOy8oshpEtYxRw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JZezDsRe+f8bLFzBsbor4y4b9mWMNq3LNSdmMDtIBl67oVuOA2HXSRcSiLz3yI0nN
	 UfBOB1HneABAKy4XCUp51O5X/tPgjEpZAITL5lVBQ7+BshFPx3uD6ZCYaXlzZbUIDf
	 zVVw5pWiQbFOYC6nQS2X+VQgGHOwEL+V07kkqLCi43cVID+/08r9fWg3qa7g7u/aBE
	 0Ep+AeRh+VvHyn/rzIhp7XtSdY35cWlD7vW6ya0P480Vaf5fT7mqPoYo/crQiCH4rV
	 ST3hXd1/lP9Qw0oq7z/kHpKRBz5uRfSAplNz+oX7RzBCnrN0MIIBdscXBXp/6eukk3
	 Ftr7tQmNwyMZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9D9391B141;
	Thu,  3 Dec 2026 23:20:19 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't BUG_ON an inconsistent node ino in
 roll-forward recovery
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179634001764.710291.15289984427002844285.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 23:20:17 +0000
References: <20261125073956.2927907-1-zhanxusheng1024@gmail.com>
In-Reply-To: <20261125073956.2927907-1-zhanxusheng1024@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, yangguikun19@qq.com,
 zhanxusheng@xiaomi.com, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Wed, 25 Nov 2026 15:39:56 +0800 you wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> do_recover_data() asserts that the ino in the NAT entry of the node it
> recovers into matches the ino in the footer of the fsynced node block.
> Both are read from disk and nothing checks one against the other
> before, so mounting an image with a wrong ino in that NAT entry hits
> the f2fs_bug_on(): a kernel BUG with CONFIG_F2FS_CHECK_FS, and without
> it a warning, after which the NAT ino is written into the footer of the
> recovered node.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: don't BUG_ON an inconsistent node ino in roll-forward recovery
    https://git.kernel.org/jaegeuk/f2fs/c/0e1c368a033f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


