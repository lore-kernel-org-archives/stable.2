Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982581;
	b=PFWkpA0+giziD4NUi5otHruWATm5+bLRT4P4XWX5eNghrALPasG3Ja8kgq+WFVeHbjyC
	 JWBGvJhpWQTKlw80o2lvk+VF+6m15hBAZtTqegj0C+bcgbVW9w4A8LinG0y77iwZgKHh9
	 eM2GxEw2cxCSy2Rw5935X6DlK7gT0VdKsbxRk4Cva2ioppwLFBqSZ4Li56tmdF+NuDJkP
	 DfvYc+5zNKt9jjBvi8Ic0/1vSn+6whaBuC780YjuLbAxoTggF0oYlNn/ljhaY7lr/lVP3
	 KwxysnC74l0UOtnhqHrUJiliY115STlYVWvV5/muq3EHL8auMQ33heseVZnMPJoYLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MvlFNRSlcIyezqU+RrsIq7B41tB7u/O335O+vjPgTKE=;
	b=hYxEejS71+kex+WGpXeH+7hdcr2+0tenK9Nh/MPj6JNuzxW4PnUvTeuVea3CW4FyfIDt
	 B4/gUZv/aG2jeHPdwoz9CmU5swTimxoUaZwBZ9Y+pGW15eLDpNSbQfR/5SF/WO+osJyxL
	 kAUZMAPJd4TB5/nmNflBsNe7ms4JeWUiuIALfytH+vijZQDejSRJjsiuzmyhCRHzs6H+k
	 KzbNEnTqLEmy/fBLTjJitg4ZhpAFsOy4u7zeOWDh9P4J4tzucOBbAPSM6SsLeEhZpA4TB
	 00fl2PpgyMDyn4YcFOM1aCJUfdG0wJNUwImiDpjEBURhiBhk0HoZxlKgNft4igqV4jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKmaRpAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE25606A333;
	Tue, 22 Dec 2026 23:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKmaRpAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17301F000D9;
	Tue, 22 Dec 2026 23:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982581;
	bh=MvlFNRSlcIyezqU+RrsIq7B41tB7u/O335O+vjPgTKE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VKmaRpAMYAoq5CZwrcFuQYf7J1risJ6vUcmflyW+BUNhQQq1e29Da41VTRxLLhT+c
	 y1BiWEdwS0UEdla7v3Pmf6nFCxpled1Ri2r6ztX6mdyuxtsHVjf/mcY+JWC9EFRJTp
	 4xQsVutdX0SkxNodr/SkHmz3zKIhe0+vJPQDPjsfaqYigdxqlXMHMCghVcjHJN850D
	 5DDpn+OTg2b2GwpM9Czhd2+EbyE8mlfqp9ew4m7egpgvb+cVNR25RyOXxAC706TOfV
	 ag4xDmyS0FDLb+OjCF/Pd4aCyt+o+VQ4DWjAUFxocQeBAPN3KL8vSeXjIzgx1lWaIr
	 omhE4orhQ61YA==
Date: Tue, 22 Dec 2026 15:36:19 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: David Dillow <dave@thedillows.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, XinCheng Wang
 <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] net: typhoon: Balance PCI enable and disable calls on
 device removal
Message-ID: <20261222153619.5b918010@kernel.org>
In-Reply-To: <20261217052050.40021-3-23159100078@stu.xidian.edu.cn>
References: <20261217052050.40021-3-23159100078@stu.xidian.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 13:20:50 +0800 Shuo Qin wrote:
> QEMU Q35 fuzzing triggered a warning in typhoon_remove_one() about
> disabling an already disabled device. Probe enables the device once,
> but typhoon_sleep() drops that reference before registration. Removing
> the device without opening it then drives the enable count below zero.

This is a driver for ancient HW, please don't waste our time
-- 
pw-bot: reject
