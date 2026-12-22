Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975613;
	b=Di4CWkFJ0iv8HB5w90Xfc1NCAsbIIZj5pQftcOt0xO1Mqg3+725cSomgORSqTFZuPpIG
	 Zvir/NstT9u6R/943ljJdtOhjQXpaDNNKoIc076L0zMxIHO9PzxlbltAMta3yoeyzYKLN
	 E1PRPiMS+nwEMr9DeUFO8GNL4aqmlvhT+4IfDf9+j+pkhr+7az/dNZNi8lLekGy4LCdFg
	 aWBYdjg6nlSaEUsy0RUeyqpknSpTOK6ipdwx+0XOh4qjEg9aw8Oy06GbW6bcpjf6Ac0D1
	 zl8oBMZyUYB/4WyibiWryAP5mOSnMT3nf1awAM1+VdPzCmrRPxJDTRm41pEBCyotfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mrUPhq5MdCHlHLPJL91C6sCBN0ADHypY5Haeg7kS2vI=;
	b=LWX9fYxW78LyZqy8WVDna6U/gV/DCMLZDoR0ud4JJbG5BQGvkzJwuTJN4xefSfHROpGs
	 WDekm2uR24XK2MHbn71+ZphDyehcC/F3r0k+Aavv8ncTbc5tkfSsf8R+y4rd7L/WOcn8K
	 YY8/bSxylYede5uPjXA8UsZaHCiSOMkDX2XJhyUFlIOMkq/HxTv4P1SOKYZh//+9WInD7
	 ERN9BwXTT/H13CG6dquWoknTlgdNbJ1POrMRAEypSdL4jBcGm/LtAqIrSSqtKU2nvuVWo
	 RO49I9hZrf8adS9jTwkHmJewmEPBQQMq2ek1j5LO+tdY1+/QlpB2Wk+2C9TlvhPi71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwtJXy96;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A85606A69C;
	Tue, 22 Dec 2026 21:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwtJXy96
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AEE31F000DB;
	Tue, 22 Dec 2026 21:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975613;
	bh=mrUPhq5MdCHlHLPJL91C6sCBN0ADHypY5Haeg7kS2vI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GwtJXy96kVIk2h71L7f46C8n2O6U3/5gbNkXGzDQZGy97SadMm0gitWlVRIafOS5G
	 2NwF2oStTdY45ywRkmTPC/sklg8JO+7FhloGXtpbXJhY71z//gZ6LECASbCURM5L+b
	 PbYT5K8IEHdj8h2cPyr2Cj+ESrX2YKnAGctVXLsP40tMnK6OuQBJ4M4+JAqrhX9yzf
	 QnSo6nOj2FsC+rHwHTm7yaTT4BBWr68fmKWtn3sfmTOpfieCPVt05Aawt4TN5aknLT
	 UKofqxjUxzXKKppo6XTqTzfpI/1EPgoe+JwEbf8ZGAGkUagCdWOR0/qfowLQDq4GMw
	 YTXY1rtdKwD1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB8B3808236;
	Tue, 22 Dec 2026 21:40:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net: be2net: unregister hwmon before freeing the
 netdev
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797561199.1300017.6588906872342102657.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:11 +0000
References: <tencent_82399D4D5123EC011E84B8D81F6A482B3007@qq.com>
In-Reply-To: <tencent_82399D4D5123EC011E84B8D81F6A482B3007@qq.com>
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: ajit.khaparde@broadcom.com, sriharsha.basavapatna@broadcom.com,
 netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 11:43:23 +0000 you wrote:
> be_probe() registers the hwmon device with
> devm_hwmon_device_register_with_groups(). Its cleanup runs after
> be_remove() returns, but be_remove() frees the netdev and its private
> adapter first. A concurrent temp1_input read can therefore make
> be_hwmon_show_temp() access freed adapter memory.
> 
> KASAN reported the following error in the QEMU reproducer.
> 
> [...]

Here is the summary with links:
  - [net] net: be2net: unregister hwmon before freeing the netdev
    https://git.kernel.org/netdev/net/c/8198f7f73781

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


