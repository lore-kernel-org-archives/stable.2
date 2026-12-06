Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530808;
	b=dPRIlHoU8bbjstU6cwB07xVXtzFq5geuFDJfrWDTDBDjvC3PItZWKYe9suUXDczZwfLd
	 rFO2MGyGS6oiNJZYcEDTrQQZVwYMycHrMqEKVUNSjmVMnZ9dCcEBlT3BH85bj+CLtcE/q
	 gG8TnzlOiM1hVP1wzoFissQclqi4WMOkOXJ/PteYuy4b/PghOoTh/RXUz72tuTmua1qJH
	 PelnWtI5TPJHmRQ6U60RWa2EJ3Ih7rUyHH7Mi7daBMrgUfr08znHW+tU2gX8V8jkmtBhu
	 xK+UNixEMc5GZuOP0AebQZPVCxJWNXHp7jlLtvC+S9L5VxhDV2Y5P8dPQOMYmSrSdMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TwqyqEwSyVUqJOqNmrYUXW8406uKkIYgwjVmCmKiWto=;
	b=v1SR9esbl4Ysa1ZHm+eIUqSi3Xe5Zqq4OpJLNBKUCqO2ObrTsMdeeWMQ7er3qbuulTuk
	 EHCdoVH05DDowgXvKOhw6aGxwq5KtNXe3GfGONWGtlIkRmtvhgMqacTM2w0CvPt0kWySv
	 LQpwAmWyqa26i+IW5RLdbLAWG7nn45brkIIK9/9irIe2nWF4xlR8W3TNhy2uMouLE97xU
	 6thfu3Y9jtCkEU0FT1M3C3r6L7kQHmXLklLznAUvhJyB+ycoD0NTD05Nsb9YfPeJk00WO
	 HqaH92GgvfI7B3cQZPpuMyqIkCeLyV2rqNdExqDNqWmIOOsmsLt9Kv2MrJWGAZ07ahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9eK0d1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50E8606A31F;
	Sun,  6 Dec 2026 04:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9eK0d1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627CF1F0093B;
	Sun,  6 Dec 2026 04:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530808;
	bh=TwqyqEwSyVUqJOqNmrYUXW8406uKkIYgwjVmCmKiWto=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N9eK0d1EE140nZrfuiQUkYb5EAb291uXD8VulXkuK2tjogOt+FHk7USFQSaHiFxZq
	 qoPjTPXLLgh9j89K9NUlYkYLWckfHzhVNzwlUfWcNTJ/Zi5RmVOJDDwO13YjPJredZ
	 Sh22XrrWnDRDnPqa5dx9EC7/Ven4vwRTnXdwotaCVQDc3zBHJMZTJ+KqHjIFBK1JaE
	 guUWt5qfQ0ALhoADjhdShIQSB+Y6JqHLL/ULamvF5+dvQSNFpCBOKL81hPZJKIg46n
	 tc59dutUULIxM0NAicsgRF53HMirxO+Tm6hwFw4PxJfycazeexA/YvBayBa0qZBR1U
	 t7JVCoqAbvDnA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BAD3808236;
	Sun,  6 Dec 2026 04:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net_sched: hfsc: clear el_node linkage in
 hfsc_reset_class()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653080715.2477196.8279936491754466415.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:07 +0000
References: <20261127065756.2927925-1-bsdhenrymartin@gmail.com>
In-Reply-To: <20261127065756.2927925-1-bsdhenrymartin@gmail.com>
To: henry martin <bsdhenrymartin@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 pctammela@mojatatu.com, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 14:57:56 +0800 you wrote:
> hfsc_reset_qdisc() drops the eligible tree root, but hfsc_reset_class()
> never resets the linkage state of cl->el_node.  A class that sits in the
> eligible tree at reset time keeps a stale linked node while the tree is
> gone.  This breaks the invariant that the linkage state of el_node
> matches the membership, which hfsc_change_class() establishes for new
> classes.
> 
> [...]

Here is the summary with links:
  - [net] net_sched: hfsc: clear el_node linkage in hfsc_reset_class()
    https://git.kernel.org/netdev/net-next/c/ac0ac1550840

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


