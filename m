Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543613;
	b=rs+Z/NYUXIZKv8Wj7MP8fyW+qO/mReUY48jZQ0mhnHfQGAQIRpSD+3bNwsgVl8hO9gqn
	 30EUm4vrlv3p2xWEtcA0FNiX0WWRKAT25UKcSXkLx64ZIW3WcR/YO4KUK0OZhTvTP15g1
	 3uTVzXVq3GUFATabddLRqPHoUVAnDNJ7JNCiGezeuWTuOUEHve+CpAu9bAWNIQhBM646H
	 NP3z8Pxmpp+T07sZXSfgQRdmBxpWhykKZaCV8IR6M2yWt1D7tQMvigOQUUAfcxO/OEiEn
	 a6CfWNR8M3XfS1NSXBlN4KLsundkiC8v79drMEOrYkWMy3OUE0dr1BstMBldnk4gMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543613;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3193u3Hf2PabCEvYOgvbTChwqIVc4IxzdIx3viZ4BzU=;
	b=TcQ1AwL4i2MkmugHSD3e/4gpXQ6cUfOjmhph0b07RSWC1tybOOj6keIQU7vcfn/icoQs
	 S9yxbsIEUJSljlNK5sprcyMaQ4lq/QsrXXaOT7zaT/+vm5t7skqLwcDwo9e59vWArwCZf
	 WLCNeIk1i0cA1S5a7pEGYvLOg9O4sPwHf+rxFqKsl+geM4jWutRelBhcAyYay2Z5XAh8j
	 vgrC20NRwA+lgOE2zrOIZFP0SDtemIymYvnsXTc/JVvhdxhM3cb6eLCzGfVgMSBYDDIfs
	 aapq7997HULfcrEZXSN/8sDUR3YF3ePbFgTrIOMvSJ5gjS2VqHB2mlr4u/6WBSn/oMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN5tqqBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60663606A688;
	Thu, 17 Dec 2026 21:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN5tqqBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A2D1F000D9;
	Thu, 17 Dec 2026 21:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543613;
	bh=3193u3Hf2PabCEvYOgvbTChwqIVc4IxzdIx3viZ4BzU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UN5tqqBO+rnSI21TCiC44vPppTq4AiafIZ/4NPHjTjTVS1QvFsd7M/haJo0H7ix9T
	 SXANCNPBJib/bCQBQ2pHBDCuZ0p/KVlRcsjH5wzDG/jWSEqUr1aq2cYi8VZ4K0TLrt
	 DUwfU0Rt3kkuxUydN2IkG2q/5AzBJmWvGi/e96180Wen3QbWAqTXU/PX4XYQaJtN0o
	 b8al+fd6k2vS0VR4/mLbqvk+o4mJTKHVR8urUPvt3+GOiVQtXbZdgPUvsVg1C2cBU1
	 afQ9SfR86Z9NaU887sF6mIsmyTHOzhSDUkRXjW/R3l6ApVSRrsHpMBM916km6KHKAB
	 b65PCeMTSHHHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C49380823D;
	Thu, 17 Dec 2026 21:40:12 +0000 (UTC)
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
Subject: Re: [PATCH] net: qrtr: ns: Increase the maximum lookup count
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754361149.728182.6006914699259532449.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:11 +0000
References: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>
In-Reply-To: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>
To: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 17:20:07 +0100 you wrote:
> The current maximum lookups of 128 is not enough for large QAIC deployments
> that can have 384 concurrent lookups done by the userspace to look for the
> advertised services on each node. Increase the limit to 512.
> 
> Fixes: 7fc1c937b6b3 ("net: qrtr: ns: Raise lookup limit to 128")
> Cc: stable@vger.kernel.org
> Signed-off-by: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
> 
> [...]

Here is the summary with links:
  - net: qrtr: ns: Increase the maximum lookup count
    https://git.kernel.org/netdev/net-next/c/dc068da632f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


