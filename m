Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793639;
	b=jeE9D0IeDOs34KpWb/iNsxdtqmbY8b84osYvxQjzekQiZkeNTmMK1KAM30tz8TBfMNUw
	 3clkYE7PUqMkhTmyjidfNuLmYNU4b9/WQiK8jezUB4oSnWKABIOhMUL3Bql1JyKhzTvIu
	 +plajJ/jdBrmsaJu0c9HYL97/jl+/E/VtIs4tRBeUu2U08rJ+gHVvxMw1d7cYcn5gI2O6
	 MGzWTuDuuW9rbcs3C0f/a0d/zl2GQNpK2Byb5W21rfuR/pviPqmXPoV9/0md4b+i6xNgU
	 Dx6OeA6bRpbLx6uWyTDeXiPekiLpd7VG0NDxrH8GPwDG08dLOJddBKiRXlm3EKModaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793639;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LuUjExyEgxCrzLCdwVu+h3ALpLCfhho5wKraIFXLnFc=;
	b=t6xkCgFfz9RzRB5m29/YjBxbcr0mkTPvEkLCZLRTivl9OemJWK7oHxzpI83pR8Ohxqcw
	 0twWTO2Uws/QBCHCDGujsiJ1Ru7kecd9xvGvLf9OSWjOpgR9u6f7Lzsrxt0zI/RbvN/6G
	 pIqr8q6LnE0gqYiVvJf4xQoRpMTrvqjjzmF1QWoxdAXtYwYPn63PnpcE7TeDe+YxiJ2sn
	 YConPLkiUTLrgR7KUnclHYA1xGlaEQgoiSOddUm8K8RF9neir5SoU6IvTem8m34mIJJMM
	 aSVkrNPuGFhn/tMKEoLDAsk29Q41dfDYLnbjf/0F4//xBEmcCAPXM3wn87J5ZOdyrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU+mgHua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ED3606A684;
	Wed,  9 Dec 2026 05:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU+mgHua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED631F0092B;
	Wed,  9 Dec 2026 05:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793638;
	bh=LuUjExyEgxCrzLCdwVu+h3ALpLCfhho5wKraIFXLnFc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZU+mgHuapO914eNoCdWfKUsg766oA3W8WHyb83g1r4Z0dxl7DTDhqQjKytbQWciXG
	 Ilq12u/++HopjWs6eeBV8li1Tw9FALd2geDbzLf9IlR0fABqEHpGA2SmRR4D0m0kFV
	 0UOYdDxxFHiH3vSkhA0RcNUv5meDTS2CfeUfFonPFe9fVxYjNkFPS1y0o2Cs7luiA8
	 YljB4uxY2CUvVAiw+Ra8XgGw1okg+vPPbq+cJnJjXcx61LN/p491RKw1ax7oCx7/7y
	 L5xD4Ri0US11r5kd0wjgusCiIk0VvMRdxNQpEmxCBu5AAEBBM2tCuC4ckeUZOwArux
	 +pf49fwTyLPHQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CDA3808236;
	Wed,  9 Dec 2026 05:20:38 +0000 (UTC)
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
Subject: Re: [PATCH] net/sched: act_police: fix false drops of pps-only
 policers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363739.1636849.15180100798276402366.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:37 +0000
References: <20261201061300.3321513-1-faicker.mo@gmail.com>
In-Reply-To: <20261201061300.3321513-1-faicker.mo@gmail.com>
To: faicker mo <faicker.mo@gmail.com>
Cc: stable@vger.kernel.org, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, louis.peens@netronome.com,
 baowen.zheng@corigine.com, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 14:12:23 +0800 you wrote:
> From: Faicker Mo <faicker.mo@gmail.com>
> 
> tcf_police_act() reads the clock before taking tcfp_lock. Meanwhile
> another CPU may update tcfp_t_c to a later time, making
> now - tcfp_t_c negative.
> 
> With a byte rate, toks gets tcfp_toks added and is usually absorbed. A
> pps-only policer has no byte rate, so the negative toks fails the
> (toks | ptoks | ppstoks) >= 0 check and the packet is dropped even
> if the pps bucket is full.
> 
> [...]

Here is the summary with links:
  - net/sched: act_police: fix false drops of pps-only policers
    https://git.kernel.org/netdev/net-next/c/2e87ffe14d9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


