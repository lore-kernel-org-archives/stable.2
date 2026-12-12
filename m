Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071978;
	b=N8SRr+FEHJawyZx7j0wJzDycgnzyBW/yLYB886oG7ZDeJxZO/rF4fpdiH4M8x38ciXRY
	 xRdsh3kPmqbNvk+hgfrsNscacqp1FEanUqrWoYxjdXEAU7ye8JsbyVQ1Syr0K95MhfiNO
	 jsYLy/0qhULF9zGS986mm9AzbRpU67oNpvIMsKFPR/tr4cDVWbKAsYMXIsV6JtCYTKjBV
	 I4jHtSy5UVt1nisRUFdLKIhH+WlC7HEEqbiAPA5x39/YeKRPp+iIhV5HvTgKo0vr98a0g
	 PZPqzuKYvq11983ZrIvzrfr0lC3+2xL8E3+xCxLBm1bqsoX0gP1Ut9UAHaTDPBiqJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071978;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=QQF4x8AkK2hm1gAwf813ER626Qjc1SOy+27MHHP6e7o=;
	b=hByBcVKWCMYo0jybMq9DQeli7rAxyrqHlBn/7a+D08N3S0FtgLudmaWLVJl+1Jd3Kmun
	 pAP8RQ9vlju/d/254ByTYFHYCK74DwMojxZur7ojARIJ+B6qYCBL8dHfteHNlwqepHsqp
	 Z9skLqeJoaThnaV8hE7N8jwCaEC9Gy3ky4nMVUDNigNSN7TtEwUIMf6u5lw8LOBU4hK1G
	 qFCx2gBmr3YQS7+nHheSpzQMiJieVajn0UrMaFYmdwrqK0ruurcW7Z96tD8lpHabrhfxi
	 wIur/aedKZcDad8AK+RRMx7OV8nfsGVlaJN/5WZAMRBg0wMtvHzzTrsz8JW2OFBp8UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JsyLXYSd;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBD5606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JsyLXYSd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 43A3C1A1A5D;
	Sat, 12 Dec 2026 10:39:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0597360439;
	Sat, 12 Dec 2026 10:39:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D6FDA11ED0C37;
	Sat, 12 Dec 2026 11:39:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797071967; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=QQF4x8AkK2hm1gAwf813ER626Qjc1SOy+27MHHP6e7o=;
	b=JsyLXYSd+V/4WZupYewCchkKvacsETUotQsGmHG3AjCbURHLcydKBN4rbxQePRuI03iFf8
	h6ZQp3iGOcZr5ehVQEAXSDJUipE0kphMAXab/Jzw5okYK7pj7HFhrp4Blr88YBvnSVCFFt
	Y5xGmVnBLmSWX+Hm61aKjfUREx8wisV7sRW1C7uKgNJha+zWhT0FY7ld3HVialQihAXS47
	9M7qCCg3ISzbza2aDvd5ZfuaE/BKfvKG689ey4N3gVsj4tvSk/NZrcx/BMAGI9WOCxnlbG
	ya+2MOjrwlIj4wzK4BBNK5oaDcu8TDgUv7xFueQhxp6A9pACGTqVfNitwaeP7g==
