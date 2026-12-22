Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982523;
	b=ECbuBLux0COhMdAByj+Tc3/tC8cVtu5CTp55+buWaPWClGncw2nMx4iU4FXniy6XR0AY
	 dvgRkEKKHejVLtpo+rqQy3FlSUcWnKYXlWKyxJrdR8t0WwdgTKnMu8ZB0YZPHaVrW1qm7
	 FtC1i+LMuGFAIBJ6h0VBvSrzUUTwko4laxMJHX3xvr26Wwij7vVETwxKup6x4/f1N9iH6
	 8P93wHA1YDCKeNgcXQ/5A1hwQcb/AwQZZjlr0Esvq4HOGsntxHq4u0BMT039DUTQvALSm
	 uFQ8sRJ3RPp5iZO8qbwx3IqpnhUBtMqgogCCaNm8ZG4vmXR3G69ShgMyAZ6kkw8YKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982523;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D5mdrGCjIpLo+Dui5XmXQHqJyDI6zBWKlxXcVbnYviM=;
	b=kPDcD+aknO2VqBEcpMtg31vzIa8TiovAGC6Rc/2nyJdTh70E5bkR1vcGf++NJzKp/zp2
	 9HV/qUY3PmLTIxjXcXt0QzJfBEhDffyA4XYxxd5B/8/D/prtB9ReyhTspdgI9Ha7HquxG
	 ON8Ukhmi0rjAHslFnYE7t/vb+0Cq8pOkdkH1/xohZxKRsYb6NFRmakPILQYaCm2FIbMBP
	 uMWFCjId0B0X9lNxXqWcIKTmzARaFQMODSEAzgAi8UcQhLrjr9014cYZasYWPd5m6ECvY
	 vpqf1jnXF3kJGJUk04AvliRjTg1sLqbhjor5xa8M4Rpvk0KZ8Zu6R/CrZPBpN1W5wDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVL9rBq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B175F606A31A;
	Tue, 22 Dec 2026 23:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVL9rBq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD841F000D9;
	Tue, 22 Dec 2026 23:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797982523;
	bh=D5mdrGCjIpLo+Dui5XmXQHqJyDI6zBWKlxXcVbnYviM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bVL9rBq1tsBblnDd27muN2mZjY0sO4U1qeiGbHIZRJ6zVjYO4MDeQcIiEqCdPEWIB
	 CoxHptP0uNfaPM9AIwLuRYiOiB8ESz+jsH/cBn14SF1eKFzqtwQ+ANNvbJDoBm72ff
	 41xcyVrNC+1Y2fh1LeDQjS+rM79XRWVMTxJpq+qDJ5KH9Kf2O7E3qg1cNRmV6ZSt0a
	 mXSRNE36YdHnNiO4wmipQ3j9jwHCCUgRz8Dx+xwk9ULl2ZN1f5b1z5/+YltGelFrvM
	 YPYogokXmTNCyHkO48rhLSfo0iQNmM8kGzfsjfvyy/ZQb/55iKPjGRrw4sIOL7e22P
	 CfuoRQhrIa3yA==
Date: Tue, 22 Dec 2026 15:35:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: David Dillow <dave@thedillows.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Lin Qiaojie
 <linqj@xiaopeng.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: typhoon: validate the receive descriptors
 before using them
Message-ID: <20261222153522.6523ff9d@kernel.org>
In-Reply-To: <20261220060905.1692872-1-liuc63@xiaopeng.com>
References: <20261220060905.1692872-1-liuc63@xiaopeng.com>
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

On Sun, 20 Dec 2026 14:09:05 +0800 Liu Chao wrote:
> typhoon_rx() trusts two fields of the descriptor the device writes:

That's fine, besides its ancient HW, nobody uses it any more
-- 
pw-bot: reject
