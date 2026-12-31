Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737332;
	b=LRVd6Z4S+3wZ5WIRxbHkBGEIrpkQS2pUmtFbHbQN2Iz7HCy6S1OTsbttOEVlfo6eq0xM
	 NM2HdIl0fP3rZpwhk5hzGe9wj/6CKC+j3KS14T+nt1JdZ7s5K4vFB0R53t5L83rAJAvO0
	 Zp9sgX84QJL9Gl6D0yiZRjX3wva5ntMsQtX6PKQmRNylYru4AAdf9kGSCRknlehXkQ0yZ
	 TwQBQAcniX/Dqlchx6u+kQA6GpnNz+l3t2f3r7so6CN1GyKSiRNOUdPVxmz4uzVOBTFpe
	 kNyWpu8Zo3kcLxVP3qYfOot4AYsvltMlZD0B5gDOTu85UivCvZaPRX5eWce8pZWuUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737332;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=U0NRXMLT8N544cPiTxbUc+BtWhMeMrzcnQlXZ7ulp48=;
	b=HF9Ew7ApM5eXtkIgyk5E/8qpYXUhVgz2UNPWjnyKlJ/Gtw84XtHFsB0EAG+CIdBjoXVh
	 L9ax+icegUpEtmP1CIoiOgyaF7iAvaN4bD/JOAbJziraXkepbG5u+LO0C1D1MVict06mn
	 5atrPTAVGs7ySusiDGYXRUKtOOv8Khg9unBU74KxP4dshJIDXLW50G1CioB0KxnVs2q/H
	 GHWCAqWz6ZlxY9C2ZmmZhRvOyEQ6rvVJ84GeP8xXdPzeA6+8S4qpAL1NuVfa5ha4OR2/l
	 OGXbdJK4YO9ohbMfQ6KYo6iYJbh04g9Rg4jSznYB/P5yqV0c30ExrY+q9svZpcbYd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4btQ4Zy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8068A606A31F;
	Thu, 31 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8068A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=B4btQ4Zy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=U0NRXMLT8N544cPiTxbUc+BtWhMeMrzcnQlXZ7ulp48=; b=B4btQ4ZyP5Gh81vajCiL7P2hSC
	TVDZQbZdUygc+5scQJJG/yd9DrAGkwCpsYBjPlXL5SXeLdY9waEAcIr32gB6aQ/DqukxswjEA0TPh
	R/Xl12O4fJ5lwC1r/3ooUk2maGYCW7Z66lIcmqIww9aQvOOsshNNXvD0wZlQf8aRBOKA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjJin-007kVY-MW; Thu, 31 Dec 2026 18:13:49 +0100
Date: Thu, 31 Dec 2026 18:13:49 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rob Cox <robbie_cox@yahoo.co.uk>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	nic_swsd@realtek.com, Javen Xu <javen_xu@realsil.com.cn>,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: realtek: fix RTL8211B receiving no data
Message-ID: <e631766b-7c20-4123-b24a-4a7af4082274@lunn.ch>
References: <20261231004305.40772-1-robbie_cox.ref@yahoo.co.uk>
 <20261231004305.40772-1-robbie_cox@yahoo.co.uk>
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
In-Reply-To: <20261231004305.40772-1-robbie_cox@yahoo.co.uk>

On Thu, Dec 31, 2026 at 12:43:05AM +0000, Rob Cox wrote:
> Since r8169 was converted to phylink, RTL8168b/8111b (XID 380) links up
> at 1000/Full but receives nothing. The MAC counts incoming frames as
> alignment errors (2395 of them within a few minutes, and no good
> packets). 7.3.11 works on the same hardware and cable.
> 
> r8169 now lists only 1000/Full for this MAC, so phylink removes
> 1000/Half from the advertisement and MII_CTRL1000 changes from 0x0300 to
> 0x0200. The integrated RTL8211B PHY (0x001cc912) only passes received
> data at 1000/Full if 1000/Half is advertised too. The same problem was
> seen in 2019 and fixed in the MAC driver by
> commit 66058b1ca565 ("Revert ("r8169: remove 1000/Half from supported modes")").
> 
> Add a config_aneg method for RTL8211B that adds 1000/Half to the
> advertisement whenever 1000/Full is advertised. genphy_config_aneg()
> clears the bit again each time, so autonegotiation restarts on every
> call.
> 
> Tested on RTL8168b/8111b with 7.4: MII_CTRL1000 is 0x0300, 18096 packets
> received and no alignment errors. Taking the interface down and up works
> too. Not tested with any other MAC.
> 
> An AI assistant (Claude) compared the two kernels' source and register
> dumps, found the cause and wrote the change and this text. I ran the
> tests on my own hardware.
> 
> Fixes: 8a3c76523e44 ("r8169: add support for phylink")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rob Cox <robbie_cox@yahoo.co.uk>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
