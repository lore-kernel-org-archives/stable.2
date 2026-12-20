Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778208;
	b=sFquTozyycmjPA+nF8gVGb+3y5fIkA+g9ig+t6nuMthMox1hCnX36HW5cE/R/r0iig3A
	 29Ymws9B1cihUr4mPKxPAgNrr2y+Cs4mu/vmKEQowFkOavutSAsxSNOeAKvv0of0WOuyZ
	 qC9KKV5Wdd4yrhYfGXmz103nsBb8AeqkB8lJnYYeQjPwJIfU8HhjMpy5ALVBI68O3sb8V
	 XSAp21yjfmg9SnmYU8g23sFtl4gqYEmv/1j96v5ydITlJGgeJravA+u1hg0AUIbSgOsVo
	 xpFiC9WKc4y0Ur8rdFXCFsW2WbWHCDFSZr62FFIuiKbeAONYn956qpZFdGCTnyw8mEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=tXoH4+84o7zgOVZf5apHspv2JuFvHPLDLuJnI54PHAU=;
	b=au/YQkM3mXLR/UDkGfOTy8hwlQlnD6R1A58N503RHBY2ctLYzu62jeFRB7BqredgZWET
	 8POqLW659RlwMbCKmiOB6LOtlBa2/dADMuZVMIj1i4Gnqj8zwnE+yPF0EiozKOR5up/Fb
	 YCbYzQHy+cIsA6AEYRnsBva6wK6PCyzNz9psfk8aGTxXtcaMZAjAsLtRc5h0Y4jQfMkYT
	 wDTcunAvRLdmxYHRBIu9JThqBXCRtxaJ86ZJYigrGCe9esyslMzTIdKTTdxh6ltzaU9zG
	 o2DtYv3dqsoueH45C3PQAPn7TprOpDSQhnnQ6BbYAee3bkIjT4GGCegWXk+E+uoWbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+nlMt6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ADE606A31A;
	Sun, 20 Dec 2026 14:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+nlMt6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78AB1F000D9;
	Sun, 20 Dec 2026 14:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778207;
	bh=tXoH4+84o7zgOVZf5apHspv2JuFvHPLDLuJnI54PHAU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=W+nlMt6dptjgm/WsppIjXFcD/gPQ1zoc1zpyJw6qC823/HIShIvQcsjtFXxHdbLs7
	 Mq+iLmkmBfHSjM8+kWeQXnOFHIA3daUHLRfXKTv5PAsvLV1H63qJJ/iwixlvV6lmjV
	 ETrK7KhEWkM+iiudkFdOXKkRdlP0vE4MiSjkVxusE7NFJGedh0RCY3KmWRy69rhO2/
	 6RCkoF942AKl7oAQUUZ1LCI2RcRm/NZRfcBvCRhqEdFAEgVK26w3njH6oG7hOzaKN+
	 Y9bxuwW0YXa63kclLzYTjwrgmUuP1ARrMKWWwtOMahPC8MsZTfNagYDUPO5RdoM4xZ
	 Z1n0jh9291XEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC1B3AA93B8;
	Sun, 20 Dec 2026 14:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] tcp: TSecr of ACKs sent by a request socket
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179777820650.2811864.14471669628815676565.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 14:50:06 +0000
References: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
In-Reply-To: <20261214-tsecr-reqsk-ack-v1-0-de83533e284d@hueske.digital>
To: Tobias Wiesing <tobias@hueske.digital>
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 19:45:13 +0100 you wrote:
> A request socket answers an out-of-window segment, a keepalive probe
> for example, with an ACK whose TSval tcp_check_req() does not know, and
> drops the peer's echo of it since 3ba075278c11. With TCP_DEFER_ACCEPT,
> Apache's default on Linux, the request then waits for the end of the
> defer period, 31 s or more, whenever a keepalive probe reaches the idle
> connection first.
> 
> [...]

Here is the summary with links:
  - [net,1/2] tcp: record the TSval of ACKs sent by a request socket
    https://git.kernel.org/netdev/net/c/c84d3ccd714f
  - [net,2/2] selftests/net: packetdrill: add a TSecr test for ACKs of a request socket
    https://git.kernel.org/netdev/net/c/e2b93c263744

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


