Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017008;
	b=q+n9+6TfPd/bz1/bm8izO52Z87c0G8q0HEY8FAEkJFku4Pu1vuP1xIkk7Z8GqboflKeY
	 5ynjLlNrWsfG5pmkWAbkyVRa859yECMldO6tPfFpyWU943NVjJTxtPaopmtGy1dAtHFE5
	 yBNBKWHE6sTUP0MVHjQLzN+iJpdYwfXCQUoIYzVSXzHU2txtYdRk7SsN16esYnxxs8GZE
	 5cy20BvZSyvkpxmF4My1Jr6EoElx7SkiUzY332vg8D7yHk5qWucDVSCdqUxEqpbC/jlPf
	 xBEHU2ZIwSEaZGMSEkMltTCzRVXwlWanrEoRvCcrXpl8SlbtS8WYT15XWpLJRXq4n8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=i7Tp45DsYPhRQ5QxONG168NSojXVZP0r5gkJgehTO7o=;
	b=e2IFZqfWMNLjledJ1oNLb/qP683TGGXkPSSQ87YuGG4CU8C6TvQ8+d1my4BNKvCtDMfR
	 RYqSQzCFcjCP36adzmI0IZKFMmBD3T0MfTOKVIa4A7CfvsIumAQ93mJAu3khAvfk10NGX
	 cLIyQiaPtgG1zHfS4rVnw8Jz54qcZyj66izzMOTTV1hiDOovwzXTL4s/RjZV4at8PRCS1
	 xXWxe8QneqIPuAArJXhocWpBsyZvWvsZeI7O/VglRBsyWAu5qLviHN0aVX1axTAUP8DPK
	 WRrte6g7PZ5rbhHMLiWy4d+4oBLRqOwwL05YBoaDsQxIJIcg0OcXtt0tdm3oBsFakeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8oep4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF94606A681;
	Wed, 23 Dec 2026 09:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8oep4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B581F000DD;
	Wed, 23 Dec 2026 09:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798017007;
	bh=i7Tp45DsYPhRQ5QxONG168NSojXVZP0r5gkJgehTO7o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jf8oep4AawcZsPwIFY9hrsJU7v28NrUiLdCph1NAnhI5MS7l5Gc9gHNSEsXLxfKU3
	 5TjlNcY869Hb39gWl/TVcig3iFX8nqzNRvANRjE84ANO0InvVrQ/0MiwExpp9ccL5l
	 NKIhpZzKQDA8tf+W7KNpXSmqApA0EZPYSogoXH4DcHHjgrvmfI32dJxju8t68kw4hK
	 u9oOkP7tQPM7crBw6eDU6qJmyvVTQqmXD/1d3fkn32Y6ZhOZq2K4k3+Cv03I0YL/XA
	 zd+ZI6lrGr+3H5gc9sya6lqYqUBtnFXOHdALpqJzbjgyx90rmRYdPBtqAFpNbFpDIa
	 cGU7KVwM0tG5w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBCE3808236;
	Wed, 23 Dec 2026 09:10:07 +0000 (UTC)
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
Subject: Re: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too
 big
 checks
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179801700651.1594347.11432746502906400769.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 09:10:06 +0000
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
In-Reply-To: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This series was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Tue, 15 Dec 2026 20:42:55 +0700 you wrote:
> When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
> checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
> such as vxlan passes its own socket as sk, while a frame it forwards has
> no skb->sk:
> 
>   Oops: general protection fault, probably for non-canonical address
>   0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>   RIP: 0010:xfrm_local_error+0x92/0x190
>   Call Trace:
>    <IRQ>
>    xfrm6_output+0x599/0xae0
>    udp_tunnel6_xmit_skb+0x713/0xd90
>    vxlan_xmit_one+0x1ebc/0x3490
>    vxlan_xmit+0x1369/0x6540
>    dev_hard_start_xmit+0xe3/0x5b0
>    __dev_queue_xmit+0x18e7/0x3550
>    ip6_output+0x360/0xec0
>    ip6_forward+0x1573/0x35c0
> 
> [...]

Here is the summary with links:
  - [v4,1/2] xfrm: use the frame's own socket in the too big checks
    https://git.kernel.org/klassert/ipsec/c/455207216aba
  - [v4,2/2] selftests: net: add vxlan over xfrm tunnel MTU exceeded test
    https://git.kernel.org/klassert/ipsec/c/e17f3082156d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


