Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123154;
	b=ENKopnL6S42lFldVfj6Y8umSE6J7lchZ0Y0aWoREAasDYeaJ8o5XdaynKef9w7j18zMV
	 dPHuzmTrmsx4cj5/S+OObpPi20qVwHODHBP/snGWeVaMu5pZ2no3cCa4SsY7KP5kkpxnS
	 7pvSvvHILHwafdoaYBBZAucuHTKcPRxee2h9v0MCg5f44kaaTQOLA3AFosgl8ZOkc+VGK
	 2Ono3B6Xbal29BTutYlUjqzYrU/0w3TlZ/gZpMgwc3N6W0uOtgCai1VqKdPpaCxPno0gN
	 6cR7R0okLXnoF7h/sDEDMXXYD/+rnSSsp9LwJk0bJsHiAymLqyfwMPoaQp5fygd+BUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123154;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lKXtxKt5m0F83f0V0cazRrQVgXJBiF3nu1DcoMFR7wc=;
	b=0ZzhvixODAenEK8GAQiuExZXrnoZDA0pBZBGsJZiKX4BOMbrqCzfsxdGj4nz9i5n4ur4
	 zLAKQXcvqm0blnMuiUQfgNML1OJRfe71jqZeZjBWUCT9M9Njq7487YBkRZULn8fNMPawb
	 4x0H/VaHF+fl7NYRGUcdzXiSS+MapV3VihzPV7aodzyzqptaQt0vNJbsEg03WknPpXz73
	 CKzg9wne9z01Kk77ZXTUjgWXXzlHhxfB2SefZZ978CsPHaOZQJUsc/7f2hujq2tK2x5/1
	 wrQ7woX8TyIMVpLPrY+WdspZVCI2CPOmXeOF2S8N/NfCFRRZq8yXUK8seetDzv/cVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="yBvX/t7z";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A42606A31A;
	Thu, 24 Dec 2026 14:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yBvX/t7z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=lKXtxKt5m0F83f0V0cazRrQVgXJBiF3nu1DcoMFR7wc=; b=yBvX/t7zL0hX6Zx+BsssYyfnGC
	VYP+3UclrlbHBUDItIkEIcYhINP9TY7uHj/ywaDKFPVaDpQQpcXTOIoyH1fT8tggOCMG98OVeLKM4
	t1+Uy/kRo6es4G30qUUP3gzoaqf5qEO43CbtGzV8ECTbm71WdxX9ZOazRZ9+rHPpfizI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgjy9-006v7D-LC; Thu, 24 Dec 2026 15:39:01 +0100
Date: Thu, 24 Dec 2026 15:39:01 +0100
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
Message-ID: <604f4fb3-1a87-413b-a4f3-a4eb0c9fa903@lunn.ch>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv>
 <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <a0dfa889-09de-4b78-aa34-af7ab981d303@lunn.ch>
 <TYYPR01MB66032190E7B8C4CE3E4899698627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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
In-Reply-To: <TYYPR01MB66032190E7B8C4CE3E4899698627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>

> What about the below changes?
> 
> It makes two changes:
> 
> Removes the reinit: phy_init_hw() and the ksettings get/set around it are gone from port_start().

Is there any hints why this code exist? Why is a reset required? The
commit message will need to explain why the change is safe and won't
cause regressions.

   Andrew
