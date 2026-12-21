Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847381;
	b=h6IOXXpi3O9pSqN4Jj5zVTvv4tyDhZVRYjLNSmwrScdzfJgYg6Dg4OOv5CDpg+qg0vwx
	 Rg1tGE1csjOWW2a/YinJovyQLSCekf1dfXL752CJTcCpoegsxo9R6KgARumhTxrPjHGMP
	 RcCSZFviKfXQ5jvhgYKIEGwJOWuEU3lLe8Ozd6Cbq2RWPEZx2LksSqHk+9Pv4JkhrTJIz
	 c6oXhG9+mZ/JH3FCUnKpmkYeH3hIETcM/oCGjGpuZhkg8R76M+KMQstmK1K7orNPZPI6W
	 d7dhDghLxCmPBC1fyyGozTl+gg14IO+BnqHopQYdreLgHuNSzBxt6WRa5u6skylapNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847381;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6LREPwX7fZZ56b3Cj6eQrO+sxbHHJk32TGi1lPTgB1I=;
	b=Q0a2DvKTkEiKv3zTHllfmzbL3NVBqg3aldYF1RACjx2UhxGfNwyOQpHm+09jrgF+IXlL
	 X6fJqAlDPMUXYbHvQocOtyUNopP+Dek1yLO3OKEZMQg6IrJJgVzqYq3RrI0JN6jlaOiUO
	 2po2z0G50HbcjcgCZjIN+DDsajcAUBSBhXrehNLWXN9b8GV4rSazD5aKNQLMSdywWXQze
	 EiA3rxW16cNfgnrRuwArodqOhlg7HamkZChk2oKNOVckdW5h1hykHdFgUTw3ofkPO9uaD
	 MUTx0MFYkDOuurn8/VMt06sXxTH7ldnpq0laOE15ijKbdr1iSRQRi6p9M2x0Vu4qRQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=xPxHqWtN;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAA0606A31A;
	Mon, 21 Dec 2026 10:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=xPxHqWtN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6LREPwX7fZZ56b3Cj6eQrO+sxbHHJk32TGi1lPTgB1I=; b=xPxHqWtNePfPoykmjU4GsFHwTt
	vyVWPvAbhgwSSZy61JfHlBwG6j07yvkhwaUVBNUgf8PDBSKSpT9oaRzwawxwocthQFz8vN7N2Z4cq
	Pn2u9wyx6rj+mvB+gIUyXFwGyxeWZYuRwV1UPcET9Ycc9aGyzeUgKaz1HSNisUxrWp1Q=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfaE6-006Mzp-Rm; Mon, 21 Dec 2026 11:02:42 +0100
Date: Mon, 21 Dec 2026 11:02:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Igor Velkov <iav@iav.lv>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org,
	hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com,
	xiaoning.wang@nxp.com, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Message-ID: <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv>
 <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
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
In-Reply-To: <20261221-010353-re-willem-rtl8211f@iav.lv>

On Mon, Dec 21, 2026 at 02:35:00AM +0200, Igor Velkov wrote:
> On Fri, Dec 18, 2026 at 15:06 -0500, Willem de Bruijn wrote:
> > If this is causing real reported issues for this device (only) and a
> > higher level fix has obvious risk to untested HW, then we can take as is.
> 
> The higher level fix is stalled: Biju has been waiting for Marvell on
> the mv643xx_eth case since April and offers the series to whoever
> takes it over [1]. I have no mv643xx hardware to settle that.
> 
> [1] https://lore.kernel.org/all/OSZPR01MB6600327E9F971ABDDDBB70E6865A2@OSZPR01MB6600.jpnprd01.prod.outlook.com/

If you asked in April, i doubt you will get a response without a
reminder.

Please remind us about the whole issue and specifically about mv643xx.

       Andrew
