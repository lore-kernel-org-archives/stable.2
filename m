Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783671;
	b=o7G/jEcOP0ZOMtmGCveCRQLtvexlGakvfemF/YHbi1yeUB2ppN3d80bSVlKqU9p3MAgJ
	 EMNpnXAtL46CmhG3YsDmyuYmwVxmmewXl46VeoQlF8B3XkUs+cBmKvwvH+26rIWPq6BRF
	 zlH4Shifb6OBQazdSHF0t6n3D29JWKVRARilGhfteWyYPnvD+XQNkwoHmjDkzXyh/FCVJ
	 dI/w49xoPtKQNlgFbw0sE2IfmE4MdC8w9CWyw1tE73LU9QMY05EwW12lXtOlXQYKPFBFi
	 SDBTfWc8tosnMA3Cn/oOGn4qR0tMxQ/XNzLBL3a5divbK85K6JIZb7uqb/ZWmxrxRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783671;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Aua1cXHDyXTw2eKqAi1Ix1X7AYTjeIAXSG0xfguMbik=;
	b=UtBIIvgkpY9CiMtj8MJVaFRQnH3XePVVIHaK8JnAKy7Yq/vlpqu3aGpnpPO57dNH0V+J
	 hYn9ncSb7L5Zw/f+3jmQv8q5XbP7FRH7SiVRt4t2BY5wEeYE71ukLmuyZztubDFh184yU
	 WEm/KPo2k5ntp6X2po+GHSkHcjWPD+yg/C0QJz/CLvr491cakmUWMmftMxomGSNv9QGXo
	 sSijAJ9NC6L3OeZfOSg3o4q+pkiBCmmZOoNIRCRPUNkk4O82W/tuzInpM06ehgrxfYMpu
	 kpLcyTG9StMiHCH657BkAPaQ7fX9ihLzlMY6I4kf7MzySRQVRuZXqzUhUMexm1s4XEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=2AgvSynU;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EBE9606A325;
	Sun, 20 Dec 2026 16:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EBE9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=2AgvSynU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Aua1cXHDyXTw2eKqAi1Ix1X7AYTjeIAXSG0xfguMbik=; b=2AgvSynUjaQ/Ns2hX+XT+wRbGo
	Ry3JFfjVwjqosy0jVytA+BFuc5w0p6R6ISGi2tJxSmhZAiyT21WSvvNELov9FRhSIaUbIg8YkNAnV
	J2sO1HOsw4gPvIFCBXSm6NSNw+ENDTGiKGwCZNi8RuJr6mhFKRyVYNOzc8R5j2A45/NE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfJeh-006GWw-8o; Sun, 20 Dec 2026 17:21:03 +0100
Date: Sun, 20 Dec 2026 17:21:03 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: willie.wiholm@tritechsolutions.se
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Message-ID: <25273d39-ea97-4556-9d80-48ddc4d6db85@lunn.ch>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
 <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>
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
In-Reply-To: <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>

On Sun, Dec 20, 2026 at 04:16:16PM +0100, Willie Wiholm via B4 Relay wrote:
> From: Willie Wiholm <willie.wiholm@tritechsolutions.se>
> 
> dp83867_set_wol() enables the WoL interrupt in MICR, so a detected
> magic packet is signalled on the INT/PWDN_N pin. That pin is only an
> interrupt output when CFG3.INT_OE is set, and dp83867_config_init()
> sets INT_OE only when the PHY has a valid IRQ. Otherwise the pin stays
> a power-down input and the WoL event never leaves the PHY.
> 
> This happens on Intel Elkhart Lake boards with dwmac-intel, where the
> PHY is polled (no PHY IRQ in Linux) and INT/PWDN_N is wired to the MAC,
> which raises PME to wake the system.
> 
> The firmware on such a board (congatec conga-SA7) sets INT_OE

Does the firmware have any ACPI properties which indicates this PHY is
capable of waking the system?

	Andrew
