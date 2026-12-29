Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588161;
	b=hs6L4VDpuAw5iGH5oLVToHkM6RPl5fu4hkUADIYVcw6vhxfSE4Ug8e3uOMpnhvZu1gSE
	 /7zeaeFmgawKYGL3EbA/W9hucJ6/ljQoCu0oI87CW6oP8CqURxR1yKOBcr6rM7/gZk7Jz
	 rJqAYXlTP3LnL/pCIh47LODBYx6LCUn2X1lf7xarBeUgRmD0sEBDb1IUb74T54WjarXxb
	 XjhJAFooZS3mSsnyVTuUXoswtcxvjnAjo/4mfYkJNI885hLXUMbLURpckzPRIFG0J7tvb
	 v1ByyQFzMK1LvxCimB4X6zpP1D7TrOQXA4q0n+DpD3P9TGyGORxSwVXLJ4xKO9EmW1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a5Te0b6+VEn1EBVJDZTJI8t/OrAx3uLGcyuxcf/LPRY=;
	b=U5lkZWDH2eI1Ld0EfuKJvWjyk6aqKSvr9NKksxP9+lY4US33zmbmqbdyf+iRuPtm6ltG
	 uNu13SElV/26f6TNty9KqNmPE5NQhyF7+tUwigAtQyJuWZt16nJ6xgKPo2NFizo8QoTZk
	 DQ8G4LEkup7b1YzOMmJySV9O5yK7y2jCi0oYXr6pXXSlHneQPd6248guZF4d6lf8X3HlY
	 6r3PLJKHEVHPqGZQyaj+mddQzKrFbWM9CZIXt0AWuYABmR9VA370XMNb+rN+hITn/9HTJ
	 yF5e42ZNVbc1AbdmTEgfPwac+Qy/A4GTozr/OhEt2hmrAYAbuLyB0JKD9hbqpunLyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeXfAU21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79FB606A31F;
	Tue, 29 Dec 2026 23:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeXfAU21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D00E1F000D9;
	Tue, 29 Dec 2026 23:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588161;
	bh=a5Te0b6+VEn1EBVJDZTJI8t/OrAx3uLGcyuxcf/LPRY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aeXfAU21/I6xsgfQbAeZxbtFHumd8QVqo8wItzzDeRnyGG07U04sRx0QZA7Oz2VXs
	 9nasm2RLurEsY0zY5HpvZ9Fs1OckcfCMB0ghARGwoES17fACVSP02YA7ZXffhb3+JO
	 Q6s62EGp8Ixuxq0FfXxQwsUkOV0Mqd5fDvqjSvwRY6yjeS4nt/HVbzYl5oJiM3Rwoh
	 ffYjJpksD267InPsytjn74q5+t3QipTX3JSgk2eZ3D2nGLfzbsp08opj/g5KrsivIh
	 IjIOrXWI/b83i5ZRrdRkEWuFG7CfUW8dUwtDCiApk5/8ulLL3aXTiM2HBC4g9XTGNv
	 p3/XCsaYBetrw==
Date: Tue, 29 Dec 2026 15:49:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Ion Badulescu <ionut@badula.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Lin Qiaojie
 <linqj@xiaopeng.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: starfire: reject receive descriptors with an
 out of range entry
Message-ID: <20261229154920.5a586dd0@kernel.org>
In-Reply-To: <20261220060917.1694293-1-liuc63@xiaopeng.com>
References: <20261220060917.1694293-1-liuc63@xiaopeng.com>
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

On Sun, 20 Dec 2026 14:09:17 +0800 Liu Chao wrote:
> __netdev_rx() takes the buffer index from the completion descriptor the
> device wrote:
> 
> 	entry = (desc_status >> 16) & 0x7ff;
> 
> which spans 2048 values, while rx_info[] has only RX_RING_SIZE (256)
> entries.  The index is then used to read rx_info[entry].skb and
> .mapping, so a descriptor with the upper bits set makes the driver
> dereference whatever follows the array as an skb and hand it to the
> network stack.
> 
> Drop the descriptors whose index does not describe a ring entry, in the
> same way as the other error cases in this loop.

Ancient + PCI device. We can assume it's both not used by anyone
and also not malicious in the first place
-- 
pw-bot: reject
