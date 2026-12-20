Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784893;
	b=XAqVzDXou6sW+TCeo/0z4Lk5VyYsMCqc0GI+7kSKidj6sEkTNewaksZ0Hc2cM97FGSuf
	 nlfE7SZ3xSfIPt5U4JeMbICyCpq4Cn8l1+X44m7E/eIMooxzDKLGgLGOmcnHL0n0WTJvG
	 qxkZbBjyOPoLwmBcI2Z7fQUCHSaYAkEbyVqNRbOLypo1A4RqilINe/bK+9WFyxtvbgY3w
	 UFvEzc/RbfJmnQMp0Zh4r5uVSIuHwMW49hORt64I+VJhe25oOV5eWeR+mCFHAFgZBD5ry
	 iORXQB2UCJb0kI3NQuKPDB6rRzl8SOPKs9Bm/rd5Ysmvaz2BOpSzvjEVROaMlhYJMGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784893;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NikrIrTHcLp25blYeUSg/p+j3y9qAVW1+URq2C5Pakk=;
	b=zJaOudriJ6O5rGdGpPBnBZrKExUVQmeWfLBOnh6QqliXKGd1Hy6yEsMOf3wViBDypbV8
	 MTtOoWlf4HQIbfSXRu2v8DyhVSr04PJp2cEvTXsARxj3/8AJSNZ3ECWxb3raUb4HnYLqo
	 LRUgvikWcv1XzFVohf/E1rCOAKBGbs4uOE9he9KG719yCR5ze18JM/n3FeAYSxm9osBf7
	 x5VcR96Rh1VrCSwUM8aaegHbC9nK3rA5GBdpU6ueTQCz5Y1tYZetOhAN22/TsjBH2g59j
	 n7+xL012LLZ/TYWP9HARl9Y3wIJL/aZ0R55XvvgKuwpK/uShNZGA3pGqWDQ3C405PJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MJwQY7lO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12F8606A31A;
	Sun, 20 Dec 2026 16:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MJwQY7lO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=NikrIrTHcLp25blYeUSg/p+j3y9qAVW1+URq2C5Pakk=; b=MJwQY7lOOta+fEVIkX9c46ylhk
	vmPdv/B0eFvoJtZXkl0fmYqxj89axG/lVKTs38PnauhF+Fwdm/j6sL8bbHencYX0cLCo/VkL8zU3n
	sUUOOtwu2FeAJJIHXHxx3dmSDalhujRJfHmLuW4qQJBbtlyLAWRy0npVAHMd4shaEXs4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfJyO-006Gkb-Du; Sun, 20 Dec 2026 17:41:24 +0100
Date: Sun, 20 Dec 2026 17:41:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: willie.wiholm@tritechsolutions.se
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] net: phy: dp83867: clear latched WoL
 interrupt before suspend
Message-ID: <2a3455c6-6964-47f8-bdce-12aec2ccb5cf@lunn.ch>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
 <20261220-wol-net-v2-2-d8cf66d9a264@tritechsolutions.se>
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
In-Reply-To: <20261220-wol-net-v2-2-d8cf66d9a264@tritechsolutions.se>

On Sun, Dec 20, 2026 at 04:16:17PM +0100, Willie Wiholm via B4 Relay wrote:
> From: Willie Wiholm <willie.wiholm@tritechsolutions.se>
> 
> WOL_INT in ISR is latched until ISR is read. When the PHY has no IRQ,
> nothing reads ISR, so a magic packet received while the system is
> running leaves the WoL interrupt pending and INT/PWDN_N asserted. The
> next suspend then does not wake up on a magic packet, as the pin is
> already active.
> 
> With WoL enabled, phy_suspend() does not call the driver's suspend
> callback, so the driver has no chance to clear the interrupt. Set
> PHY_ALWAYS_CALL_SUSPEND and, when WoL is enabled, only read ISR in
> dp83867_suspend(). ISR is only read when the PHY has no IRQ, so that
> pending interrupts are not lost when it has one. Without WoL the
> behaviour is unchanged.
> 
> bcm54xx_suspend() acknowledges the WoL interrupt before suspend in the
> same way.

That is something different. If you look at the code:

return phy_interrupt_is_valid(phydev) || priv->wake_irq >= 0;

There needs to be a normal interrupt, or a special interrupt just to
wake the system up. This is not a valid argument.

As you pointed out in the previous patch, the pin is only set as an
output when interrupt is valid. So we know there are no systems today
that work with WoL and polling. So we can restrict get_wol and set_wol
to return WoL is not supported unless there is an interrupt. That
cannot cause regressions. And that will fix a number of devices which
say they support WoL but in fact don't.

You either need to support interrupts, so WoL just works as this PHY
driver intends, or you need to somehow tell the PHY your board is
special. I would prefer the first, otherwise you are just making the
WoL mess worse.

	Andrew
