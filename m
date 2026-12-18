Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562205;
	b=5k2ZhOmXsixoUMG6WFIrIpVy45dv/G4J7i6uFim2q7wGAd8z/55qwtjg9Otthpp4y+vE
	 6wyLSLKXQiqJ0bthRn/lvR/7P2kqOpiKQ6s8iQnDybTR8Itttfj1OvjkH4DzLK/3kHzF1
	 0QYgMjJyB1pkH5tIEcXbF/a/oZwmlWNtJjjhKJSNnm/HcmF6c14Py8sVHrI6yEat/SUMd
	 wpX2UQ2w83rOn/0w2NWHVgCm0rY6Hd1+S8hRWn+j1vhBUDUKPyzok+oRKXPktP9UNnIz/
	 dKGSjbdEzy9AWTeuF1VWiL5zX7cqkiXHRijN6LbeODWfm40Fu/2D27YWvbDB4QytNxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GfvZQt29JRGI8/NhuTA+DxyADUNbDMB1RzIJY8oH3Yo=;
	b=L2pm8nUh75ivJ2Kuk1nGSdMv0d/+WH+LVverDvFPl93c4gXV1Z4/c9v2MCaADqteISC3
	 YVAkFwSZeiGToVmnGAI4+joDz035VR/s9ICxtMEAXftAh+5WYUOAOxIZD08g7Mrq0/hzU
	 0kuAL0/Ahd2f3S2uP9Anc+GsLrSwE/8GRf/mUSqB5o7EN1NMIqljw2JWZbJsh1x4k8DxH
	 nW50PnV/scPT9cjLb0tJFMpEZD52V4143zKAg+RC3mgAEdN3RjIMZ6OUo4PK2TxkxMXhl
	 tJ3s4gcp+XR7t6L/ajx3921Fglmf/OeHwWq1JDssIAbbyetpDknqqhYY8Urfs/JWyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMsXk4iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC755606A31D;
	Fri, 18 Dec 2026 02:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMsXk4iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A74B1F000DA;
	Fri, 18 Dec 2026 02:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562205;
	bh=GfvZQt29JRGI8/NhuTA+DxyADUNbDMB1RzIJY8oH3Yo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eMsXk4iv72l2oCUedAiIsMx8jqX7lcj96HfoDYxG+W98SijPzeFd2YkUU794gw2sq
	 8AX1JIgE9MfjPK5fSP1ZT9wZFqkU5HTRmIxwUPIk5Y/jbr1WLrHvMwVBjftPis6n6N
	 d7DY0Vrj4n19rO7zRZF4qn8qw5EKzDpqOwFC9p91lGpbwSXlVRDRVMghX5DVNU41XH
	 3SAffc20UXt6uHVtrrKpRqnpsaN8LXytdRgOjmK8pm2ic6hm+4Mt5z2PMpjtDN5pbo
	 JetxJwTYaHts5CeO3dYQks4HUN6oEIBU+ivq5SL/8I2Ut0UZgy+00IXQvOLj/cOHd1
	 qsqKtCmXtu+Vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB83380823D;
	Fri, 18 Dec 2026 02:50:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: mpls: clear stale inner state on pop
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179756220424.861084.4814631574134789770.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 02:50:04 +0000
References: <20261204070712.82311-1-ljp1205831794@gmail.com>
In-Reply-To: <20261204070712.82311-1-ljp1205831794@gmail.com>
To: Lin Jiapeng <ljp1205831794@gmail.com>
Cc: aconole@redhat.com, almasrymina@google.com, davem@davemloft.net,
 dev@openvswitch.org, echaudro@redhat.com, edumazet@kernel.org,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com,
 jiayuan.chen@linux.dev, josef@toxicpanda.com, kuba@kernel.org,
 littleddfu@gmail.com, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, jiapenglin@tencent.com, stable@vger.kernel.org,
 corvus@tencent.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri,  4 Dec 2026 15:06:12 +0800 you wrote:
> From: Lin Jiapeng <jiapenglin@tencent.com>
> 
> Commit 78a86d75a70e ("net: mpls: clear inner_protocol when the last
> label is popped") made skb_mpls_pop() clear the saved inner protocol when
> the next protocol is not MPLS, so a later push records fresh inner state.
> TencentOS Corvus AI audited the remaining Open vSwitch MPLS fragmentation
> paths and got a KASAN slab-out-of-bounds report in prepare_frag().
> 
> [...]

Here is the summary with links:
  - [net,v2] net: mpls: clear stale inner state on pop
    https://git.kernel.org/netdev/net/c/210f0db78707

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


