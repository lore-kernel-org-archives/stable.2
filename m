Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974624;
	b=hNXqVZdVfhWNl6i4fNXKhzGa0WKedYlPiVO4jjRYoLu+p6W3uNgQvxpOjq/Ud5X6jyaf
	 YdAQuZ6izdzFtvgVhQw5zK7RGEZ5LHYH6xM2yoCQO+yZYTVoJ5XU2DzgHwL7kwptkX3nl
	 ggPyKOqJAgs1Fnj2reHrcSDXGcdpEfcyUVx/ResWQKdMDxDUoAOyQNOpb1XosgCkYmB1V
	 t/sdl9swgF+uzm4IdksPV5im3ybfZvNoZ0JMClDG8XhLYUOwgAHPVOaSveTbQQXVAg6Pm
	 HcChtVH8C+jCmgjXA3VnKWOL2Eyzix4XulcyvN7NdpJFW8Potg+kyPSEELgM3TYknsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974624;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=tJ+7maNomI8Alzj7M7bISccWAd05gmHZVvR2YTVmCk4=;
	b=lNzyeWEfgqiM0H/oov14lP2+JHSd20y+6dkWpVkmWy0CDIrrnmaj5eArLNAohLfg3Ne0
	 UcC5ES/GeSHzubZOmyMf0v7BjrcvNMG79Ad46yWSB2aqyEj/mDrmC1FTlEn7cGfYP87zd
	 ydWLdW/RwCOd0kuzxwV3PzSvob0iosyZ9D+mb0OBPh8J3LMxxYiyv76lZWT0fVZfrqAPs
	 GlAN8oUgH7zEBw9tJFddQ5oR1lHV1ui7fIvIDEijU2Kx1An3W+wRZXWc6esdAFsEcnulq
	 rwZaPN3Ytpu5MBtZrSdrGDDLJrpvjMT389IM0ox2Ky7+rqDCfKYhqZQHeQfQUr0EYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DV0LRIYf;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EA3606A31A;
	Tue, 22 Dec 2026 21:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DV0LRIYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=tJ+7maNomI8Alzj7M7bISccWAd05gmHZVvR2YTVmCk4=; b=DV0LRIYf5qKKzFlcOAEFqDAd/X
	kwTb/F91qAJAvGA65ZYYyA313gR3VjlsDtaa9yfpoFG/BdEqxhGtOHjkDra7+qs35SZ4SdLHYEX5G
	HF4b5g3tWlLc45++tDIgUZHjZgZybqBSjPao4bjjpeq7nAGkhcjlCjMGdSklNeGX2rIo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xg7KR-006dSw-Vp; Tue, 22 Dec 2026 22:23:27 +0100
Date: Tue, 22 Dec 2026 22:23:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Igor Velkov <iav@iav.lv>, Willem de Bruijn <willemb@google.com>,
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	"f.fainelli@gmail.com" <f.fainelli@gmail.com>,
	"kmehltretter@gmail.com" <kmehltretter@gmail.com>,
	"xiaoning.wang@nxp.com" <xiaoning.wang@nxp.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Message-ID: <a0dfa889-09de-4b78-aa34-af7ab981d303@lunn.ch>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv>
 <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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
In-Reply-To: <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>

On Mon, Dec 21, 2026 at 05:47:17PM +0000, Biju Das wrote:
> Hi Andrew,
> 
> > -----Original Message-----
> > From: Igor Velkov <iav@iav.lv>
> > Sent: 21 December 2026 17:43
> > To: Andrew Lunn <andrew@lunn.ch>
> > Cc: Biju Das <biju.das.jz@bp.renesas.com>; Willem de Bruijn <willemb@google.com>; netdev-
> > bot+sashiko@kernel.org; hkallweit1@gmail.com; linux@armlinux.org.uk; davem@davemloft.net;
> > edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; shenwei.wang@nxp.com;
> > f.fainelli@gmail.com; kmehltretter@gmail.com; xiaoning.wang@nxp.com; netdev@vger.kernel.org;
> > stable@vger.kernel.org
> > Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt enable on resume
> > 
> > On Mon, Dec 21, 2026 at 11:02 +0100, Andrew Lunn wrote:
> > > Please remind us about the whole issue and specifically about mv643xx.
> > 
> > It was Biju who asked Marvell, added to Cc. Biju, could you send the reminder?
> 
> As per the analysis,
> 
> " mv643xx does a phy_init_hw(), resetting the PHY, it applies some ethtool settings and then it calls
> phy_start(). Since we are calling phy_init_hw() again during phy_start(),we might be undoing the
> ethtool settings"

You will not be getting any answers from Marvell Engineers. Platforms
using mv643xx have been EOL for a long time.

So it does a ksetting_get, calls phy_init_hw() and then does a
ksetting_set, in the middle of the MAC driver open call.  This pair of
ksetting calls obviously only preserves ksetting.

Typically, an mv643xx is paired with a Marvell PHY, although it could
be paired with anything. If phy_init_hw() triggers a hardware reset
via GPIOs, looking at the Marvell PHY driver, ethtool tunables
downshift gets lost, and fast link down. LED blink patterns will get
lost. Interrupt configuration will get lost. It is a deprecated DT
property, but still used, all values set by marvell,reg-init will be
lost. WoL settings will be lost.

So it is not great to call phy_init_hw() here in open, since the PHY
was connected in probe.  Once connected, it is possible to access it
via ethtool. LEDs can be access much earlier, after probe.

Basically, phy_init_hw() should not be called other than soon after
probe, and definitely not once the PHY has been connected and thus
exposed via ethtool.

     Andrew
