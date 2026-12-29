Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579814;
	b=UadDEjMCoXtbY50uAsCEMzQv3S6c0RQ5rqpgvfQdBJ3NU3Jzhoz1kJ3k4fSoobQ6S7Eg
	 t/bHpmiqkX7FVvVGwIVhJkL2yc4PEXiP6B+WbVaxGmVdN0AWe6PUkVW70gnH1uQnIMCE5
	 RfrNLMmOcNzXGPrdcEMNj8ln0e8iPbkQZswz/eGZn/MX6ki4NQQLFBANCp6hMD6YLbFY5
	 QXLG5pS+v4hVaDrz1X7GMVQCROax/Farv7gVCCftnNlV+LJxILaCC+taS/JuBCUSvz56j
	 N0cZJdZyv5pbrnlXhabVx1mcfwqNgt1PDSZWYxdjE3CFAIeZCRrwh2E3MxBkEZEJz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579814;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jL8vTYEO/1tScGT5mL7bdPqnkKf614M4FnCZRzvio9Q=;
	b=fiYbLU+oAf+KYxAL1DqSJCTYfjztQTI69hLmZK5ASowJP2sBXcfbW4E365XDpDHlFGt3
	 5TjIUumKaVG01ToM8HcY+z7fsfrN5Poq0vSzy5zfOmFMpZWglqWe4H6Tw/eDDyG89zjKV
	 5wgFt/vZzZadJwYaNLJyGpG1dsWDn2XHRogpvzvtbQmg6tfNSo8d42hNRaxlC8ElbAiIA
	 37JiZPS31736jRwLOiEwfxXgYAxfBVmWM8+0G4c86L5fUYsb12pUPG5Yzh5BCPkGK+5mI
	 Auxxw49OlkVmNFoTft+FUV/GbYGwIMw5LUbuMHBiEERu+byduH7D2DyLlPkCAxUPMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzpMz8RO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50918606A68D;
	Tue, 29 Dec 2026 21:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzpMz8RO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25191F000DA;
	Tue, 29 Dec 2026 21:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798579813;
	bh=jL8vTYEO/1tScGT5mL7bdPqnkKf614M4FnCZRzvio9Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XzpMz8ROa3K7ypJ35k1eMNlvYh434V0C74Z4rFc0kBAv7m4aQ0qThXe+/uDKmDLKw
	 XppR44EMnY6+DP1j7zslMYA5MBO9d2AuzRxQnxDDnpIPQYB8t/3resc26ljegOvrb+
	 bwMXohkFkFUuHhzcoC80fzbWtvu6bMGwXfyHws/zZZ0Vp030vmILtQPYoCcP3+fCQ0
	 MsFR95hsAmsjvHFUqBCkahO+kDBeObvmkzFMEW1pkLWP4xme41jbR2QIyKc6ylu2Gd
	 a+VBI4qczDHoExSJwimEMxTQX7QzDPsFASH3GEMBCYfMgq2RWbSr+9x8tlCHOgl682
	 uJ8n14hSabyhw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6D0B380820F;
	Tue, 29 Dec 2026 21:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: wwan: t7xx: Serialize FSM notifier callbacks
 with
 unregistration
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179857981228.3068366.13063531558431931955.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 21:30:12 +0000
References: <20261219015834.255461-1-guomin16600@163.com>
In-Reply-To: <20261219015834.255461-1-guomin16600@163.com>
To: XinCheng Wang <guomin16600@163.com>
Cc: chandrashekar.devegowda@intel.com, loic.poulain@oss.qualcomm.com,
 ryazanov.s.a@gmail.com, haijun.liu@mediatek.com,
 ricardo.martinez@linux.intel.com, johannes@sipsolutions.net,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org, byu@xidian.edu.cn,
 23159100078@stu.xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 19 Dec 2026 09:58:34 +0800 you wrote:
> fsm_state_notify() drops notifier_lock before invoking a callback.
> This allows another thread to unregister the current notifier while
> the callback runs. When the list walk resumes, it can follow the
> next pointer poisoned by list_del().
> 
> QEMU Q35 fuzzing triggered this fault during modem shutdown. If the
> wait for FSM_CMD_PRE_STOP times out, t7xx_md_exit() proceeds to
> t7xx_ccmni_exit(), which unregisters the CCMNI notifier while the
> FSM thread may still be running its callback.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: wwan: t7xx: Serialize FSM notifier callbacks with unregistration
    https://git.kernel.org/netdev/net/c/811201f08a69

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


