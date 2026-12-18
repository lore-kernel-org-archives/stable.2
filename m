Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597848;
	b=FLuBzbsvmXLRBdicqsll1gGoYdADFBfLSMdOwlw1IvoAZ5zt+iCLjVfq69AcpgEp0aCo
	 J4MjHhRf7ciskEGLqI+37Wd6kh3BIA9wAYx+s7RsH8i7dFFYSQFBRZ7ctjRul141ACJN8
	 Cv7WLDe0VpU3W684nC3K3eaaQIqCjP3gYVhp4n7hZKypTxfjrmY90ms0MM1iFS5OTbveN
	 5Bqa4CTdjZ9fLnV/Sf+UePL0wAMHlKqrS22cxghMHx4PBdrf4kYbEVehakwaoZTSXOhNf
	 XVix4aDJJkCFGG1lWB8ocxSx4AkvEC80lRTXhtUbAjShS4dFyp+zYUC/MDKZ29Ox4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597848;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/9VszhCV+6/F3m6TCiNPtQJ3Mu0loRDo/0mtkwb7bFU=;
	b=qT4bAqv3teITVurl4R2GhwFispwn+vGhx1I8sJP+u2nh6+de+nvwl1dc84/IHPBhR7Zt
	 SkXPtCKjHKusfI4UH62jVT6UkNNykslxhd8J4dO3+VM4pRsm4Q9v/Ed8FKB1DretKF7xW
	 ljNH3a0hZILU8YJQf4N5DUR/CJ713EzJ17zX7Is9zlCafdxKiWqg+Oa6GzLaP6nh1Bxdv
	 I8KaJ/R+uC22zPb/NFqjqdTVytIffgoN9sOvembFuFfIrRJ97BcB9XhD5SmxysxU4YUcJ
	 hLprbuEpX0GYbKIO3lC732DTDA4iyXj2GG91kbLM8VlNILJUe+cGcNgj3U8EfCb/9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Y02YmqDc;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD21606A6A0;
	Fri, 18 Dec 2026 12:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AD21606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Y02YmqDc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/9VszhCV+6/F3m6TCiNPtQJ3Mu0loRDo/0mtkwb7bFU=; b=Y02YmqDcQkrCxn4lkr5yWH6pZC
	cgVzsDJUv/vhE1ISPZ7Y94om4W5nRQ4tYRqD4hzOXcTjIOEqGVusgHDmWUL/DMyNSXXlnblUyUPom
	5XnUD9GCFfq5yCiCfAtexYD/DxNgX10pPkxJESDvm7mebm9MtzX1xbaCbj2nm79wI800=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXJR-005tJp-Qk; Fri, 18 Dec 2026 13:43:53 +0100
Date: Fri, 18 Dec 2026 13:43:53 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Xiang Mei <xmei5@asu.edu>
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, co+aeef9ea503bbb0ee@bugs.sh,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
Message-ID: <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
References: <20261218071613.496639-1-xmei5@asu.edu>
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
In-Reply-To: <20261218071613.496639-1-xmei5@asu.edu>

> Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000 Ethernet device driver")

How did you decide on this commit?

	Andrew
