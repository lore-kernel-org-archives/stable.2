Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670207;
	b=jfK+3Hxm0ueT97XGUMzMuvcFG5LvNXS4BnGKRRh3YwRQcuypzCZjTlrjvXov/0CbOgx/
	 9D58At9k5apNhGVqibmIq+rKtOa0gOzfJmv+pVcLZv0Xi2GuEoP0RsamBhDgmyAinirp8
	 Vz285e50zWpMBLscjM7yotMwzHv+Nhr+MQLJ39To8V59phjbHEcGI96s4lPWO6r7KnFMI
	 C12E9P5NamOQKmymlYfYb7UaAY0vFSd6a6rj3QazPIL8aCLpkc5gpK4y5LMoUdQewDuf1
	 KaudmphRcMlQ/qgVWeH0uM4E/x7eGZfyd7KGvs4Am9FofEgDoFdjDU90wZcpk6GsA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=IoCOs0doDTwLQy9jNU5GZ1lNPaRbFsQd61xJ1oP27X4=;
	b=azCUbkcJOv0aNIsmlH4UrXiMFNXUZoln+mwgpz2OesUxlR17RiA2PfZGG9JURLGqRCoZ
	 nTN3pprTo4D9g3ekCCRlnVVZ8z9bcQjQvYN/iqW73tFjtRiKSLPqq5thasQKIfeaCo/7i
	 qsrghMdi5t8mgAGeIVhNoG5BcwU+ZeEYIOLlBKTo6/XTVM87rmlmlRohUEfoPBlMznDVn
	 Y8EqT6eN0dKI3Hrno2EDGbfT75HZDjCv6ULS1rWkZJoM6ww6DEUAwXyxuTr0Lm4mFn2XX
	 kvXb9/M9EhvYJDzLFmKZH2wjRyLrQ4riB8PIb824um0udvzMU66Ojfz2pjr82BMTI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTfEsZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F65B606A32F;
	Sat, 19 Dec 2026 08:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdTfEsZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EFD1F000D9;
	Sat, 19 Dec 2026 08:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670207;
	bh=IoCOs0doDTwLQy9jNU5GZ1lNPaRbFsQd61xJ1oP27X4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IdTfEsZRxtu4uYgdUqZmQkBms2hjgJUjvF44bgBv13fmq0YM7yoLQBFmUk+qjqoDm
	 Zcatfzn34fX1ZR+uimzUnP1ucCoXgxWa69KZbt1TnQMQvUJAjkLRMJk8tTcfQAoRJC
	 r12bQKzo0m6KNDT2NFmW+qBwP6WnndXUWXBxwwwvRsxuIvN6s7ZgnYeHzpvCH2cR36
	 tdchaGojxOVSX6NDYONRhe5uwZOe1/IM8dBJByYMj3/Mk3CmQ9ORFVBx99QEEdXJZj
	 Gl+oI3JwnN6kJFsWG+/+bLSd/479ddwrhOZr/5uKVQBvpUGKKhd1d64+vHBEMUZvBu
	 7tC+Kx8jcU8/A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CDE3930220;
	Sat, 19 Dec 2026 08:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net] e100: create the command block pool before
 register_netdev()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767020575.2221538.15260692337526037063.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 08:50:05 +0000
References: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261211093430.605277-1-yuanfuxie@stu.pku.edu.cn>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 17:34:30 +0800 you wrote:
> e100_probe() registers the net device and creates nic->cbs_pool with
> dma_pool_create() afterwards.  register_netdev() publishes the device in
> sysfs and releases RTNL before it returns, so the interface can be brought
> up while probe() is still between those two calls.
> 
> e100_open() then runs e100_up() -> e100_alloc_cbs(), which passes the
> still-NULL nic->cbs_pool to dma_pool_zalloc().  dma_pool_alloc() takes
> pool->lock without checking the pointer, so enabling the interface in that
> window dereferences a NULL pointer.
> 
> [...]

Here is the summary with links:
  - [net] e100: create the command block pool before register_netdev()
    https://git.kernel.org/netdev/net/c/e8397a060bf2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


