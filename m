Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783419;
	b=QHOoLeyZ9A/brmUgXwhqqgStfLFIST9JXENT/6A2E0X4tVKn3SIMXXXmhYobg4NqFXlp
	 0cTPhUEGg2mYLczDUvG7AOqCjwGcoXFDQjLQP1sP0R1zcIYA11GBib5Wv5PhpOV2UURmw
	 xkr56xayWELoO+iJavsQhXhtFxAMIDYT/JjCS47fNzrlhkk2MvOiCb2wCcL6R2VNysrUI
	 RVjHrWwqRUOWo1lk2BtvwTwnBQeJH+TKWnpmhPCib2GMQEQvc+wjit8kC7P/UmIWRSD1s
	 5G9kLFqlOxVEp7ZeZESHukSL1PPnrzIHXEshfvJGu1m+DahJPedjUacqrkrhI/xb1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783419;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Sm1YHLKXjIK2rGkHMAvBwbTLZqDrNiWDsc5oI4YtjyA=;
	b=oxY7FuJB02G50KRPxjZ5nD7fI3+MWi0E3FhMLH40zmMSKFqgPHU1sRScOJiu0t+2fbtc
	 ug6xOk5ZTixnzS9Irv/EAeRLFrP+exsJDPXQgQZroMNKRa8DxNTMMjKOoMe0fh+2qAy+g
	 R3xVMvYo69839BT/dcLnD2F5ZA4vIPSekEVJzKxBTgx6wnV3YCmpX2OJYM4IzXMNVRNFM
	 aN2bO1iNwNCFWz7v4vTEXISsQFQPhqz5QgjQIbVxgchNf5vCOCiNtTSSEXOzVLhKhzXru
	 Wvi22cVINbTNV/Ug082kUFyhXLz8hhRjWjLovUO3w7oEeY0TSxtOTx/KHCxQiy0tTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=olllmEei;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6299606A31A;
	Sun, 20 Dec 2026 16:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6299606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=olllmEei
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Sm1YHLKXjIK2rGkHMAvBwbTLZqDrNiWDsc5oI4YtjyA=; b=olllmEei9svYVbWUZb2V0vim8s
	tJIpR8396+GIHCM+joR7+1U5VE1/NxL6FhBFLfmiIeNjMwGdGF8H9+RUWv705cE3qLlw7MFSYjI5s
	vVYBMkOBWk1XlJM+OXfAYkLzx6FaHlcaaJKXPVZqR1Qv+9mkDonmCZe4Z89N88OmjyIo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfJae-006GSj-2C; Sun, 20 Dec 2026 17:16:52 +0100
Date: Sun, 20 Dec 2026 17:16:52 +0100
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
Message-ID: <f1ab4fae-e0f4-434e-9f48-7c9cb081284a@lunn.ch>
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

On Sun, Dec 20, 2026 at 04:16:15PM +0100, Willie Wiholm via B4 Relay wrote:
> Wake-on-LAN from S3 is broken on an Intel Elkhart Lake board (congatec
> conga-SA7, dwmac-intel with a DP83867 over RGMII). The system does not
> wake up from the first suspend after boot or after a link down/up, nor
> from a suspend after a magic packet was received while running.

This never worked, so this is not a regression fix. Please post to
net-next in the next cycle.

	 Andrew
