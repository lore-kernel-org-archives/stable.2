Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636012;
	b=AvAQOWDG/rAhdRfwhWV/4sPXaxK98+6Scjai1rsbUkLsBynHfnaiSghR5NU5THWBBGjK
	 SDi+HKh+wdoCVgbEVobp2NvaZAMwN6Gj1hcztuCmmvUHqTGEBfTYnmb9xhCMbwtA4Jm7Y
	 HG1jYI5+xljLzalzQY6fkX5i3rXIdbhQ1hhU/mznjezwhU7bkA61Fu982kTWHYzJ2n/z9
	 nnbiLFbxfAGCR2KTrflt17BBYK7Hq+KsWxTqIf0HJUwrt95xKyfkvW0QybJt2H8UxnDav
	 g7Nhoe+a3+k7Cm0fZWUdjB1v533EdUW5tPh/yj3Cbeh0lKz2OjacWFj1j/ol42+ayeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=MrHuSPpvgxIe0bXmyJYluFwj7V2dUqTgxMN2XbliFJs=;
	b=4dtw+uyyYq9fC/x3pPG/kw4XJfWj/CyO15uGY9hN2/at226tSwpexF4D464AI+1kIXEr
	 YwSGDb9Wk6SpRJFEfP7ZVb/qGroKQJ/2B7kIunXVuPsD0bhfTE1IPkT3eosAiBh9v6Loo
	 oS7guxk28VZ9jdY4pmstf/Lx+V0GqE3cf7/o6WSDhIwjdZFEveTGCsbzFKTpwPsLkYCVb
	 +M5n8bSvqnB0vYg02jEAXTbSz3QLNZJBTffHa1cNV1Xpf2g5Tp/ojboYqENYhZ5U/hc33
	 2USZghcPaxN02j0rU7/M/sSnFz7QmuhdnUmZ4jjkqP4oyH+zdGYbXTOH/Gbppvavqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwclv5t2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58BE606A693;
	Fri, 18 Dec 2026 23:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwclv5t2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7982B1F000DA;
	Fri, 18 Dec 2026 23:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636012;
	bh=MrHuSPpvgxIe0bXmyJYluFwj7V2dUqTgxMN2XbliFJs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Fwclv5t2yBP7/FPwhZJKp860kwgV3cG1q5DXd2bmoMUfFsTYpitM66DujFsWODdtF
	 xLWwRaKPyNAVlqsj10wK93Dd2q0rk/MJKcg+inPGJoA2yDwn9AeEhE+AqpHglrUELj
	 9TFK8ZWmCidpfJrBZNo0JCggK70M0efnxNTs9n53FyeyjSBeekrJxlnASjtWzBg+fY
	 zULnlvRFVXAvgJaXIeQEv5FOkcfUtCCwnz3HmThZ+zhXBoMUYGrSUmLAqNDjfNPmbN
	 rVfK9rXtLD1F3tPlFqBT7syRmOggOXlRvJG5PFv9gfqxpBZe3q+OaCGsdZOsbNvGE5
	 1bMFeD9FvaJug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB3E392ED76;
	Fri, 18 Dec 2026 23:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: taprio: drain RCU callbacks before unload
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763601099.2024598.12129144741676014585.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:10 +0000
References: <20261213075716.3033587-1-foresthhys@163.com>
In-Reply-To: <20261213075716.3033587-1-foresthhys@163.com>
To: Forest Huang <foresthhys@163.com>
Cc: vinicius.gomes@intel.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 15:57:16 +0800 you wrote:
> net/sched: taprio: drain RCU callbacks before unload
> 
> taprio_free_sched_cb() runs from module text and is queued with
> call_rcu() when schedules are replaced and when the qdisc is destroyed.
> The qdisc core drops the module reference immediately after
> taprio_destroy(), before those callbacks execute.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: taprio: drain RCU callbacks before unload
    https://git.kernel.org/netdev/net-next/c/96f15b717f08

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


