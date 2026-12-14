Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284286;
	b=qbl1GfXeUSMmnSt08QOLKbz7FZPPdP/P6LZgPaUqDuMHuRBl9Njs65OL4/ebR5I41TkP
	 yJU+uMlpm6J9ACvDSHSewAT/EQbVfP4QzjI/Pnl+VwRpasaATGrLJyMZMV+SAHzNai+Kk
	 sbE9f4d3HWltvG0rHJB4b3yyj28Wmf3YcZKjeMRVNE7kOGJvozBW3Asy+4lYNCxgx+Fv1
	 O1+z1PQsp+s3X28iLypeCzUTW2neYdO0KF87kx0RNEcA374NVkI77q/arkKFbnr/3ILBz
	 xtPtQub+ItMzc0C9/sPp4Dxr0ua14fqzXdusDimYf9olLlvdbQzIq/lnLWJhsOhAixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284286;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=N5McfqAl6P3BiFpUHiKr3iVJzqPm+IQvTt2h1pCWuwk=;
	b=S6ZhIPA5Au9ydr7GA1mthq6O671LCHe9GkGNfX3+8ahHpS57dJBvK8GQLIRT0GkdFr9C
	 cvjMG2pCpF2eNcy++l2zX4WSNXn1P1qo8gRZ1AyGWFy01URKt6cvuR2EJhhmpd4V/OzUj
	 d2x2X0xuQJptCQt2FRF0uy+tW3VQoUGJREiDNM+eBsGJqm5i9S3ucJNp3oyvC14mMoaMB
	 aQ+S7W0J/p5wopkFnee7IMGudK2ULVV4e+3Ro4ZYSaf42rG0cfFmXnBP5tbVeSdznt6BC
	 nEuKdcVkCFa/fpm089M49KKivcG7A5qxJWlcq1uaCS+aoWtqQ7JMf+MiHJIxjRXA38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MjFoDgdg;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10463606A681;
	Mon, 14 Dec 2026 21:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10463606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MjFoDgdg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=N5McfqAl6P3BiFpUHiKr3iVJzqPm+IQvTt2h1pCWuwk=; b=MjFoDgdg4qeApNHNYZFhfQ3btU
	eWWRSsZKeauv7bqi9wMO60hYivHN0Cd/OoXuKwtsH1ESsSwBXYII9vfF5y5YRGAKZk2pRJUpai+ar
	CT3t8akh3C5WPwrlDfxSPb3lAntjK4rvuB5uWEfCEEQHO+OD3sQ+UbnoejAySiSQjYYE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdDk0-005AH4-8A; Mon, 14 Dec 2026 22:37:52 +0100
Date: Mon, 14 Dec 2026 22:37:52 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Maciej W . Rozycki" <macro@orcam.me.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
Message-ID: <7a8377d9-41c3-427b-8020-d0c9bce2b334@lunn.ch>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn>

> Fixes: 61414f5ec983 ("FDDI: defza: Add support for DEC FDDIcontroller 700 TURBOchannel adapter")
> Cc: stable@vger.kernel.org

When did you last see an FDDI controller? Was it in a museum?

Does this bother anybody?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

Please do not submit any patches for -net, and stable in general,
unless you have a bug report from somebody who has reported it. And
consider if it is worth wasting Maintainer time for museum hardware.

	   Andrew
