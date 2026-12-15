Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295214;
	b=BlpQSxpDmhIg8d3lFG0fz33XX1C9ktGhg3xIyB0Ts06XY0tBrkxFpVNtwTrhlbinLf9O
	 QuhBcV5r1s2lf/3JnK6avDj8YymgIHTlu0QMb796GTT71BQTLLFt1WCZMpu0N3yFPZPK0
	 J6UOzqx6FRA09Ms7WYp2H2VBrcJ9fVE/Ltk0upZRVrDEVE1BEHHEvh7QwNrkT6XV9+D93
	 HtIrIKHnqZXAQ5So+4GItl/cEMdLvnL2EszsgF5TOJLXL5ZHDbMH9+bXy6Zd/5kTHrK8F
	 hSPh8IkbPF4zrqCbmWit1n2C38r8CU0FTgLYASDJvCzpuMPucdwvpB3VYf4NLlKA/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295214;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xPMl5wpypbJssY5C4AIF26JdvswetdI2f43gY9iaFAA=;
	b=BUtNSVRTLF4p32fEJzu4nAbyJHFAhOT8Y08WV0CTill1HLia0SOOrP6fFm1+XyKsIdWE
	 cVF4qgHK1Qse7KNcvfPCtTFpoRT3n9Awb1MbrjphIVOjHK5gwqenEE4KTPbsLBRpTAmFO
	 ZcEykIZykdbuxmNgVglJwyfCkGablipEJTy021WK/adtAduS/mC3CTnnwyZOgyJk507nM
	 j5XYuddhDi408i55zOK6RdcH3XhuT7ZGlwPLyDRR83b4N+1LGcuM8x6/Zl0FY/DCBslcc
	 WqYVcvjvNTrgZTeuEUB8X7F17FaSECbbWL2c5YNe7At1uqBApysBplGhJWIqUV00d9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMB6y9kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE56A606A326;
	Tue, 15 Dec 2026 00:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMB6y9kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17A61F01564;
	Tue, 15 Dec 2026 00:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295214;
	bh=xPMl5wpypbJssY5C4AIF26JdvswetdI2f43gY9iaFAA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BMB6y9kxinINDQjs1AQjiiinOF978bUFoMePX99r1tiBQ+wXlwUW+AsgtRlWTcsD0
	 SnUVjg8YX6pNbRxP+vAhPsKRzLXTQInuZJdsEIlxPzQaKxSBsTMtKNuLVzbxOiXhXF
	 4ReJ/hYYnyGMW7XUbWJMZdkol5QSPG+ST1uVdiNdRfB0S6bBepuweYlGjjMt/hvC4F
	 P7ofvqCkGbLuXehlHnm4sQcGFG+ZOg1FdUk+vA5oNdKhSP4I9M15RxbzY/+xQXf2oi
	 NMIngP3/+VhjXTzK0OGOJ2euYJ1Cu41JoAschNOsH02a5IxPrOmetK6RAN/8bCzLyE
	 96dwb89c5v8qQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C933805DAD;
	Tue, 15 Dec 2026 00:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net] pktgen: set t->net before publishing the proc entry
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729521315.3760603.5718311071977483732.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:13 +0000
References: <B985763C-143A-436C-8898-B0C25DD7E32B@stu.pku.edu.cn>
In-Reply-To: <B985763C-143A-436C-8898-B0C25DD7E32B@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 horms@kernel.org, nicoyip.dev@gmail.com, marsy12010123@gmail.com,
 paulmck@kernel.org, rdunlap@infradead.org, alice.kernel@fastmail.im,
 amwang@redhat.com, ebiederm@xmission.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 8 Dec 2026 03:02:56 +0800 you wrote:
> pktgen_create_thread() creates /proc/net/pktgen/kpktgend_<cpu> with
> proc_create_data() and stores t->net = pn only after that call returns.
> In between the entry is already live: a write of "add_device <if>" that
> arrives then reaches pktgen_add_device(), which passes the still-NULL
> t->net to __pktgen_NN_threads(), and the first list_for_each_entry()
> there reads address 0x10:
> 
> [...]

Here is the summary with links:
  - [net] pktgen: set t->net before publishing the proc entry
    https://git.kernel.org/netdev/net-next/c/7760bf165737

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


