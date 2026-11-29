Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975210;
	b=4MM44ZLYoPqxJlcr6ZNLRA6g0oq21LVg85aDwBCfE7EUCbe0WgoGx8TLHd6mPwbR23D/
	 C6PZZQ+b+Dxad45RlSBBHrwgESEqv8KiJt0qQ5NsSwqdyUFOWHxV/aYrWLvUmP1tJ/ouZ
	 ChgZfhoXAl86+x4iWhoJii3DE22K/+uR6juRNYV9+zvrUa6Lp7o9qdacox69iS/X9xDox
	 vfhNQSfsjSDOXloi/EZOXuokkCycEfo9/VvKHRZ9vDUmnTXr+/+EzamPOFBTkGkNowoOS
	 KT1Tzm6AW5c73yA1U0ZvxSSUEDiPYcYz8/ylLXM2yXazzXBjwAI4KWbOE6BtWyQZVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xSxlcVA8/f8uFV58KeR25ArT6/tqX/wjQC8KqV/CmHI=;
	b=ut+2gzx/6idKnFsxMX6E3ZTrOkzS+VE8yI6abKL7ZfqJaWVlB7tYqEPaf3j513KBcIQb
	 JAnuk37WfmABQDXb4JWAKFk2cPaurYYoQoL1c76UxUH8L0US4fnMS0q9BWHHrO7CWa3lR
	 PzGPT/+rbHYipHdNoig5FMQyBNihjLNYUGLFB0oHZcOhmhBVsxbpCdwpPz/pi9zCcvfc5
	 ASHoSCxvZi4y9JIdB3mKFh0AqGCQqhLo98g58tGWsk0HQhOMk87zh4taAlLvsYpnaVWiR
	 A9mIWf6/0fMxU2sZzzqqaH35MEhO4XTIHg8KUzdp5f26EN3rQHp/bplZhjBsQqG59pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmF44aEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17CA606A6B3;
	Sun, 29 Nov 2026 18:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmF44aEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCD0E1F00930;
	Sun, 29 Nov 2026 18:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975209;
	bh=xSxlcVA8/f8uFV58KeR25ArT6/tqX/wjQC8KqV/CmHI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZmF44aEw3Iyr9Gi2PZ4RzqYpdbLlLq6QMdnlTPFC/kkb/yJBUt3TzrWzRLOeWj69w
	 F1gnbXKo0Yw24lLV0Cn1BNMTIv2pImh3CQdNCz4GFDBYcB0Sz0+g2OX6yndGHDhbu+
	 CePWIgTkSy+FIIUcxmhDg2ZzpqiT2VSISydTu9mtbxUU4X7PzuEoqEG58P0V5obNKF
	 +wC+Wo3apzdaXtfWmfLfR4a5TaZlvFW+UatKqbWrQKYxgMVij8WbnwN4yIdVQhXLhC
	 SpZpfn13DXEMMtRQQAs2gXY8e19Q1Nt30loiw8iuxWPtL8We3m0r1ufUC0a3E/niXx
	 dwApHUJ6a+r3Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEB48392E9E2;
	Sun, 29 Nov 2026 18:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: openvswitch: make transport checksums
 writable
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597520849.2381430.14724150905870343601.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 18:00:08 +0000
References: <20261120191115.39932-1-kylebot@openai.com>
In-Reply-To: <20261120191115.39932-1-kylebot@openai.com>
To: Kyle Zeng <kylebot@openai.com>
Cc: dev@openvswitch.org, netdev@vger.kernel.org, aconole@redhat.com,
 echaudro@redhat.com, i.maximets@ovn.org, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 20 Nov 2026 11:11:15 -0800 you wrote:
> OVS can still rewrite an IP address after transport-header extraction
> fails. The checksum helpers check skb->len, which includes non-linear
> data, before directly accessing the L4 checksum. If the transport header
> was not pulled into the linear head, the checksum update can read or
> write beyond it.
> 
> Call skb_ensure_writable() before IPv4 TCP/UDP and IPv6 TCP/UDP/ICMPv6
> checksum updates. Save the original addresses and reload header pointers,
> since even a failed pull can move the skb head.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: openvswitch: make transport checksums writable
    https://git.kernel.org/netdev/net/c/a428e36d7c61

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