Message-ID: <74cf9936-010a-4522-9c7d-5383648b6650@bootlin.com>
Date: Sat, 12 Dec 2026 11:39:21 +0100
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
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <axU4o2GTunolflVr@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/6/26 11:27, Oleksij Rempel wrote:
> Hi Maxime,
> 
> On Sun, Dec 06, 2026 at 08:09:02AM +0100, Maxime Chevallier wrote:
>> Hi Oleskij, Dennis,
>>
>> On 9/25/26 09:10, Oleksij Rempel wrote:
>>> Force EEE off on the RTL8168h/8111h (RTL_GIGA_MAC_VER_46) at PHY connect
>>> with phy_disable_eee().
>>>
>>> Commit 202fef9bbbf5 ("net: phy: realtek: fix EEE advertisement write on
>>> the internal PHY MMD path") made EEE actually advertise on the generic
>>> Realtek PHY; the write had been a no-op before. On the RTL8168h that
>>> un-masks a latent defect: once EEE negotiates, RX silently stalls after
>>> ~7-20 minutes. The carrier stays up, no counter or dmesg moves, and only
>>> "ip link set down/up" recovers it; disabling EEE keeps the link stable.
>>>
>>> Root-causing the RTL8168h LPI/RX path needs hardware not available now, so
>>> disable EEE for this version. Use phy_disable_eee() rather than dropping
>>> the version from rtl_supports_eee(): the latter also skips
>>> rtl_enable_tx_lpi(), whose disable branch clears the MAC TX-LPI bits (ERI
>>> 0x1b0[1:0]) on link up. rtl_hw_start_8168h_1() does not clear them (the
>>> RTL8402/RTL8106e init does), so a warm reboot from an EEE-active state
>>> could otherwise leave TX-LPI asserted while the PHY no longer negotiates
>>> EEE. Keeping the version EEE-capable preserves that clear path. This also
>>> covers the RTL8168M, which shares RTL_GIGA_MAC_VER_46.
>>
>> I recently got a bunch of quad-ports RTL8168h/8111h cards with the same version
>> info that you report, and I'm using these to test EEE kselftests I'm planning
>> to upstream next week.
> 
> Thx for diving into it!
> 
>> I tried to reproduce this issue with multiple peers :
>>  - Intel i350 (igb driver)
>>  - mvpp2 + marvell 88e1510 PHY
>>  - mvneta + 88e6341 switch and its internal PHY
>>  - mvneta + 88e6176 switch and its PHY
> 
> I would recommend to use some device having a LPI counter, which report
> amount of transactions to the Low Power Idle mode (and/or reporting time
> spent in the LPI). For example LAN7850 support it.
> 
> Otherwise, you will need to attach oscilloscope and measure signal on
> the MDI side. Active EEE will be visible without any advanced equipment.
> 
> See:
> https://youtu.be/jfm0GoPu3jM?si=wHtlgta6Qt2zeJM3&t=1185
> 
>> I tested multiple loads: just pings, high-throughput tests with iperf3, mix of
>> UDP + TCP +  random delays, this has been running for multiple hours each with
>> this patch reverted, and I didn't reproduce any of these stalls.
> 
> The combination of tx-timer configurations and link-speed should be correct.
> In the 1000Mbit mode, the link will be switched to the LPI , only if
> both timers on both link sides are agree. Means, if peer A has short
> tx-timer and other side has long or infinite timer, then LPI well be
> never activated. Active EEE do not mean active LPI.
> 
> In 100Mbit mode, we will get separate LPI behavior on each pair. And
> may be higher chance to trigger something.
> 
>> Any chance the original problem was on the link-partner side maybe ?
> 
> It can be very high chance.
> 
> Other questions is, if the system has external or internal PHY. If
> external, do it has active SmartEEE?
> 
>> What was the partner's HW (PHY + MAC) in that case, and what kind of traffic
>> did you use to trigger that ?
> 
> I guess, any traffic with measurable LPI effects. If you can measure
> MAC+PHY power consumption (or at leas system wide power) it will be
> great.
> 
> Except of this, I can imagine that cable length and/or injected noise
> can trigger some of issues.
> 
>> It's not very urgent on my side, I have enough i350 ports to run the stmmac CI and
>> the eee tests when they land, but TBH the realtek cards are cheaper, and if I could
>> use these in my setup to test EEE that'd be awesome :)
>>
>> In the meantime, I'll keep running long tests with this patch reverted, see if I can
>> reproduce that...
> 
> Probably you will need to monitor link drop counts and any kind of
> packet drops (corruptions too).

I've been running extensive tests over one full week now, 24/7 with traffic going
on with different shapes:

100Mbms, 1G, With different LPI values at both ends, and I haven't reproduced
any hang here.

Could it be that the peer on the original report wasn't sending the wake word correctly,
or something like that ?

On my end, I do see a few rx align issues here and there, one such event every 5~6 hours,
but that's it, no full RX stall...

Can we consider reverting this ?

Maxime

