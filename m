Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652413;
	b=vrF8ZvVIpyER44pVETU3u1hMZ/srCMMZUPLqVkDJlgqx9sNZHSzeMKIL0kcvHBUlOeco
	 r7mRV1Rh5gouWjF42EHNz0qn3Be8qCAAZPvsL6e1Di+feeg2xyWCDV0qyR1oVJbBZFYYm
	 c9vK+oasIsT3G8C+4sK+UyLpd6nWe2QVdUq36HbNQLK0foylkV9DC6H17+hPlUrLUgsNB
	 6Pp/laBVDkq2tWsgx1icYkfhge+DejL6AJ+Tx1Njia3vf0pj/cJPtFjFuxH7dNvTQTu/x
	 L+BH3Vz6uBdCttnDWBgusmtZRCA2+2FIHBpB3vR3L4phHkRgPL06I8IXbDMc5ZWj/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652413;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=99uV40epzBYmoKO4IDXDEFh4hz9ro7E4byM1CGpRnzA=;
	b=IcnwekFQILYsUyzf7OCAMagZxvi4BLO1DDL7VdTpDs7FwsRHGzqSz2zXydMX5FnVMbB6
	 /zwhjW8lFqiGsTk2cqp+uAE1v3BvvS24OaiXegDHa20H2gSlrSD2Rrp854Tf6ZWsxJuC7
	 6zra36XEAjfZCdIgmvRhselWMk4tsADIGKHTsWgoQCdGJyxGWkofAbUtUIjhC6s+Z9Lah
	 kLNgVRPDGtdCxpxb27iiMVeXw0ibW+OjRr+V5Ov6xdpXYsm/6OTM+9vmeWeD9R8Eq/Psx
	 98TE7uHkxjUWgGZppqHIUCXfnnGOAYpYObjT6117FQ7qbbxzwinuJd+gHZNWctOzRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvh6SUrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C181606A686;
	Wed, 30 Dec 2026 17:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvh6SUrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C591F00937;
	Wed, 30 Dec 2026 17:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652413;
	bh=99uV40epzBYmoKO4IDXDEFh4hz9ro7E4byM1CGpRnzA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nvh6SUrL95fcL8Tr2QWfEjNjPydCFbA3Q7fmQe0eY+wN/VzpaRiYBxlfLP5sHAgVj
	 iFgA2ygvGJUUyrEuiW0OdRXxyuy/ZM4S5QrTddbWC229rmGGxDQM7S/VU5Gqfq5vI7
	 D1tdeWqm2dzcqUbkSV+R68srwp462rcgYk6bajck1tGZgudmvd5T00jJcM+VEYsaVx
	 QdEgveG1TNAe//4MhFwUk7Vy0FUFOZXKH41xRzXWY8g+QLo7qC97XDn/YbhCM+H+Kk
	 nU0Co4cjgzC8iUgRn0inB5a5X1jC3frtJC7C5Xaw8X+4muTIkLFAeIiyug5VRmQIyx
	 r5VEOI8iMSA4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CDA380820F;
	Wed, 30 Dec 2026 17:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net v4] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865241153.3603518.16896377995544791386.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:40:11 +0000
References: <CORE-ATNO.v4.r0.20261221191004-1@mojatatu.com>
In-Reply-To: <CORE-ATNO.v4.r0.20261221191004-1@mojatatu.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 tariqt@nvidia.com, eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 21 Dec 2026 19:47:16 -0500 you wrote:
> The issue:
> netif_change_tx_queue_len() notifies NETDEV_CHANGE_TX_QUEUE_LEN with the
> requested length, then calls dev_qdisc_change_tx_queue_len(). When the
> per-queue resize fails, err_rollback() restores dev->tx_queue_len but
> does not notify again, so listeners keep the rejected length while the
> device reports the original one.
> 
> [...]

Here is the summary with links:
  - [net,v4] net: re-notify tx_queue_len when a qdisc resize is rolled back
    https://git.kernel.org/netdev/net/c/ec6e0585553e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


