Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707421;
	b=jC8xfOnrkPtubin+/lFu1g3vnwp/+qIBlt6SRfwCus+mrI4O8WaoibcbdgaB2jOjrYET
	 Tg6b/lxbRaa/CZOz/kmpnElaya/c64kDjfy54ofdmoKmKLPPtaDeWXZgZGYjsChwYOI/U
	 xYeyY0g7VvD6JS+ORnMqqOxBj4LJjjlpaEpVZA473sN3gykIWvZwB624elYE1Ya0x6R2h
	 mcPHrC3OyQWX74UJww/f8GlWh2R9IXx3G1P97LMqBo3bS2dD6FfU9rZ1KuhD7wN89IYDy
	 Kd4iMyXTnF1TcWEiCh1qCo6MxXQVBA3JrNXbrwCK83dZfCuNBUQ5xdlkBo681T2tOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707421;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9zS3jjanIR6DZ9nJN4rN0AV72sds4mn7sZOiPdPuHFY=;
	b=RDvrIWwPEJ6J6l3vSonZ8dnhXs34Lg3ueDrCltY8gumhVWvzw/HbMRSLeJTSC/mkhgdi
	 tZlKwp/4sxKLhfGqf3uvRL+HAcFqSq/I21JEzx53e75kxLZe6Vp4KSyylc9l/Jb5TtSgI
	 fzbQmtOO74dSg91TYbqABXMNlgTtMWd7xSpgtElB4j+BcHT+AA8Ahrm3i/Z25jM/r98if
	 qbParVSg+fotoimU95iLT9xFhuyZv5WIhneQIxdNc/1gKfInh1dTWU1XCkWhxB8z6r69G
	 JC1DXJ5voayv7Eio5WOjCydmYUthxyJMsqAF0oSw7KnF1AuHDDo563Ry5OCXe6pgG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+wxY1wb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF87C606A336;
	Sat, 19 Dec 2026 19:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+wxY1wb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC511F000DB;
	Sat, 19 Dec 2026 19:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707421;
	bh=9zS3jjanIR6DZ9nJN4rN0AV72sds4mn7sZOiPdPuHFY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=M+wxY1wbc+FByBNtimdMN3CwPA2MG6cfcHx3Rw9/BtmbZegHes+JbKkCA+14QLCRa
	 cr0DUTW/9zlGy0fWEYyAYYMwS0Gy/LjUbbKLNgHCiVBD41JK4ZT64mNx13MSdF5mTS
	 v1V86L7QGK9uAhb64ZaoJHBJwdJyjCm5G38wjkCunmqBnxaBK9iaW7EA4VUaVmhlJ+
	 IQjInbc74L97STchoIgsJuTcyM8eZ9SXx2+HuZG4Mgj6BSgZJ71bAWf0wpHZmwsrJP
	 Tae8PEknP9b1TgBDAGtaznuyCCElak4nPBZfrLocIyWqDDtSWYOLGYRSItyKKHmNMv
	 D+WRdCgPe6RVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC4C39D0C3A;
	Sat, 19 Dec 2026 19:10:21 +0000 (UTC)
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
Subject: Re: [PATCH] net: marvell: prestera: Zero SDMA buffer arrays before
 ring
 setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770742000.2441635.126935974576374989.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 19:10:20 +0000
References: <20261215132502.241580-2-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261215132502.241580-2-23159100078@stu.xidian.edu.cn>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: eladv6@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 byu@xidian.edu.cn, 26031212453@stu.xidian.edu.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 15 Dec 2026 21:25:02 +0800 you wrote:
> QEMU fuzzing reported a fault in dma_pool_free() while unwinding RX
> ring setup. If descriptor or skb allocation fails, the cleanup loop
> visits uninitialized slots and can free invalid pointers. The TX
> descriptor allocation loop has the same problem.
> 
> Zero both arrays so cleanup skips untouched slots. As in the TX path,
> check the RX descriptor pointer before freeing it since zero is a
> valid DMA address.
> AI assisted with review and drafting. Compile-tested on x86_64 only.
> 
> [...]

Here is the summary with links:
  - net: marvell: prestera: Zero SDMA buffer arrays before ring setup
    https://git.kernel.org/netdev/net-next/c/c68188371e1d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


