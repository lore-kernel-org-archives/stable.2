Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300447;
	b=kIdnGdH4Zv8l+TYLZda/YPxpoXbaU7AuENqjYDmNj1x1X+2+UUUvlZnhoVmxi78BItqv
	 bEkQIcTvq3vNeTrSwux8Ev9lyLANlLpnrntSuRcUva+J8gtoOSrC+Qm59HvHsYnK3TC9F
	 VKsV6bm0iCDvwE65Q0jgiTTJ2QTKbR6k/ikWaWKA8x+Fugff9jhQ04y4pgpZj+uuDYBst
	 BrSYNOhJSmuj+MQ6ZBK+B1cfiu6Z+saC7etBcZZWMX8IEZf7dpVRGSYfnRRyZ+LG1c68F
	 PJn4SKFX+HeCffocubA12XIrv0gy8BwLF9uziI3RdKbsg/a1BzZXK0ZkZ3eonwMfVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300447;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=i+HnOYFg1UlUOkMDUENxZFCv+bR6MFxih5vF/C8uJ3w=;
	b=2fy2E/BDGuqvGVeOQ69WkICvhdjF5hnxFG6mLhw10YNRZ9LlYsjZBYIpTPYrpDXclsQC
	 Zms8oP5aoUtMMw1yHPQTEao0KE7OWzrZRZtAfOuOMbL3Fb7xRXI9ESQ4GOgZbWGyqj88c
	 8bdKz80k/EOCJeqisQSVYi8WamOppE1aSE4AI+rEuObpsmGX7z7YFQ1N+r9u095o/n18f
	 h8LIxmyHgI5T3KF1f+iItP5SRsA6qwQO2ZdvxzJHiE5YSAPtgTBHY0xySMl/+0hzFUjOV
	 HmY51a4o8gKbfMjhaBOVNZtC6pWQcPY+nkCju7lwqiibJoZRUk2vspBXH7rfAICMhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HbNJ4t2L;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3463606A322;
	Tue, 15 Dec 2026 02:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3463606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=HbNJ4t2L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=i+HnOYFg1UlUOkMDUENxZFCv+bR6MFxih5vF/C8uJ3w=; b=HbNJ4t2LX2QpLoy+OGBb+iQEtf
	jc8BXfx4O/LzFJRyIJuJdtP6cu5gOzQt/5rs121dDf2G/lzGh8kXGQ7fJ0VsePQturDL8pJdQGFgI
	fk89y+u9rbg3+aGuW4VrBBJZpB31RLsaoycbNy1EgDZ/WAhliBq7sC3FEWr3riiwp7LE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdHwh-005C6d-C4; Tue, 15 Dec 2026 03:07:15 +0100
Date: Tue, 15 Dec 2026 03:07:15 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Maciej W. Rozycki" <macro@orcam.me.uk>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
Message-ID: <70bfa920-c0b3-4524-97ef-93ddbc01dc51@lunn.ch>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
 <7a8377d9-41c3-427b-8020-d0c9bce2b334@lunn.ch>
 <alpine.DEB.2.21.2612142241410.3365@angie.orcam.me.uk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.DEB.2.21.2612142241410.3365@angie.orcam.me.uk>

>  (Of course the submitter may have had no clue in this case, but please 
> consider this my maintainer's stance on future FDDI driver submissions.)

O.K, does it bother you? Have you seen this issue? If you would like
it in stable, please add an Reviewed-by, an Acked-by, or better still,
a Tested-by.

I will say you are a bit of an exception. 99% of these LLM drive by
patches nobody cares about. It is great somebody does actually care
about one.

	Andrew
