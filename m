Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146758;
	b=Fuf5fMX2247kV1ILnSWqKjja1RKNlX5udobKjE7+hfyGKebPhvFhY8qA5ILMmQjEDhXO
	 4vvbGSpeKWyv78FcmWCD4t0F474VOjDKXW35VX+/o/GBi1SqIgVZWL2O/NsR0Gt9xIMCe
	 lTmNcuUDZZ6zFA5j6yUrA08T8X1aGyx/5zowvy3EgtlGruFQ//Zv1yM7L1psN9897F8Of
	 FUUcfSNKZRfVihGRqtv1t9X42295NHZKAygD9ho0FlLFvZ1e2Bx26SxmydWuDDyY2xoUc
	 WuAVtndUXvPqHa6JgDpteq9eNRUiRvGVTvPNmrXVkjR/P3rMNatGURtZwQQqzuVvFqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146758;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aGCgj/7RbDuaoIIgL+SH6LJUFLu4ORBTZ9lNkDw31kA=;
	b=tpBgco26a7g6Uq82EDVisNmPnrK85Zbp2DBO/89f5KwsTwyezHgGcHL9u3Uep+n3Mdvg
	 Yo1miKYlsVJv4qca+ArsoUcsdn2XgZugoaipQL0nuTxYAjSWnV1xREJxO+DhTNC3A6p4J
	 PonWmoiKFn/9ZnD1Xx8zW2o0mcr7Zv18klj+sukiPDFXj8kAz3m6upy4sfpL1Ay/GfpY1
	 vu5JYIgDTPynJ2OMmt+rKeilGUleo5L+r2i7Ir3+314fA6bZyPLJizipeqwnz0GrLnf0x
	 hJNpzhLK6nPa97R71L/LJrsRRdV4Er5XLStztqpdTVPk62NLdELovGsfPPXtHM+pI3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="dQyEc/t6";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5FD606A327;
	Sun, 13 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dQyEc/t6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id ADF121A1A5C;
	Sun, 13 Dec 2026 07:25:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D31060887;
	Sun, 13 Dec 2026 07:25:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4AAC11ED1C5A;
	Sun, 13 Dec 2026 08:25:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797146753; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=aGCgj/7RbDuaoIIgL+SH6LJUFLu4ORBTZ9lNkDw31kA=;
	b=dQyEc/t67gG5iu6GUxCkcfKBN7g8CB2t5xnluhTYcKBqolyrd187axXfttOqT6JPVwHD8m
	tCHAk8DLbkQpNGQZ9R+N8XNeq1AdJkwG1mgNo7BLdPHFOKWcdIG766D97wCGEozl2a4OYk
	HHbDJq2LvnuWyjkCZ2qvkP9GByjg8TQO5yNWFS0Elo7kMXmZWFtCr3dvLcRPUVCDG+fymK
	AKP0meO8hgkLuBOztORTcGflEdCiXbLVLfH1gWVk+/0mcbvN0udd9sGp6o5Zd98dfr3a/g
	rcryKbJpd+Y7KpTsC2OMTAtXYwohwbanTwdKB9u1h9REEQW8C34N9H2h9hjcDw==
Message-ID: <0b4a74e4-5592-4cc6-8369-af4e31ca1f7f@bootlin.com>
Date: Sun, 13 Dec 2026 08:25:46 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v1 1/1] r8169: disable EEE on RTL8168h/8111h
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, nic_swsd@realtek.com,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Dennis Piecha <d.piecha@ymail.com>, stable@vger.kernel.org,
 kernel@pengutronix.de, linux-kernel@vger.kernel.org, netdev@vger.kernel.org
References: <20260925071040.2137178-1-o.rempel@pengutronix.de>
 <33b49886-7cfb-47af-9e71-3014ba1b39cc@bootlin.com>
 <axU4o2GTunolflVr@pengutronix.de>
 <74cf9936-010a-4522-9c7d-5383648b6650@bootlin.com>
 <ax5EMlxjUsloEE2Y@pengutronix.de>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <ax5EMlxjUsloEE2Y@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/13/26 08:07, Oleksij Rempel wrote:
> Hi,
> 
> On Sat, Dec 12, 2026 at 11:39:21AM +0100, Maxime Chevallier wrote:
>>>> It's not very urgent on my side, I have enough i350 ports to run the stmmac CI and
>>>> the eee tests when they land, but TBH the realtek cards are cheaper, and if I could
>>>> use these in my setup to test EEE that'd be awesome :)
>>>>
>>>> In the meantime, I'll keep running long tests with this patch reverted, see if I can
>>>> reproduce that...
>>>
>>> Probably you will need to monitor link drop counts and any kind of
>>> packet drops (corruptions too).
>>
>> I've been running extensive tests over one full week now, 24/7 with traffic going
>> on with different shapes:
>>
>> 100Mbms, 1G, With different LPI values at both ends, and I haven't reproduced
>> any hang here.
>>
>> Could it be that the peer on the original report wasn't sending the wake word correctly,
>> or something like that ?
> 
> Hm, potentially one of sides may have wake time out of spec:
> - receiver needs more time to wake up
> - sender is not waiting long enough

Yeah I think this is something like this that happens. I've tried with several
peers: Marvell switches, mvpp2, mvneta, stmmac, intel igb, but none managed to
hang the realtek card so far...

> Wake times are link speed specific and documented in the IEEE 802.1.
> Some HW have per link speed configuration register for wake time. Some -
> only one register, so proper value should be written by the driver.
> 
> Do affected system has external or internal PHY?

I don't know :( I reached out on the thread where this was first reported,
let's see how it goes :)

> 
>> On my end, I do see a few rx align issues here and there, one such event every 5~6 hours,
>> but that's it, no full RX stall...
>>
>> Can we consider reverting this ?
> 
> I have nothing against it.

In any case that won't be a true revert, the driver now uses phylink :)

Thanks :)

Maxime
