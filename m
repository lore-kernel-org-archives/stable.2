Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510815;
	b=ZEnGhFIMyV2vR1MIvwdi4+NBNYRVyd22bBdZ/RaIhVzB34csLQuCZx90UDy3/806gg1f
	 a656+tf2emfhvyngwzmuafpyrT+jWGldDOzaDFBrG7PDphJx8m3kEi5Dg+2KxUj8r3LmF
	 rEhEEZqjaRbh2m/4ZPlWaIpqKPFbbC8ZdSwurXGBFAWBBY4wt+BZe0wOrPPofF6MWSBwn
	 6WElWLVMphcUxdjkB66xBewXuRlfz3yLGQtQ5kqlnEaQa1ZDnIwc53I2xkj4XnRf2QTTi
	 vrVJDz/Pu3mrCNVJyNJff96pg2XAJ2TSXlNUNDXO1XWzsjvRVlXGkM+iwxED64ggtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Br4otpQDQq9E1dTS4yZK+gQTCxl2M37lN462viuNr20=;
	b=J2cdAXytfojJWc2/qRJG27TRIj05sMTgMUR+kH0hRGL9U7eutU07Q0gN/697OUhaVvMB
	 Eb0zpHcSZisTEWXjSmoAEX/42a8IbrfXa+0mWRObaR13Cx0c1VSf5l3/OJFpbnEBvfmDk
	 Jg8ncUgJpG+Abdar9Awtp4N6ZV9cE5ftPnk01Y6QMvKuPXA/5aH5w9Ux5Ey9GKKTdj/XV
	 FTDrLjqQo7r/Sq4QEd3NiM9aJ4pEir7opjiM18Rj2UIyl7KmZuwCZ/YGesMhrRNlnieiw
	 33n2xLstIdqJzdDw0lIOxXukzABamT+VqX7tfra5+OqamMCBPA4KGJ/8apaxzC/3Lgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YATp2ZLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E777606A68B;
	Tue, 29 Dec 2026 02:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YATp2ZLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0ED81F000E7;
	Tue, 29 Dec 2026 02:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510814;
	bh=Br4otpQDQq9E1dTS4yZK+gQTCxl2M37lN462viuNr20=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YATp2ZLBVDiY8oYr7mJ0cdfBkISIVvxuAtzAIxter1f/a9lgtY8s4JV3IZ7xQWZc0
	 7ie2Ma4UtF0EPca6Apsbol/j0wH+RC9iC0bKRoTl9BmZMF2UowurmhClnvdAIkfDJb
	 R0zIwPAXkQOriNnK42Pypp6hX7x3KFuM2MrmUJ1SBMKU4JP0hbVQuuLyjvzgq7EfXJ
	 9t2XHIgUqdcY8rT1JAZC+9WCc/Kh5Z9n9RunVFxjMCRD0pQEWalaHESSAKU1vKgM+B
	 r1lSea8GSbmlJTTVyjReQaA/Paf270YxDLx90BgWQ/g46q/ataaG43zPLIalxTuFi1
	 mkC/WXDnlcXXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D11393106A;
	Tue, 29 Dec 2026 02:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: wwan: t7xx: fix FSM command leak in
 t7xx_fsm_append_cmd()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851081329.2124538.11172364755844118063.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:13 +0000
References: <20261218-t7xx-fsm-cmd-leak-v1-1-5e95454fe62b@compal.com>
In-Reply-To: <20261218-t7xx-fsm-cmd-leak-v1-1-5e95454fe62b@compal.com>
To: Jeff Chang <jeff_chang@compal.com>
Cc: chandrashekar.devegowda@intel.com, haijun.liu@mediatek.com,
 ricardo.martinez@linux.intel.com, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jinjian.song@fibocom.com, netdev@vger.kernel.org, yj_lee@compal.com,
 robert_yu@compal.com, JackBB_Wu@compal.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:41:48 +0800 you wrote:
> From: YJ Lee <yj_lee@compal.com>
> 
> Commit 4f619d518db9 ("net: wwan: t7xx: Fix FSM command timeout issue")
> added a kref to struct t7xx_fsm_command, but t7xx_fsm_append_cmd() takes
> one reference too many:
> 
> 	kref_init(&cmd->refcnt);		/* 1 */
> 	if (flag & FSM_CMD_FLAG_WAIT_FOR_COMPLETION) {
> 		init_completion(&cmd->done);
> 		kref_get(&cmd->refcnt);		/* waiter's reference */
> 	}
> 	kref_get(&cmd->refcnt);			/* FSM thread's reference */
> 
> [...]

Here is the summary with links:
  - [net] net: wwan: t7xx: fix FSM command leak in t7xx_fsm_append_cmd()
    https://git.kernel.org/netdev/net/c/442d9ea071fa

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


