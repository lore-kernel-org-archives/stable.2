Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647290;
	b=Q9jkavzPGpvGIKgAf1c68BHshvsOA8Wx3itE/LTim27Xl+cVjBrXNYmvZRIzFOexYqhc
	 BDFbn29sDH0XcxNYxeZoWwGIfNtpUo+2rhzd54FBcv207gMYQFbKfoIzEzvbZ0rT/S7Zb
	 kT9t5INFhLa+OOXfsBgiEHCgMgJPC0CAtCPafzVgYDLvF99xacFzbMvICr1ke8gp+Hfzd
	 ScqBfjgNp9g5Y0NFmxdEV/U1ZDH9aXe/gDCb64JBhkuk03V16enM6PFleSWIykEVxiCAT
	 w0g/V8vsvxeS0i6XuG2bTp2QeDe+4T55ESKXWFlsIcujKGVxhddf8QVHL1Bm33vdWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647290;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qc7DXEsl7m7V0GUyhSdz08d0V6G2RSnzWIhPGUJf30s=;
	b=eEy/hmWBc4NRxQ3P3o+RKfdA5qCsHrJdPY9xD+sGwqBlhykKyl/noNE15g5rzSDLnnoB
	 puYDpo1GyKB7U8XgNP7uFA/NPXzhGEeBTYJGlLvxXmMLU6MiiJHPWv2WTincM0/jjMlbT
	 lqln+UoTQLojtiyKph1kfjpj+cAnbzdWqYSarm9vBO8vIkpT7Ae0lU2iYEqSWbuphlSEB
	 jXDeCdlBe4XC6L9htDnc6xjSyM3J7p3hmtv5OoR+b6JUgql0tMN7ccIFNvnY+IxQIqbeQ
	 A1CNCQSS5SaUYnQZATeKptlJQqOLgzIZNCRqrvXmcJVsr30ZWkmWNKgWswmMFLHLmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YDeJAsVi;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3892E606A31F;
	Wed, 30 Dec 2026 16:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3892E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YDeJAsVi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=qc7DXEsl7m7V0GUyhSdz08d0V6G2RSnzWIhPGUJf30s=; b=YDeJAsVi2Wy6KlFMzUI0Hh64Oa
	OcmIftqeRP7r5Tl5MgcQo139bKRhFdwiYl/O1RYY6bNzyyi/0F/ay3lXw5uBLCd5+EFq2Cx3ZFCyS
	b3hvrhKFCldS4/RcJfDz6I4CktBTI9P9VDNsglwVW0wW/jX1FMcQHDxAeqH98qg12toM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiwJj-007cp1-Ki; Wed, 30 Dec 2026 17:14:23 +0100
Date: Wed, 30 Dec 2026 17:14:23 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rob Cox <robbie_cox@yahoo.co.uk>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Javen Xu <javen_xu@realsil.com.cn>, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] r8169: advertise 1000/Half again to fix
 RTL8168b/8111b
Message-ID: <5e34f759-9543-4ab5-a70d-e3ae9ef9bb88@lunn.ch>
References: <20261230004233.90095-1-robbie_cox.ref@yahoo.co.uk>
 <20261230004233.90095-1-robbie_cox@yahoo.co.uk>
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
In-Reply-To: <20261230004233.90095-1-robbie_cox@yahoo.co.uk>

On Wed, Dec 30, 2026 at 12:42:33AM +0000, Rob Cox wrote:
> The integrated RTL8211B PHY doesn't work like that.

So it is the PHY which is FUBAR?

This should be fixed in the PHY driver. Please modify the config_aneg
method to OR in half duplex mode.

	Andrew
