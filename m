Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659608;
	b=IGqJTfX35DNoCE00Wg7ZF6c37uVQ/QL9EjBu9NJZ+DxPfUpunwVrFszanLedBFXeik4l
	 kr/LMWxLwlN5F5boAi0rxR7taoYsb2lg0Ob1rDcAB5OpIleW8TzuPo05i19QDyxfNHECH
	 W/uSOgPRVMmwYQxdoP64qNGWkt8MSVJ85I3Qh9YWsj1ff+GxD1l9ZdiG1ujNP59xv73GT
	 fdAb2pSfQCG07wD7O1mQU7ErG0IE8qK0Wjo2+Zz6pZLXIwBIE1nMKY+wiZYGmElXHq7Zy
	 iZAxlpiozIrjiL9rtbsHe8gKs6k2Yb4NhKmcsTMEeIL+nBv+0xXhxm17BQlhY1R11/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KuD2ZF0nXzBHyWYhiqIPQzaINCXXWBokZiEZLSssAOM=;
	b=MGnOcYTQj/Gpaan7P3ZInWeURNlEupyN68YWJNFBxbs2GFBijESVTEit87WfI3qrsw8U
	 64+mZfpy2ZXphxw+iPpqo896kmQJVItKz/lLlJsiQmQSkYaUFQfqGWE3As7IGeeYlZHAc
	 PFLVCYGwnjacVgaGe6MNtcYcCKnbfLPinavdsdsDAtfvpSI26l1kL0+603u5g/J1dhr3z
	 ZL9oI2UmYA2RFXXO3+ePy69u4THuAbZqtot/MO9K8e4rzqnAVX55zTNfdpVwjHzDAW9r9
	 qViCBf6lI9Fy/CEA/DycOjRaQPjXfGoTcBJ0hgIXHittXUn0RBHQPyBL7LJHuhDw9NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mvA/6u03";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0CC606A68C;
	Wed, 30 Dec 2026 19:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvA/6u03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06AF31F000DC;
	Wed, 30 Dec 2026 19:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659608;
	bh=KuD2ZF0nXzBHyWYhiqIPQzaINCXXWBokZiEZLSssAOM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mvA/6u03FOkAJSkdVrAOvk/iFTozeDtrAI+6Qb71tubrY+FonX8l6nMzVBGB2i6mg
	 edGCuTXwgHq9UkEsLriv5IsN3Q7Tg/F1i7hk2AJMGWcLCWvXY2wWd7ABTUQqfO92J7
	 OjvWoxjbLtqkKMEfmUdThJUh9UdRjbuFgIt/cXOeUyIbHdR8nbb9ICz65SbqK2WOip
	 mAKdpUW5EhiJNKYiSc/1U+BGitkOnVggC7e5OmYFLwqyeK3N1oWr9NuNU20hZak7Qx
	 CtVSE3xYQrvoY0rbmD8DmtO0SD3hw6c0rMQ3j8AbwhTtAKsU9lHWtW9QDKnA99mdm5
	 yo+vAyl6zUFgQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3CF2380820F;
	Wed, 30 Dec 2026 19:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dpaa: Do not release a channel that was never
 allocated
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865960653.3652058.1100630409420862696.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:40:06 +0000
References: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: madalin.bucur@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 27 Dec 2026 21:16:14 +0100 you wrote:
> The driver releases its pool channel when the module is removed. It gets
> the channel in the probe function, so on a machine without DPAA there is
> none. qman_release_pool() then uses a portal that was never set up, and
> the kernel crashes on a NULL pointer in qman_query_fq_np().
> 
> Release the channel only if there is one. Tested in QEMU (arm64 virt).
> 
> [...]

Here is the summary with links:
  - [net] net: dpaa: Do not release a channel that was never allocated
    https://git.kernel.org/netdev/net/c/38bfd3d78fa5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


