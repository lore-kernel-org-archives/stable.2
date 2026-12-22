Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978009;
	b=e2SZTILxnU+Dy3Pm7GxxRdyM4pBoJl8Hbm/lQOE5BgIoSbJb1G2xwQ3M6qIvANy7lU0h
	 +eWoFs5k0CTiusMUO4pcN/LeFuaVsJMNSghVhd40zzjc6o8RJqIbevYkq7YkH5kr6+plC
	 ZzUPVyyclwMmnFTAULSkKkvCC5h9GD1f8E1N3G9MUzyu9LzF5kKxM9p3XOgZxxSYEZg4Q
	 zEnG0nkkA26zP/mVKQ8vm9m5QirDb4D2KiH6Zs7HdUsX3gYiT0x0ADMUFniwKDAScgeJu
	 +ARxwTcx9IHUYfNeuWfCTlisFHG5o27uNx024muWI852ClT8QZqU6nNDDy/tT7qeLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=nWulZhc2HHAN77kpQSgt3kxgNFV9soL+xfNOIdu8puE=;
	b=ibk8VOutYMnENcAiR36F0a6eiQaGoMWy12QJZXc1f4GL9bAKkdeiFQCfva3BZ6Q9FxqI
	 slZ2AniXR9xXoAuPMknb8uOUIsZKaRSfmRfhnKLX0bYouQMut/bO0F3AB5sMc0VkLIPBn
	 ObUYLu3AeqbJlFsjUj7JpnzOefzl1sEIv2FjXcE84wR2HkJjqZRxSbbiWg7Q+tOKMrpip
	 eopo4t2ON0QtQ86CzTfkGJcnUr8z2zcfE0vUo+h6NquC7Qopy5X5zALCV+pqbf8MaPQ60
	 3rq7cMQIydLQNJxyOWkeXgtpp9BbSz08THJwDSizPhA9YNqD7FcppGytk0R4FEOyOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFDOSEOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B15606A33E;
	Tue, 22 Dec 2026 22:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFDOSEOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0CC1F000DA;
	Tue, 22 Dec 2026 22:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797978009;
	bh=nWulZhc2HHAN77kpQSgt3kxgNFV9soL+xfNOIdu8puE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kFDOSEOWqMQRio7coTH9oskhv6Ndnx3n0drE02GKLLYAP7kY3OZK4vlhwAKbNinlW
	 dpUKX680sbZezyV+/eG9zexKNwmZf5cSp98DaNkfYqk5jh2FLiXA8cgtXkuWuDCkuQ
	 dq/WyUMMbijwHN2O4KhShIQSO6EYjKxPpZy1TlZxUkIaBvQ8mX8weys1b2z4f+ZI5S
	 GXK6zxgo32aguKwPotsKTZat0KNdjTqOceE8Gdh4Q+k6MT4yCjpbnH2fDNPVNxLwR1
	 TnBiZr23VUXKIqXT8dDj1FvudjtOox88v07JL0vv459h01H/jCULdscYtxzPqh0vO2
	 uADS2vXP5PMOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B0E3808236;
	Tue, 22 Dec 2026 22:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net] hinic: Fix out-of-bounds read in
 hinic_get_link_ksettings()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797800774.1315941.6616604953284816669.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:20:07 +0000
References: <20261214181245.527551-1-irogers@google.com>
In-Reply-To: <20261214181245.527551-1-irogers@google.com>
To: Ian Rogers <irogers@google.com>
Cc: cai.huoqing@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 14 Dec 2026 10:12:45 -0800 you wrote:
> hinic_get_link_ksettings() builds link mode bitmasks in the 8-byte `u64`
> fields `settings.supported` and `settings.advertising` of `struct
> cmd_link_settings`, and then passes them to linkmode_copy():
> 
>     linkmode_copy(link_ksettings->link_modes.supported,
>                   (unsigned long *)&settings.supported);
>     linkmode_copy(link_ksettings->link_modes.advertising,
>                   (unsigned long *)&settings.advertising);
> 
> [...]

Here is the summary with links:
  - [net] hinic: Fix out-of-bounds read in hinic_get_link_ksettings()
    https://git.kernel.org/netdev/net/c/dab06e925883

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


