Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064006;
	b=GwPD6OC57TpWigWoXyXKjnOnDc1nGf6+fOjCGBOP+3Ks+4WAnHaeO0mcittZlNvHUtTY
	 DZ2wahREUqkM0NsLlsSdMB5Uuhqem42TwHaTvnd+CrbjW84fThJA6v2LSQQ14W18I+msN
	 c1XW3bw+J5H2pWuD9Ql/SqSUBAjZX+b2k3Usn5sT7uG96EnjOel21se4wyVkS1jDDQWq6
	 G/rHNIGLgdJTrnyF7SgOfzEEOsFWKwH+d6QafsSCkIWzcqV6a38luOiV438bscGmYK9ui
	 COGMGNN2Epw1YVee3jwnzag7nGOGN+wbM96fudx3WueBpVVlOZecy0HCS4pi1X+U1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HpIvZxbGR1A9DEMaIkivyPF1xyMt7m5peHkitcwhkas=;
	b=Nz5ual4auE0FOHzlSnjvX18JJnEA/FfiswwKzaWWmqAh602Z6bG8rthJAP++eUYu5Hh1
	 gLKh6COXlZtYUMkBCwtboffiSgVGbaaQMLkxXAMcH7STJazGwR9NWtTQ28LZO9kg0s2CO
	 IcjRS5pUV+H1Ju+NpRsJtqWFTsAfUofCotKGcBr60I2F/sl/cl7HEIIqRMzbe4ESIrLlo
	 s9k/rva/9YS5X8NQOIWytXsWCBLIr29NQwEIBTU+/nE/C6XYogeV2J+h2PAucVOWMWfjp
	 l9czi9wg8qbLCrpsB/H8EH6N+nmWJbtstWjb2yt78jmcinZlC33a01QzuyglVnEKtzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YXagAO/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C15606A320;
	Mon, 30 Nov 2026 18:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXagAO/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C34A1F0089F;
	Mon, 30 Nov 2026 18:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064005;
	bh=HpIvZxbGR1A9DEMaIkivyPF1xyMt7m5peHkitcwhkas=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YXagAO/oo/9lJzCzavGg6TmuJX1+Pv5g+T9yfV/4fUxIlcQQiEMsPCQpQfveiWJou
	 a+zLx9YJO3mJmejWPXqyeMpflYk3c96SszUa2x/D0C9TS6U4qqBOah7VFvyjPLpShO
	 ehlHwnoR5ukDTnRSyVQsCalA9wAOHY8liQbVAI9NWwS8WKf6emaZKKGVO7IVNDacuE
	 3OdCzvYlxx/fDVTinqlcvgbClHIHQ+dPJRbq3vZL1m8McEYgghKSk+zDxVcxYZTIjt
	 UjdnOK/sUJkI6rXP9zY89il1Pz9UwI5LdaoRtVCZqwGNf7a3Np9qf+TaHJMwpjUQl4
	 JijmM9xlmg9dw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 716E039E8A68;
	Mon, 30 Nov 2026 18:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net/sched: act_ife: return -EAGAIN after dropping
 rtnl_lock in load_metaops_and_vet()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179606400425.3487460.764061895653820352.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 18:40:04 +0000
References: 
 <20261123-b4-02-act-ife-rtnl-uaf-v3-3e43796c4fc1-v3-1-93fa0f782cf4@pm.me>
In-Reply-To: 
 <20261123-b4-02-act-ife-rtnl-uaf-v3-3e43796c4fc1-v3-1-93fa0f782cf4@pm.me>
To: YanXin Li <fadouse@pm.me>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 stephen@networkplumber.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 21:31:27 +0800 you wrote:
> From: YanXin Li <fadouse@pm.me>
> 
> load_metaops_and_vet() unlocks rtnl_lock() to invoke request_module()
> when an IFE metadata provider module (such as act_meta_mark) is not
> yet loaded, re-acquires rtnl_lock(), validates the metadata attribute,
> and returns 0.
> 
> [...]

Here is the summary with links:
  - [net,v3] net/sched: act_ife: return -EAGAIN after dropping rtnl_lock in load_metaops_and_vet()
    https://git.kernel.org/netdev/net-next/c/d35a725a7c96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


