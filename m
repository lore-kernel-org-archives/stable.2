Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535913;
	b=0JMDneB+KzozXLEiTNANX0mZtUf9hZYii72g+bJexcFBwIsWQ+ksK17KOgi0muJp93US
	 knv/CgzvJ6Z2ESdFPjxkCoqqk0ZcdC0LshgLuoG+79iCw/tm6PPIasxJD8hMA0TttCa1V
	 7iBH7yzTMPjUcn5FjRrX9ket93+7YQUi44Ldwpd1wdzyKiQUHNjvyBZfYYVJdUiA6ggtS
	 cLBNghn/hIsFH6Aw++E1Hqf5sR3qIj6YF/Wb0xkd5ZBcPsMfzDJ3uVQ/7ezDYQzDTjBLH
	 ad2zqUPB7X5nBBX2RdR80iQMFjqRmdmm7WqR9z/OVQ+L+YwnOFxIr4kUtuHwX0fwjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g3oAmxPsdYYCkFKEXbS/XLX2KacFNMdjw8UKtuBnbVI=;
	b=JFPGIGYRyM7VlwTzHwtXBnOVvSN1wyzZwcKIy4CSGWqzyl+iT0JPJvi+knjN6ioubkkj
	 S5J4dbiTS2/+wNFNxpArmGOCvBe7jmBIMdZapNCPor2aoo7k2zUNQGwyAfaFLDRVAAl6p
	 EtcHdD2KXomXHLJ0YhhZrUm1y2X91S7drDJjZud+hZRWI2jWi7sfAuxcBSJdQKrVWzVWs
	 R92QrVZapBpwKBJSBsJgz8Vo9jLOb/yb/fKvcjTosnND9bStbPpO/53BZhSre9exVn7xG
	 l0YIZmFIS7c5NQXhALH7UjWXvW1l7xnyN8mwHilvaBrmFkcBLGJHhIWmzZDEP72T3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hN/3FKqK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7268606A323;
	Thu, 17 Dec 2026 19:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hN/3FKqK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BF01F000DA;
	Thu, 17 Dec 2026 19:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535913;
	bh=g3oAmxPsdYYCkFKEXbS/XLX2KacFNMdjw8UKtuBnbVI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hN/3FKqKSs7STrN09cRbfSsHSt+KvJgSvPfpXJjoyXIx1i08Ifb6O/o5fgw9RVW5X
	 TicDJFlOiQrlTBSPViu7GAic1WYeZjVau3xO4Ly2vaLUYXDTXJ6aAer4Dkwqs39emt
	 U5RnPRImeBUtBROE2ma69NtrE+SOMhIFC3E9BqelTOKMDK5JpSxUkUGgiuUlcIeiD9
	 EzBarQPcuvo7gDiXdbxjUNxnpvcyo0mWCTldWRCLzKmv802/uCj4jsda9k6Gi8XDRe
	 3jymGEsIABrinA3hIugsWt9oks2/rFzZ1ESPvYRdjwHlAKFxN6CCdskYAqbqO7Y1qz
	 L4O6DC8LanjAQ==
Date: Thu, 17 Dec 2026 11:31:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Luke Dashjr <luke@dashjr.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, Breno Leitao <leitao@debian.org>, Gustavo Luiz
 Duarte <gustavold@gmail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the
 NAPI poll
Message-ID: <20261217113152.1f664bc3@kernel.org>
In-Reply-To: <50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
References: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
	<50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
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

On Wed, 2 Dec 2026 19:03:53 -0500 Luke Dashjr wrote:
> Subject: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the NAPI poll

FTR this doesn't apply.
