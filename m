Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869829;
	b=b1eEbzYHHL6CBscw1CkxcmQoo//iJsWdn/F9Omwo6nyEdxSCi19oEwBDZB+0rK89Imx/
	 fx+TwYu2+oJOaQA9bYSvtSc7jGEGtY+xibIRI+fltCDaTaSWUAuDTjWcJLZhAKfjg8Yyc
	 aLqXP1XICmJrUG4zhZ6eZ1jiqbyNdi7ejw+jAV79Lth5V8Wychulben+LhvtCi3bvraP4
	 NlMdO6AvZ6rQW6edMFNLrIw7pciwvAvxRjm/EGL0RZLW2EQ4D7ykderuTRaMzpzD31Hql
	 FFnlkMFSYx8csEP5gk41TcupCgz4eBQkhQKZsJSvnA2QhO3Djk77Z9vx4twq4/QJzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869829;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FxA4eN46D68AAJ2EwrwPST2PojMSste1yjCyd9CR/1o=;
	b=5eoWbn8UDse1iYlUfUMqE+3vrwy7ywj55vDwDXUn1ulDVB6yP7mag25dZibO5rv0eKVv
	 ToadIAKzqUqMlmPmDaWUatxcFLTRMYK9AGc1VcEWSo9MwNiKG+yPyt2ZbiPlPhH8uORaD
	 oMvP2icy8l42RmkWT3r1+KfXq88bIkAtq+/rG1nV93Ksndk+ReuSgFqNOkT+fuH1X5D4W
	 6Srg595IwrwvnZ0jq8WgA2b/m9L+Onj1Z63z96wEgsZGJ7DNB1B1cjVsP6Vw2sohZn6NQ
	 bIfHkssm214KyWerDSkUlKO6QX+Lep4uLIuTjTGSjq6jpJgcxT3wMpTes/usJteV3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJhq5rzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F220560A262B;
	Thu, 10 Dec 2026 02:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJhq5rzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A279A1F00A22;
	Thu, 10 Dec 2026 02:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869828;
	bh=FxA4eN46D68AAJ2EwrwPST2PojMSste1yjCyd9CR/1o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WJhq5rzYEQd49hDv+F5OfSHCZnT6TbkCBzbH6ehHSlMT6rmQ07Yf5RNLCHYRpLfAS
	 yHsNSIwHJVpFO8TIXLpu2eRtI+UsBk9Qykzo8vxVoCeL8oga+gdPb9bNjchB4zXGW8
	 8JZqpjbPdSwgmFiBFuCDQtel4GO/YHmUu9gaJZJ7PYJ7CM33IQH/VRoCbzEXGBFhAk
	 OkHlBnaN9uU3XOwBqt2ObmPS+iLxwulDPYRQIzof5+t9SV21YTwKK6wIuXWWjiuESU
	 CmwU91VZ7YRTc+tjDsqXMgpj9mQE9+29NHp6+q93+y5wXUL4WnQkDWKur/GEbxGBBU
	 KzfoIM+RmPkBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D01380AA5D;
	Thu, 10 Dec 2026 02:30:28 +0000 (UTC)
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
Subject: Re: [PATCH net] sfc: siena: use reset_work in
 efx_siena_sriov_reset_vf_work()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982714.2773679.7764530277145467683.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:27 +0000
References: <20261204031110.1758569-1-zihengw03@163.com>
In-Reply-To: <20261204031110.1758569-1-zihengw03@163.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: alex.austin@amd.com, andy.moreton@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-net-drivers@amd.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri,  4 Dec 2026 11:11:10 +0800 you wrote:
> efx_siena_sriov_reset_vf_work() is initialized on vf->reset_work via
> INIT_WORK(&vf->reset_work, efx_siena_sriov_reset_vf_work), but computes
> vf using container_of(work, struct siena_vf, req) instead.
> 
> When the work item runs, container_of() computes a mis-offset struct
> siena_vf pointer, causing vf->efx to read an unrelated field instead of
> the real struct efx_nic pointer and triggering an invalid pointer
> dereference and kernel oops in efx_siena_alloc_buffer().
> 
> [...]

Here is the summary with links:
  - [net] sfc: siena: use reset_work in efx_siena_sriov_reset_vf_work()
    https://git.kernel.org/netdev/net-next/c/d2018cc95ec1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


