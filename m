Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978606;
	b=ln7UewVXxIwwEJZlDv4SJ0qN9XFr2hJHgq9Y51vXGXadmZxdECrSNSJRtbKCr4VyEOkH
	 +2LTYEwUoIcDhOiIFxMuQMOGiQn9nr4nDYTvWxcOWblYN1d2aGxqdIHpjs41TJZW4jYMo
	 UQYPZNvZ1ulbgSKJgWy/CF09AOJzjUX+tN0/bo0JQobeQInZFLSn+tRYXBxZSytLCOVxz
	 EgFj3q43DgthUZOul75iFJQp7hby8Iu2k7eOdrvTL0zhMqXA8IB2RYtY+ZZH+K6xe8+n5
	 pVcAELAVaPDrPYi1Zxlb5F2Fyft45jAanuf6eN9sWRvc4v3zG/LbD23fR8UTSLU/ddQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=G7QDxDGJSjuY1SOFfwzaz8gUTnvomIch3Xed+PbCIN4=;
	b=uM30RZ8RO/0UX17NE2mof+VfAwvmI1SzvpMSJsgnp7RHZKmH56w7Cj9rEoURKnPIEy3E
	 XMYaqm050elhEVMhgmACAIOLgSFw1FOfg4rxickIq5U4839CHRpUvSQCRsyijvPOZo/oZ
	 FC3SzAQYfqdnH/knKPo6fBtMiXu4+N6C4dBSgF24UYinMNOmPENSFPwTx6lqhc6oWRN/E
	 N5kzsQ7OQDhvz7dV3VLSxMfyIA4sLGCjN0hx16ZPKCUtuTuAZwDZhG9nSnkafNDMq0rx2
	 GUk5rsqpVUsBf99oD89V1LGI8NSD5quvW02OLUm+30OePTp9Uxv69zq9/D9kwdb0JIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHGegSne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E060606A334;
	Tue, 22 Dec 2026 22:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHGegSne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E401F000DA;
	Tue, 22 Dec 2026 22:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978605;
	bh=G7QDxDGJSjuY1SOFfwzaz8gUTnvomIch3Xed+PbCIN4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cHGegSnebKExqGxW0WRoxVU2Dd4gg3kYt04YmavEt+coYzZ+wgyspngkvZZRzOJUk
	 wHrfq1h+rg2PZ63MSSRnxYfWu1Cv7FeI4DwnKksFFEEFyZjZ4xlGk/4lsLJi6dNrS7
	 eOdc+ocE5+xRAv+6DtrPFfRz+AlIq248c/Z9RJ0aDNzhWF8ozrk6nOnNYdMZgo5Z2s
	 sZOEa5dXaJf9+j4SYYTiK1OeZ+qPrDjA0SU8g5cBsuhYW1id8bD7tRUNckP7yoQhYr
	 rMpD32kTl47YEaRuVOO8qLMExW1tgpumKAQuwMbnhEMTlHBMx+rrVk7lBwCacyUnjt
	 oDfIBmvFJSZoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB903808236;
	Tue, 22 Dec 2026 22:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the
 per-CPU lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797860425.1319001.13221610550179095731.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:30:04 +0000
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
In-Reply-To: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bigeasy@linutronix.de, clrkwllms@kernel.org,
 rostedt@goodmis.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
 victor@mojatatu.com, sashiko-bot@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 12:33:14 -0500 you wrote:
> This is a followup of commit 975b5b067f52 ("ipv6: sr: restore network
> header before routing and forwarding") as reported by Sashiko. That change
> fixed the negative L2 length that could reach sch_fragment(); this patch
> addresses a separate pre-existing bug in the same fragment path.
> 
> The issue:
> sch_fragment() stores the per-packet fragment state in one per-CPU
> sch_frag_data and protects it with a per-CPU local_lock_nested_bh() held
> across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
> calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirred
> redirect and can re-enter TC egress on the same CPU:
> 
> [...]

Here is the summary with links:
  - [net,v3] net/sched: sch_frag: keep the fragment state off the per-CPU lock
    https://git.kernel.org/netdev/net/c/11329569f37b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


