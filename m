Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851287;
	b=bsG/80BfQhSMM6E8gxXwA9nmviFoQMRRXVMiPr1LDHus1YabrX/yAwerRr4skLBA4XeJ
	 y56foWawd71hPm0mo72VDMXk9inpQW+wLYbouX1pYtgsC2eZlualZE4yO8h0QozKqdoh+
	 7FqBRWlj4NNfnolw6c/CrCweLmkW6rRCN4Gjm/Ye4vYXUtxh25ZfsJ6FDiOw/EAdBGL5s
	 uTZU2yl8w8itVl5gxU3vm1hgvmEA6YAn/Qk7EYsC0QJH+nCCBPU4ZVvMlso6XIfAABrDo
	 2ncOLXwSd55wjo9OsDmzDeM1SKj+d4qP7lWRNlpO3xVaHYiYg+CeHmJ6NrxsuADik1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x4yYd39ba6ei813zTodZEubMJiJcrJPrebudb7IRBMQ=;
	b=LT6d7te4AJ/SsukfVRPxZZtow7jOoxn4QWpbOOFSWWe6ly9cWUMMQvTnbtqJmSVMfzsZ
	 8N7I5QEq7AGXhsfFEw6alqUXRoNQCBZTKDGGBqfBwQkajygirwPrxzxoVnW9djJv5mjf6
	 Aq5DPylQtr1cA/ECK3bIVXh+PkDZFchnePp0AHtSgxUDzDU8yO3LOKYeTbtdPw4KcyxX5
	 vbd8bx7D5BpC4YVALzGqzc+m4undH1gWA1sKwFCn3DZg6tQHITD/i+l+wxtsziZXqefe5
	 N9O8GJi+pRWRRaXvflRzonlw4lzGBqNaEsq6cLVzERDXXj9yVFhgNwkOlvw77s7TDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeTRIbbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDBE606A31A;
	Wed,  9 Dec 2026 21:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeTRIbbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3081F00A04;
	Wed,  9 Dec 2026 21:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851287;
	bh=x4yYd39ba6ei813zTodZEubMJiJcrJPrebudb7IRBMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XeTRIbbsIoyMAiLeKR/dyxy5c817oI7MMEFv9om7Msv2BXhF1WsGUPiAwMZwXE0Wc
	 6ThQjO6yzf+kJWJONmFJPbs73Tub6y1BSrG3fRf4VvnsogbAtgILyF9npHx5vEdUms
	 UU28o4xCz0ekyqVJLkQHJQBYIebgb0cCtEhNXHs0S5tw7EA3PzAGz+MgREw1b6YrNI
	 pxpWQOm5uVcLmJjO/8PXJBvkjjo5tpp2koYe5/uQGJUI44NEVsFJlsJKRQVJkO+ztt
	 B8JzQ7tXnetftHX07nkZtAOoMiiiJbZSsdPrOggMQkegchV+HXrBdo3vniiplFBFbY
	 a5x8a47whuO3Q==
From: Sasha Levin <sashal@kernel.org>
To: Simon Horman <horms@kernel.org>,
	Ivy Lopez <skunkolee@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	ionut@badula.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix ioaddr sign-extension causing ioremap() failure
Date: Wed,  9 Dec 2026 16:21:08 -0500
Message-ID: <2026-12-09-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
References: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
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

> It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension
> causing ioremap() failure") in mainline.

Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

> Is there a process for forwarding someone else's commit to stable
> without destroying the attribution?

What you did here is the way: a mail to stable@ naming the mainline
commit. We cherry-pick the commit itself, so the authorship stays as is.

-- 
Thanks,
Sasha
