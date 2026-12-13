Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797145661;
	b=uw0/T/g5S5lak+JdRBYDGxkE8BoYFhbvo1hk/qiCY9gF/7BilUbSbn4P+Ear0RQF9gQJ
	 QTzLIHQurAB82miN/pIcUIidCq2+rn18bsTysN3KpYEw5FVpjpq1yNeFu5C93kLarTExj
	 /enFsKhPanLf9cWMDVpop02Khpy+OwCLSEh0kgQfTSKQbtG/RFbqsCtrgXrgoZ2F6H3eB
	 CkThMR6n1eWDzzgiubFY5eEab9GTWYwQxDtn8JntPTZHOZR/R+ksaSirBD7nj+RU5S5mg
	 ZA64t+L3sxmiBkNyEK7mXiVF0+xZn60iOLrQ+k4VyTx58nabchLQJD4vwrGt0vE+w2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dEBBGsFFPBPmBMNqJ1/IGZl5T5UVacz4Qux3Yt5e2LM=;
	b=1LYCkKrTKyFvf9IDVNjtsVEiYp4dTL74OMUEFVacpLxDWGNiuaFK96xOM3zJ6kyKJH71
	 ajlj9Xjp606ayc+C37zQG46fpKma7F3q4/Zien49QWgOMXSX5Ctn6iaIG3T8GKsqVFirQ
	 +f8Mb5i3u7CD+e4bXNj1GCinSmDseTjJEAwfGp+1PG/qHEGoJnb9KUDHxpg/GOLbdV38J
	 NzK7MvPt3UERVc2vk8d/sYNgY547x4FBtnRZXSar4femPqz8IVtFEdn7ibIbTu5g4OYHA
	 Z6REr7f8zHFbdX5YuzufYP4mIHibEcmOBRI4FebTl4rr2qdjQ+BF42x5M7z/ZsDgihw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FDtamrWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75625606A31D;
	Sun, 13 Dec 2026 07:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75625606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FDtamrWE
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 375B3200B8F;
	Sun, 13 Dec 2026 08:07:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797145651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dEBBGsFFPBPmBMNqJ1/IGZl5T5UVacz4Qux3Yt5e2LM=;
	b=FDtamrWE0q81lL0g+j3Mum8nX3KTnFcpmtmq+RIGj1ABFoOBdKUEA+/Vn1yPnrt3s1ZGsB
	4D53/pOzPvpI4Ba11OBLkVMXRuRelOdQSwQXSqm58tcv/y05flacVhVWf4hWWNxcmHudRq
	SEUXwZmnfxRZ/38KfRMdOZ4oRNBObrjLV7yxbAGE2Fn1u+Vx5DRaHzVJOHfB/F+ZhECJ9t
	uIU0Y49rIhtgH/bvn/5gaFIe2I5LVvzShulaM+7cRf8IBQoL0d0DBgMRfhAKWZbpfigJiN
	4/ZXGXhghdbLpvAvDWRDg6k3PeujgKUQld9VBfRn1U2hKSJnfT2m4ipUdfZMAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797145651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dEBBGsFFPBPmBMNqJ1/IGZl5T5UVacz4Qux3Yt5e2LM=;
	b=JfAieybcNAjgqeZIn/7wv3bOIHg41LMNGIlpe5Dbn054X7gYDP18LzQO/DOJ8hzpsTY2Tx
	qRo7LKnaUjQiSepw2rE8N8WsAYC5Vs03AePGaYi++vHrsUlgWNNH3x1pYla/bnTgO9RjwP
	oRIsXUR6+Ke5+r4LwjUoyLgqGbDRfwQyx9Aq6mmwOyMwa7A0mwhMmaAWmHg/UfxaRK7KXx
	XEI3Nvts7mrRjn3U9huvDaEE4wNXivLdcwHGmyc731CKmERlrk6fZY3CBbzVClUD7yvMTb
	NE7t4NaRBmy13+ZGHWdRBRTQCC9LFo4vP0rDsjfTHiGUvnVvV/9cXFVtHGISCQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797145651; a=rsa-sha256;
	cv=none;
	b=TmsFBZ/jHUv6RJE8sghJ6wA7LSvObCAkVTe/snTQHSwipgoSLjLJA4RtHQ+s8solwW8NyW
	noTCz7yEFB/dBiNSpV1zq3SkoSl9n3p7mC0qMMvOkD4eouaYYHRoat/EwLm3oS9y1jzdp/
	PKAfaazb5B0omGdZ3Wy1ukVEVTSi7xqKQ/egnyO4lTZWXRK19coLGI0tqTBB3TeRdOBMzh
	v/v2MNI63bGAjtoYWS/SNgdtNCXKRBvH++b3hV8iJD0SJyHrw6qy6Df7BbR0Ht1Elezb1+
	ypYVTCZVhECFghlm4Eh0pPqkYpG33ys/UkdAgtWR7N91g4H27gjLXhClkX/JVA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 0AE8A1BF7F8; Sun, 13 Dec 2026 08:07:31 +0100 (CET)
Date: Sun, 13 Dec 2026 08:07:30 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, nic_swsd@realtek.com,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Dennis Piecha <d.piecha@ymail.com>, stable@vger.kernel.org,
	kernel@pengutronix.de, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v1 1/1] r8169: disable EEE on RTL8168h/8111h
Message-ID: <ax5EMlxjUsloEE2Y@pengutronix.de>
References: <20260925071040.2137178-1-o.rempel@pengutronix.de>
 <33b49886-7cfb-47af-9e71-3014ba1b39cc@bootlin.com>
 <axU4o2GTunolflVr@pengutronix.de>
 <74cf9936-010a-4522-9c7d-5383648b6650@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <74cf9936-010a-4522-9c7d-5383648b6650@bootlin.com>

Hi,

On Sat, Dec 12, 2026 at 11:39:21AM +0100, Maxime Chevallier wrote:
> >> It's not very urgent on my side, I have enough i350 ports to run the stmmac CI and
> >> the eee tests when they land, but TBH the realtek cards are cheaper, and if I could
> >> use these in my setup to test EEE that'd be awesome :)
> >>
> >> In the meantime, I'll keep running long tests with this patch reverted, see if I can
> >> reproduce that...
> >
> > Probably you will need to monitor link drop counts and any kind of
> > packet drops (corruptions too).
>
> I've been running extensive tests over one full week now, 24/7 with traffic going
> on with different shapes:
>
> 100Mbms, 1G, With different LPI values at both ends, and I haven't reproduced
> any hang here.
>
> Could it be that the peer on the original report wasn't sending the wake word correctly,
> or something like that ?

Hm, potentially one of sides may have wake time out of spec:
- receiver needs more time to wake up
- sender is not waiting long enough

Wake times are link speed specific and documented in the IEEE 802.1.
Some HW have per link speed configuration register for wake time. Some -
only one register, so proper value should be written by the driver.

Do affected system has external or internal PHY?

> On my end, I do see a few rx align issues here and there, one such event every 5~6 hours,
> but that's it, no full RX stall...
>
> Can we consider reverting this ?

I have nothing against it.

Best Regards,
Oleksij
