Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105733;
	b=oYXN51f7mJd+fvEtdPV7pHjP+dV1zHsZzWaW920ho4NBMAydIUAcijtXeyQEKg6Nisjw
	 nJmYSf3eJeJRQKEO/iBmGOIz4iRJNHcv8BKi2L0svMpokD9+tI4lzmM9Xf09C8ikgOxg2
	 fWpXyJ/yhdgPBsk6uhhHIPcrgxwKFmaYVmLMxPFOJbmYwZE9Zv7koAiYwbEMc5FtKMPA9
	 RUWMA5NARm4woU0uE5p/ElFwvYJcnPoBLYYZVpECyNWN4Ik6EhEBEGL9SYIgdRQj14EiZ
	 9qvqkndYsnp9Rg1qMyKeii7bYNUqGQ7rhgIH8NwtsyOGHy52SoauaYWZ6KArs3UDs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PzilpI21eGdvXstRbRSuOpeKsryll7N3gxU/Mru9OX0=;
	b=Bwvdz1X4pjeqXiTDeiuIb8WRfEpWGI5x8B5SOMlteEcjBr+bXsBa9dvxdVOGwKGRS73V
	 a0wWMj8+CsCoBA33ofaRBbYQku9CMEAijeRq6H1R7xO/vPwORMZ/tRzOQ4BBl3FQjECxc
	 G7YoBFw1lOtaL3kVXvYWWSm2BwA88o9cInoFnZw0f4u5rmqh3FfGGVdbzP6lbM2/KN+0k
	 7GXvQm84TTGf807H15IFGTlybhMvz7935S8VNFsyxAdCDWgE000TTEEuHHFqQ0oCgvCx4
	 simbMTA+/nBar8YBZYTS/Oob/POollzP9SwmBWop3VmlnJMFiW6bP2jPeQvfWfO8RUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l82RFD05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D80606A335;
	Sat, 12 Dec 2026 20:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l82RFD05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5331F01565;
	Sat, 12 Dec 2026 20:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105732;
	bh=PzilpI21eGdvXstRbRSuOpeKsryll7N3gxU/Mru9OX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l82RFD05SN1xHoi2dOY1x+w9Jp2yf/1T2es2bOUdfgbHpNFOG4scuwYrYeDhMpsWD
	 vq4NOMeymUnumgVUfQwvxN5xhnsu/q3WwWGbSwmBU9Lh+/VvJfUKFY/1WKYT9bWssM
	 SOPw54oSNBV5w5VV0W1IbpxGgVWp5Dq/7r5CXZWcJ2NserkIvE64ewCWG52Dd754mD
	 bjVazLU2Lv0dTpA1Y/SrsLZgqJ+QXk130uN5FH1m1hFccbKlvx9zLxFYj9CcIdAgI7
	 WMjZzYHpncqzn1qu2OXLDitR9fzubuJJ+CqnOz9kIEil8pBaWuw8p+N1uuK7HaBbi/
	 MxQeb++1Zbavw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] xfrm: xfrm_alloc_spi shouldn't use 0 as SPI
Date: Sat, 12 Dec 2026 15:01:46 -0500
Message-ID: <2026-12-12-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-xfrm-spi-61-v1-1-5aa993f62c1c@certik.com>
References: <20261211-xfrm-spi-61-v1-1-5aa993f62c1c@certik.com>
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

> [PATCH 6.1.y] xfrm: xfrm_alloc_spi shouldn't use 0 as SPI
>
> commit cd8ae32e4e4652db55bce6b9c79267d8946765a9 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
