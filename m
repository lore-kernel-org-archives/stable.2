Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027022;
	b=yjVJzscWXRVEbvn1AL/1P+f8bbt9tYwtn8T5f9TrLxe15aL5ZtmkdSbGuw1UhsMAoW8n
	 JhGetRLtUOzdD6xy2cT//6eoaRA+0jOJ0UnR7Ln6M8SwdKDgp3WgHwDzBxpGbnCzeEtm6
	 1wEmOZQWqhVCUtPbn3LWR9QcqCV4gIHo2uI2uld1zXSquakoPVyiHFcsEIKWFWWkwYNw6
	 cmWXuWyDgBLlVBQDo9fsmGd320la9NaPrYqsJbV8wNugs1zsroB0gYA1IiRmRHUNFKwEq
	 /qOJjK70uMg/vhnEx3q5mVYIeQFaXZf3c9Kb3ijmKK3DZ/SvA+cJRcPlv+WlQqPqSlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027022;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Ds8e5fiZlUlDIBGLNjrJ5sKSA6YkGeteOsT008OLfbQ=;
	b=y7VolmG2HhtLSxxy1kVIQU9OXhwbU5UEWvHovMA2RrHgPLvgzwl+v0tdo3JGQmJ3yo4F
	 qh743rCucShs4RZlBwWJnxQdl32GMqmdtiMZYJOkf0+bxS+9KZa7YfhkWQr6BevDruZKP
	 tiVsyYW2KSS9hV9yjFdLwJzuhhoY2DaoVg9MeciSsoHxmpLN3DnKtc+wQ2BcRGQFjFEes
	 vKNGPpGHx3THQ0pkfBNmo7oDzR+sMGmIhetxoetwy8iPM41giB92InTomydh58XJ/jHdH
	 ghp8hhU9V+iBho7yQiaehqRAPZR76RBltRM0cvHHDyJOIlfy7+MicKxaMre84XgLpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsQTwGcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D6606A334;
	Fri, 11 Dec 2026 22:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsQTwGcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698E91F01566;
	Fri, 11 Dec 2026 22:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027022;
	bh=Ds8e5fiZlUlDIBGLNjrJ5sKSA6YkGeteOsT008OLfbQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YsQTwGcZtvD6KBVWlT2zK0+ZIpsYE+pA6nioNUIiyCniaWRji1Jn0ppXdU7uT0U8F
	 kyTYlbalm6DD0fHDkOftk5AODEP+po+leybaSjuKkcN3IcAkX6zAulWx60DwAkzSlz
	 5AH9LdTqgNe6eIBXCQKQP2Le4Y/sDVkWLWmvwXgVdbuPsyvJgXfk0XbIaiMXKsxLP/
	 yf4sGl4LH8SBPP4oziqadpFLJSL0M16QNtVAyFxMRLN1KRlSRzI5ILPsv9xjv3mXBo
	 utYYgvPpJYRDNsGGrBOQeLUdp66yBxqL6CV/DI7H6TAr1g1y7MsGejoVD1f8HG0NLX
	 xSSqf4eXvAI3Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59DD83808236;
	Fri, 11 Dec 2026 22:10:22 +0000 (UTC)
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
Subject: Re: [PATCH net v5] eth: bnxt: split TX buffers that don't fit in a
 single
 BD
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702702091.976783.11335879600770936107.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:20 +0000
References: <20261208054141.95947-1-narcisav.kernel@gmail.com>
In-Reply-To: <20261208054141.95947-1-narcisav.kernel@gmail.com>
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: michael.chan@broadcom.com, pavan.chebbi@broadcom.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, lixiaoyan@google.com, sdf@fomichev.me,
 joe@dama.to, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 21:41:41 -0800 you wrote:
> The TX BD length field is 16 bits wide. Since BIG TCP raised
> tso_max_size to GSO_MAX_SIZE, skbs can exceed 64KB.
> A single frag can be 64KB or larger, e.g. with MSG_ZEROCOPY from a huge
> page or in the case of a frag filling a whole 64KB page on arm64.
> 
> The driver silently truncates the length of these oversized buffers.
> For example, a 65536 byte frag becomes a zero length BD, so the NIC sends
> malformed LSO packets or stalls the TX queue.
> 
> [...]

Here is the summary with links:
  - [net,v5] eth: bnxt: split TX buffers that don't fit in a single BD
    https://git.kernel.org/netdev/net-next/c/f696c58d426e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


