Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219368;
	b=jPhGxG8i9UEMfcLlkxNNNT+P6xNBxTXFEpNHQpsyIQcyfE6ZbKHVjj1C4bMdaHM0RuJa
	 fxHtsZefWoysy2K2n+NDV/Q9+z2LKLYfCubvabyYsj98CCBmktzatF46b5HLhpUrTjG7W
	 UQfliEKgSldYsOelFmnPYmZeQMc25ucHFzlWY9dE3+c2vpfMrsnHABJFFourXzVKQvOSw
	 8MGGuooUzDba+aSmcC7xCCxGS6yWyL2dnM+MeD15BMV5b+How2XNzsFdAIswdV8y+kAk3
	 ulDXv2KioaSwTV+JQj0yZ0E0lhytKtIm+dzCThw5be2QLjNFM+6ipkPo4CGTzCATRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yx8sSBxbdlo3MOXMgPar30b2NzhX45Srica1gABK5sQ=;
	b=E3LUsiLEQW8MwF/tzV70ZuvuCoP1v4Evly/q4jVpViPYl2IVGI/4kcLvmWlHdVJr38Ri
	 BqFjZ/SYrFqKhxo43+gGg9oBmCUIYnza7Ju43Aqlm7GHev3S7RGwOCXe7Zs1L89/4G3dX
	 D7Vv08ZaDLK3g42X96SWmQ0Vr5wglqJ1Y9mjS2s3w5hWoKe8i84toMH5Us5WMKo1bU74Y
	 1trtaVeOIZ1pYRR6z6E1JUNyaoWjLd7jYr0LDkuDdUXn9PqE12LumxdBGn9vJe8Odve3P
	 xswPtiu07c9S20SCegrqCgGGL6ksW082FJK+5K+3wh2yUZh9BDBdyoJ8CnLexw/N0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkRZoHyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48988606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkRZoHyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDF781F0092C;
	Wed,  2 Dec 2026 13:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219367;
	bh=Yx8sSBxbdlo3MOXMgPar30b2NzhX45Srica1gABK5sQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QkRZoHyh0YE8ppELcngvXAuWQXrXLRGQj39rHRdPcF18sdrkvBhT5Hi+hC5olQ2nd
	 MvmHO7ghNkXiPzn3MJ/qXOOs8OqjL4/YsHyzldm6wcISCKOnDSuIuceLRE9HvgFjVh
	 Mdnpw583FTWJ4n19hM8g2kUoENNtWs1l5U88hDmlJK42IYYatV6hbm0P01Koa7FYG3
	 Ng+MRtOl8ZM/Tn2KCECmkIidXKgBKt3/ZFmCIgQMCu27YR9BwDPRsMmpuTNRB5aMNG
	 ZF9YgDFVO7Twf0Gw8vKCsTsvsKKg5haKLx2DUGPT4szNYbskvd/NgTunKrQfefIy7E
	 vzzOqi2dEVbDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	pkshih@realtek.com,
	phhuang@realtek.com,
	kvalo@kernel.org,
	Tanuj Sharma <ertanuj96@gmail.com>
Subject: Re: [PATCH] wifi: rtw89: modify active scan rule for 6GHz band
Date: Wed,  2 Dec 2026 08:48:37 -0500
Message-ID: <2026-12-01-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130133920.36336-1-ertanuj96@gmail.com>
References: <20261130133920.36336-1-ertanuj96@gmail.com>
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

> Remove the cancellation of active scan with specific SSID when receiving
> beacons/probe responses of that SSID.

Queued for 7.3, 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
