Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701411;
	b=hIVEk57wcsKqLe9EKsp2zR1W/OyHHOhfbRS/Bbd+ytchpFPAdP424cS/obgdCMBXqBel
	 JphnRoJVrPoouy/lUogWAYubBOqjAWyC6Ul469e2kbTXysTv7gUaMlkGuE8EHS2YMj+xe
	 gpHp+aGRI6eEEBCunUi7w704aq69REg5ENhHq8YoDH5jR+0BKxoOJmI9pqRsoiOK7MIyX
	 6Y0MUhZekMRI9pmHP+MKkQ5pBXxDmXfxCfIfyWkOZCZGyqWPDgljjChuocU2/+uaaVwKj
	 ljQqHFftMLo9QounyjjgtEwZFUYub21D1tFcDVSIkoAOhHI9FXSi2KJxmd0BH8vqcSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aX7QOPnlmz/H5GcJ74HrySqdxHgi1/kH8dfEQBeArSA=;
	b=Qvvyd50naF4LdwnskJ2IWlA8IsVoa/ZInvwvnUA/LVsLBtKeIiWe8w1Jv3sOu+cD+CDx
	 6N2WbJIRuaX20KeSEj51jCL4CcSSV1QYPdB2tQELI0Q+OIn0uqK1FDS7rzZLjG16sl6Ht
	 q92uqHuQA67Mewp32lRylYwUxQ3lyGPkDubAKrzCxpvXqI74XOjv6QUzMWbbtWl+LbvA1
	 N43vT0XNU8VfcirwZgPh7OYoM+inbsiaP/Gdmph/eFghpNJSWG9NDbks8z4SEODGfTOoJ
	 pBZQHMoBgBuLMtcjvwntuageQyNhgpLvzHt26Xneauu+fj5ShiZuWrJBnVgGFNeij4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqHWgokH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1B2606A32F;
	Sat, 19 Dec 2026 17:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqHWgokH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A96C1F000D9;
	Sat, 19 Dec 2026 17:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701411;
	bh=aX7QOPnlmz/H5GcJ74HrySqdxHgi1/kH8dfEQBeArSA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GqHWgokH3XZmkc0hCRhCJfprGlEvcxCCxKzXjZzus3eZC+eCzetuujhn8pNNi+vbO
	 jgUf4valPgXO0DOjIzf95SxGbV8oeGWD1BvWMUekkpbAD5u6jdO+tQ41PljXSem0jx
	 knqp0+U0zSa/b4E/Fsaq6++QjrGm4+OQlmd6uEKlwStbSJR0rWEii9uQk3kcokqcFu
	 0cIqaTv2Bm7x7RmliG8dF/5N3BOyxawVeBeLyMODKb9AgO6fWlV5g5XhxwlZXLYKo/
	 1Y8K3RvP1njemUyY4ilzOLZgWcsATOre83QGvCkn538bPaqoBJJD13mxHewEcGucp5
	 8mH62wbkiF4xQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB8B39D0C37;
	Sat, 19 Dec 2026 17:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770141026.2409742.9595537121691092594.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:30:10 +0000
References: <20261218143146.824403-2-mkl@pengutronix.de>
In-Reply-To: <20261218143146.824403-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org,
 byu@xidian.edu.cn, wencheng@xidian.edu.cn

Hello:

This series was applied to netdev/net-next.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Fri, 18 Dec 2026 15:19:06 +0100 you wrote:
> From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> 
> Reject unusable bit timing constants during registration, so that a device
> or driver handing out such values fails to probe instead of taking the
> kernel down later.
> 
> can_bittiming_const_valid() is the hook register_candev() uses to verify
> the constants a driver registers. The values can_calc_bittiming() and
> can_calc_pwm() depend on are not checked.
> 
> [...]

Here is the summary with links:
  - [net-next,1/8] can: bittiming: register_candev(): reject unusable bit-timing constants
    https://git.kernel.org/netdev/net-next/c/cb61a04246ba
  - [net-next,2/8] can: bittiming: can_calc_bittiming(): fix potential divide-by-zero
    https://git.kernel.org/netdev/net-next/c/d3f101141d54
  - [net-next,3/8] can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1
    https://git.kernel.org/netdev/net-next/c/3c995759aefe
  - [net-next,4/8] can: j1939: convert to getsockopt_iter
    (no matching commit)
  - [net-next,5/8] can: isotp: convert to getsockopt_iter
    https://git.kernel.org/netdev/net-next/c/a36efe480a05
  - [net-next,6/8] can: bcm: Document cyclic transmission failures
    https://git.kernel.org/netdev/net-next/c/f8cac72b9233
  - [net-next,7/8] can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions
    https://git.kernel.org/netdev/net-next/c/5f1a5fe31d97
  - [net-next,8/8] can: gw: avoid losing statistics updates on concurrent receive
    https://git.kernel.org/netdev/net-next/c/736a6f541ee0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


