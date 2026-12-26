Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798327811;
	b=v8hDOwlQgj+Iou7dJmRTMK04W1MzmKYXB9K9L9zU91yzByx82aJPl+RufykLwucZ14vd
	 GpQDyYaxuBsfHN3wU5easX7bG1sLV+cEqVSvGWCvh8QF7Xs1e5wvFfvayOVA3JFaIsx9R
	 uC9hrhrRa8+nXR+DOlNE9S7IMNMizYyoyjd2lTuzU8DyGSW/Hwvpr15zdDzva3KeNbLFS
	 f81/KoUqoIuQrwKtXfgnbK/3lV9GHCQrLiSiiXH5Ak+ze5VIfxqApGUmGYAmlns6msMxW
	 LSRkw5mM5Eb8S5U/GX7rh/28hRmNEp3p8orYxUDSKPEeghmiSVP5mOtYUnKVIYO1+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FlP5gcZrhhJuYh6E6qQpb9L5k7terdr2Pckt3vUWq+o=;
	b=oPPALIO29crfcQxs9PB4evLKP3njKz6Kg+TOUcrYgmEF437DY0tVUyMvfUlfHCamNSMe
	 npFKe/0DUIljgjLYlzbWsz5xCoT2lXFuCRpizaJuwXP3WX041DZs78efiHLmunus0FpbL
	 9/X3ecBXFy+jpFRYVYbP4mZuWUppO7d3tnOPyqO8KFUqUfza9dYPKq3vdHievcwiguVLL
	 pu/D8HjA9C3hJOXB4+rMg4vI27j4RXnkc67IAzyyv6lD/caJDwnfEZg+xCNRWN/UhTOFD
	 q/zG6cyJusnOaVF5Ey2fauEs9AekUNso2BNzG7aRdi7CEL+LXMKrfgS0h/+e8F2RWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DiyH4/Wd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7914B606A32C;
	Sat, 26 Dec 2026 23:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiyH4/Wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A691F000DA;
	Sat, 26 Dec 2026 23:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798327811;
	bh=FlP5gcZrhhJuYh6E6qQpb9L5k7terdr2Pckt3vUWq+o=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DiyH4/WdjMhpLykOzLjzqbONGDBXiC7OWXQG8LfReB1uH00srlMvNIn4byFdFui4S
	 zjCaME9G2jiZ9RiuxF2AVHDZHvUHwbvqk5WfykXC4jniJD9dw/lwpf81xag9qVR1OJ
	 QtcJMB3T6LI8CXKBGdF+3+FKFD8zYHoKFqlKAKWRDFCZpoILde6g81IFREfSjcG7t2
	 2gUQl05XgWoTepOK6uaiTXZhA5JcBjrG8H1RC0z+7IJY9xU0f4hBz9DKaoYCcXVUwq
	 Bv3RkLfjiZh2BfI+sceaSQ1V7Iej20uVRhPyDjpbQ8/KESqNb43Rb1qlxvM/2GaWnD
	 +cH5Pm1M0iOQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CCA392653D;
	Sat, 26 Dec 2026 23:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: marvell: prestera: Fix double destruction of
 FIB
 hash tables
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832780953.1075103.17101029857799684161.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:30:09 +0000
References: <179781948576.20564.667073585469090929@stu.xidian.edu.cn>
In-Reply-To: <179781948576.20564.667073585469090929@stu.xidian.edu.cn>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: eladv6@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 byu@xidian.edu.cn, 26031212453@stu.xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 10:18:05 +0800 you wrote:
> KASAN reported a use-after-free in prestera_router_fini() during
> QEMU fuzzing. The free stack points to prestera_k_arb_abort(), which
> already destroys kern_fib_cache_ht. Code review showed the same
> problem with fib_ht in prestera_router_hw_fini().
> 
> Both paths call rhashtable_free_and_destroy() with a callback and
> then call rhashtable_destroy() on the same table. The first call
> frees both the entries and the bucket table. The second call reads
> the freed bucket table and can free it again.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: marvell: prestera: Fix double destruction of FIB hash tables
    https://git.kernel.org/netdev/net/c/cd0241bce9a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


