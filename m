Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174965;
	b=n+kU+dEh6QhCi7sT7A7mSKiDjbxwbKafzjqirs0CSCHIovXLVNfGy3VOI3OWWARemOLU
	 /BoXcR3/6oAf7YwXkKAh00Lt8rVXV5r7NWNxvRVvEFjGPHSQ5EAA9vcAD1Xlyg2d7eTUB
	 di7WXWd9ErYj/gD46hmlPRC/hhW7Z5brb+wUCdldAYIXMcM/KkGosvHE/BR2f6dtZEkhK
	 UryJNqpwq8IuKQ1sM/q8j3o+0Bl+tIJSY3+46JCUx+fAKjpNrh9xYW8n8RLb5qbkqkpNa
	 e0O+iFfs9c0KE/ujKYBMsM8n9fL/lxbMgJrCdyR18gIwhFC7zrhmh9fG2ajLxY96fHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174965;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s0zghSW7Sa6aPIPeTOF1b3U3efZpf5cmcqnOrkYbdqI=;
	b=M63I6sPKa4O+8B6WpIMqk57TYS80HviIfWLxnVy9LBJNa3bm0OwHQJN74E4LU5IVIYJn
	 VrkDwTmHr4LWiTaGjLmHdCPJ9kzb+TKkFyDn2Yu0a9a9oO5E3/2XXyZUSWmP2Bsb+jILd
	 IqfOl/YarStrSmykjMtWjUIWakwUoGTNGmsMGxzJoJHZqzqqcY/bsg2ZotXPEu7I8GkKf
	 Pjt8pRsJi7MiYnwJrXQoMWlqKiX5p9Ja/lqi4T2DMI1FLqPpBX0g0gc+OnF+sNZU9qAP2
	 rtqwqNLZK5orDHm+tjPWQOu6B7pM99dh+sx6WBqxvFs5yOXMUEeREYK8QkVFrQ7QS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=a8hcuTep;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B69606A31A;
	Wed,  2 Dec 2026 01:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=a8hcuTep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=s0zghSW7Sa6aPIPeTOF1b3U3efZpf5cmcqnOrkYbdqI=; b=a8hcuTep0VGHc5BW0JyQxKzYD8
	/6dgM9tP61oncimXNUMOOZMLuKuataAC454EgffHm4GsCzepKCRQ+oVpp1GqjA9Nb3HY09R+WEnp+
	xxKR1WzKHpplHyxl1LjP5bvhv9NyVwpvd4pTqqhqf/n3Jd08EEUbV6xLYYgKTSPu5/jE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYZ9j-002j1m-J7; Wed, 02 Dec 2026 02:29:11 +0100
Date: Wed, 2 Dec 2026 02:29:11 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Wiholm Willie, Tritech Solutions AB" <willie.wiholm@tritechsolutions.se>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH RFC net 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Message-ID: <538ae920-2aa5-4b86-94f8-8b716ad59588@lunn.ch>
References: <20261127-wol-net-v1-0-769a2aff91df@tritechsolutions.se>
 <20261127-wol-net-v1-1-769a2aff91df@tritechsolutions.se>
 <8abecae4-8a6d-4608-bf97-45423d69541c@lunn.ch>
 <MM0SPR01MB62788E40E924E4B7BF92EFF76F94F2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
 <fc0234cd-f01b-4e9d-b25e-e496b95ced55@lunn.ch>
 <MM0SPR01MB627881224EA83DA8251516DA7F94D2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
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
In-Reply-To: <MM0SPR01MB627881224EA83DA8251516DA7F94D2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>

> One last question: the PSE GbE INT input is active-high and the PHY
> is active-low, so the PHY2MAC_INTR_POL bit in GCR must be set. On my
> board the firmware does not set it. Should that be handled by the
> firmware, or can it be set in dwmac-intel for EHL?

I try to avoid any dependencies on firmware.

  Andrew
