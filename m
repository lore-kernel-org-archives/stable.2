Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783197;
	b=KMWGCkdnUVWQG4Xb8Fc8YNdyny5MIKa+7eUlNCviZL2dgO5u9rvuVV6FCkxTiq5PZd/n
	 Iyl9lRvyZcMwo5YdNvPxmTZhwNCGDiBZimqhJV28Es72EOheue3xjBaoxkELjQe3M+sTx
	 GlY6MVIpaUFCizdx+DmYpY6FF1MRRPsQfJl/QFKtWLU9DYDHVG2cE34p/TZwySKzF5HZH
	 0y8jUMToYEvuce3LDRS5Eh0L7T5uuozYhBYyPw25kFSo5d4JmT8+uHlnfmjQpoQgosBcQ
	 N77qlaSmV+eJt2IjY4rkp1iqKfb0DND5SQ6eZBQ0N+7epuiSedAZD+MJc1ae95CTyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783197;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LRF4bFBD1IHiU+7ucLpxEok3aB1ia2Vz5As5qSI02EE=;
	b=NVELB0NkTRgOKs2ptZ+1TRnSXsmpGAsO6Hj0p2w7AlvmTByMxD1CvchyCUxfzNDrwBLI
	 bTEcF+W2Na1i49jQZ2TX8RprCjMmzC9aytHKI/xZG3V8lccr+7PKuEHwshOD7Jgs008XW
	 xnxWrdcc5McIipJhKx0QUM/VjZBVZq+UbO+ILuT/ug/5/ZyO7q3BjRh1kUYipjmRKSlo8
	 n7mvi69gbbLlniO863f/1xZ9dOBeSv3O/Q2XDQCVXafmdyDIiC/runQ85XHGaupcmVQsc
	 qF3Q4Xi8ruELZXJ0NnajKS7X75xc1m9Ezk3w3HkyDiLOG/GQxB0YVoZeFIH9d749FQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zmwyNKfN;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E368E606A325;
	Sun, 20 Dec 2026 16:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E368E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zmwyNKfN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=LRF4bFBD1IHiU+7ucLpxEok3aB1ia2Vz5As5qSI02EE=; b=zmwyNKfNYOxQ1NSHJ98qA5aDcZ
	tdBpW/B3M3fSL8742eK222sUCRemz51T5CXfmRDx7JzV41+McYcIP2jAYHBtc0r8t+ISvBxjpW92G
	BnU9kt7qoUaLNwrmOHVlrFX6SYgBWIxR3mVbNXzFlc5tpVGXU0odV+GXHWn0M30yvIjM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfJWy-006GPc-T2; Sun, 20 Dec 2026 17:13:04 +0100
Date: Sun, 20 Dec 2026 17:13:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: willie.wiholm@tritechsolutions.se
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] net: phy: dp83867: fix Wake-on-LAN without a
 PHY IRQ
Message-ID: <ae540442-26d8-4e31-8c2e-d137d01197c2@lunn.ch>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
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
In-Reply-To: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>

> In the RFC thread Andrew suggested exposing the PHY interrupt input of
> the MAC as an interrupt controller. That would solve it for this board,
> but every MAC driver used with a polled PHY would need the same, and it
> only helps when the PHY INT pin is wired to the MAC. With a polled PHY
> the driver would still enable a WoL interrupt that cannot leave the
> PHY.

WoL is a bit of a mess, Russell King put the infrastructure in place
to make it cleaner, but there is a lot of legacy code.

What should happen with new WoL support in a PHY, is that the PHY
driver checks if the PHY can wake the system. It should do this by
calling

device_can_wakeup(&dev->mdio.dev).

If that returns False, get_wol() should return that WoL is not
supported. set_wol() should return an error.

https://elixir.bootlin.com/linux/v7.3.6/source/drivers/net/phy/realtek/realtek_main.c#L958

In order that device_can_wakeup() will return true, the driver somehow
needs to determine if it can actually wake the system. For DT systems,
the typical pattern is:

https://elixir.bootlin.com/linux/v7.3.6/source/drivers/net/phy/realtek/realtek_main.c#L756

	/* Mark this PHY as wakeup capable and register the interrupt as a
	 * wakeup IRQ if the PHY is marked as a wakeup source in firmware,
	 * and the interrupt is valid.
	 */
	if (device_property_read_bool(dev, "wakeup-source") &&
	    phy_interrupt_is_valid(phydev)) {
		device_set_wakeup_capable(dev, true);
		devm_pm_set_wake_irq(dev, phydev->irq);

There is a DT property which says it really can wake the system, and
the interrupt is valid.

Since you are talking about S3, i assume you are on a less advanced
ACPI system. 

It is unclear how the WoL mess will get cleaned up, many devices
report WoL when in fact it cannot actually wake the system. It could
be tests like the above spread into more PHY drivers.

Even if you don't want to add interrupt support, calling
device_set_wakeup_capable() on the PHY device in the MAC driver might
cause less issues in the future, since you are marking the device can
somehow magically wake the system. But you want to keep it narrow, to
just your board.

     Andrew
