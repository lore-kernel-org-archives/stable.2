Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763204;
	b=dUVtEujZxd7g5iLJUHtnCkdMqIZlRtlih2WfaqHlEzzuVQFz/SDosBagB8og7l3siK0R
	 c7r+p4r1FOqH1p2kx1CRckiuWQzkZ364Lew3G7LgvNEXhAmRUPc3CEq0JLTSFsDtu5W4t
	 mf5CPp1mRTEgnc872lU7yiX7/YXmjIEhQ7lJb+kNCMiZ7ong3cjqMJhRuiLKzmDUfMHDs
	 2VpleAJNFqBfElYIOQdJa7WRxa3w+Derjr/iaLCqrwQUEKXZE7pmKNSg/BOYbKs4WxwSi
	 8IEt5VQkI18hkexDf5iXcGYQ33NsAxBZdPHzreUJGDEahJBJfNapMfCpFEEObKeuV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763204;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wQLpuAWzcUnCq4og5g7aIpmn5JmLbsbjnLGu0LZ9V5U=;
	b=DX5N9WW4rKuojKHTK+ttOLKAb1WDhUDg9SUloJIz/H66rZSeOo5jGig8qqNgPP4/4YhM
	 ZNayKXSxOocLRIFl7o5LRdgq+eRpfYZE7elCIEGflbYOtrX9suuhNGI7KBKNmccAmwWlo
	 33GS4b2Rh61x4fZlrJP4c0+ZR647hOtDQY9o7Z0KIUJLLYWzXJRb+avJnny7fscw52aVN
	 Vq2T2umF1UTvh8GRKiXZ7kKP0RtYQ+1cx2ynwRvsj/6VV19ov4cBj9L0/g3nuiBv9ribS
	 hyedpiZlgIGUbUMqsQVgIUz1KcLc0X34WdVr0qL5SYiLP2fMwSc6K6/l1p1flxDYOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bDSPUYSz;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ED7606A31A;
	Sun, 20 Dec 2026 10:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31ED7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bDSPUYSz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=wQLpuAWzcUnCq4og5g7aIpmn5JmLbsbjnLGu0LZ9V5U=; b=bDSPUYSz0/ZT+pCCopfuVIlXe9
	jzEuFlCg5OWnUZG0PPTY9wkmPmeXH9PHEh4adHx+2OmyGiFlTqw0O4Qz8NEm6V5WRBLiLkV0IBHo5
	LaDpzcXDYQFNawgGyleFBJFRV+/1cvkROGBUfhBweiyBqyaPjLT+T/CGYFAtzrRFY8co=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfEKZ-006Dlo-3o; Sun, 20 Dec 2026 11:39:55 +0100
Date: Sun, 20 Dec 2026 11:39:55 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: matt.d.place@gmail.com
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Oleksij Rempel <o.rempel@pengutronix.de>,
	Florian Fainelli <f.fainelli@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: qca: ar9331: write MDIO_CTRL lower half
 first
Message-ID: <6fed4799-6257-4b40-9db4-e2405f86e3c5@lunn.ch>
References: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>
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
In-Reply-To: <20261219-ar9331-mdio-ctrl-v1-1-e0de10fdace7@gmail.com>

On Sat, Dec 19, 2026 at 09:37:02PM -0500, Matt Place via B4 Relay wrote:
> From: Matt Place <matt.d.place@gmail.com>
> 
> Commit d1a58c013a58 ("net: dsa: qca: ar9331: reorder MDIO write
> sequence") made ar9331_mdio_write() write the upper 16 bits of every
> 32-bit register before the lower 16 bits. That is right for registers
> with the trigger bit in the lower half, such as the forwarding database
> ones it was written for.
> 
> AR9331_SW_REG_MDIO_CTRL is the opposite: its trigger,
> AR9331_SW_MDIO_CTRL_BUSY (bit 31), is in the upper half and the PHY
> data is in the lower half.

ar9331.c:#define AR9331_SW_MDIO_CTRL_BUSY		BIT(31)
qca8k.h:#define   QCA8K_MIB_BUSY				BIT(17)
qca8k.h:#define   QCA8K_MDIO_MASTER_BUSY			BIT(31)
qca8k.h:#define   QCA8K_ATU_FUNC_BUSY				BIT(31)
qca8k.h:#define   QCA8K_VTU_FUNC1_BUSY				BIT(31)

I've not looked at the details, but as you say,
AR9331_SW_MDIO_CTRL_BUSY is bit 31.

What about these other _BUSY symbols. Does the same problem exist for
them using BIT(31)?

     Andrew

