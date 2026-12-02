Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211607;
	b=cOEOj4vKK8jiJHtndtrG7Zavf7ROdjoJlqhRheUE3QpwrWMeWZ4xe/kd77XrKsxAaiNV
	 pFmkNmSnWPA3FLq4hQDDOEXpmR6PDwiqn9GosqwPRL8otT3BY38pO97NHiiatkiat2VON
	 au1dzM29hB0iMET7xk8n1ozTyRw+XaTBj6TKijeZ/hqMdfLzCcbQdzh2GkcGaN4/4COR0
	 1GFBajDQBAeDBeLmm5NoCYaNvs60ZG2Rvuw7P5mM1lPkDcGF1nwhymC7Eg32kHKXp8Gb8
	 Ccf6wkNl1iXOV+cUZE4mGCxDNnG5WJFx0Umw8z7W7taACOtxqbHd+dxld1F1gBDdG5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=phts+6FYn132FEkZ4gV4p/Aa2uG14HT5zoGnJEN7bYU=;
	b=EqLC+w4QWHfU8fV5Ra32ELFpF3SPjG8Wb1bvuvoDJrxP77EUusW7zOKqYaZvpmJNrs2k
	 o9l2brC8NOM40s8aSXh4T1OYtuogmyQQ4fN3HN2b0ONEzb0Wl1rl7nu6u+qVxMbi5PICZ
	 sUVkbSPFdJPM5krEYFvCx0T5S1nntXdXChnoMPJl4qEXHTD1N/jUJLYBfXL05jC1idNdQ
	 /PEz2fofP/IBZf/Jbi9vvHMkG8+1QtiLPgajIWs+AdRENGoIvngHkTSj9wDLeTu7pKB87
	 d7yqrwdtY7AZ5coskBI9zVj4rp2DBjx65QVCfe6ILZIMmwv4kgK0nX2GmNU3ktZ4JZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7wFeAlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC24606A330;
	Wed,  2 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7wFeAlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F061F0089F;
	Wed,  2 Dec 2026 11:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211606;
	bh=phts+6FYn132FEkZ4gV4p/Aa2uG14HT5zoGnJEN7bYU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=E7wFeAlSm909Hf/WCC7v0BKGXX1/6+4i5IlRkNp3b5NaMpqOxy8GLvT557x9C2MIe
	 xxHJe+tTXdiSk/rYLUsLoCjLYvmxuxZ9jIMJNWWdMkJAtS6KOilUBpzsu+wZQsz+cW
	 sDMw7IdAbtFCvrt1YlPVpLTMI1HfUKQu07F5qtqFfUYELO1JpqwCjJFBU4S7gRvSLQ
	 IX2y3Ja/1s/yQLLthtjEGWcS0y/BWMUimYkGWFZahdE9pEVIKUWNbPGUnie+gtfya2
	 dpAXWQ4vz7+4Yd8uGe01VByZfnp/eirYEt6HfNMoVQ8CN14Z823byOKUMCn+EgkiI1
	 z6L7gXlxTcsJw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8AF3808235;
	Wed,  2 Dec 2026 11:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net 1/3] can: j1939: avoid address-claim timer deadlock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179621160553.1399824.8259351278712513267.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 11:40:05 +0000
References: <20261201145025.2264811-2-mkl@pengutronix.de>
In-Reply-To: <20261201145025.2264811-2-mkl@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de, f3lix.dev@gmx.de,
 stable@vger.kernel.org, o.rempel@pengutronix.de

Hello:

This series was applied to netdev/net.git (main)
by Marc Kleine-Budde <mkl@pengutronix.de>:

On Tue,  1 Dec 2026 15:46:10 +0100 you wrote:
> From: Felix Hoffmann <f3lix.dev@gmx.de>
> 
> j1939_ac_process() holds priv->lock while synchronously canceling an
> ECU's address-claim hrtimer. The timer callback takes the same lock. If the
> callback starts on another CPU after the receive path takes the lock, the
> callback waits for priv->lock while hrtimer_cancel() waits for the callback
> to finish. This deadlocks both CPUs and makes the system unresponsive.
> 
> [...]

Here is the summary with links:
  - [net,1/3] can: j1939: avoid address-claim timer deadlock
    https://git.kernel.org/netdev/net/c/32ef7b4de77b
  - [net,2/3] can: j1939: do not pass a NULL skb to the socket layer
    https://git.kernel.org/netdev/net/c/0495e9b28d47
  - [net,3/3] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
    https://git.kernel.org/netdev/net/c/f8308e0e3715

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


