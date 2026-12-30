Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657494;
	b=x/jb6dvKbTJ4V2hBY3CYFbX2hqlhYJghEcHyWcFT1QiHDAAoPRp09k6uouzMgy5/NcTD
	 kwN8ys6wTw45sAypyvJxZaXg/4QITXgR4I4OZhrFNFqVSvrjJ7V7PCIjvjTdznHEz18EM
	 kaQRXBroJkNeHaqFNjtVHT7ZL30rxpk+sqcmMnCvkZ9vgAl8n5DfN+ttrUq90O3+uELSn
	 15SS2/0/bHtCxUN4vb/d3h8zWBSKG13OX96SOo3N00RpY0HZGMQK21cTWYUl71k5oywD9
	 PyVR2NlyL2XvtYbz5DS2v34NszAtn0snkhNq2FO4mOcrECEuQ+o/uJYYklXkXPl1FPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657494;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Bw+hc15EkoLjBoSxEYuw/kIMJGsSbu3i7TGjRGFes28=;
	b=2XYpHyzE6x1vqnuLxG7n6OimTXa9IVm4zpchLGbpqwAUHSHCOvPNCJy3rp/LK3XuzkB3
	 rq7Ka8qr5S5l0sHqFJw9MwQghHQhssiDYeuB7MCq5buz5IRqwXCtzKiiV6hWktvev8yNg
	 OONeiBE489n/lllewsDSxWD5BmFR4RT0UbEjwunuZxWnBPZZP3vQG+q49VeUwRpDW9nCk
	 ziwXhgaVt6AwvcZxSXrwWramKESExojb5H3gndCzEOD4JTPWDyK6Q/nltSnSErhoRHeTm
	 magiTZ5nPHg6mSYSz7qrsA2XjRG7vC6IkG97VEoRK0XlGQmxaiF/0FmvEyZQh0Kp/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TRGh1YG3;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A86F606A31F;
	Wed, 30 Dec 2026 19:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A86F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=TRGh1YG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Bw+hc15EkoLjBoSxEYuw/kIMJGsSbu3i7TGjRGFes28=; b=TRGh1YG3QNp0SfFRC5g/sAjnSB
	135Ip/hZAgBtD5koEYN9wtxNxamiRfrXAxClpeqtXk/QcWWjKhy8AQWPV0sTWyYi0E2H+/p+xLNCp
	zbDOg8RHLcYZ5pZB9si9nRQmKjIBOmfBFsRm+dE0x0lo/NoYPkJuajiNRnw0uE6A7+yg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiyyR-007e7o-V9; Wed, 30 Dec 2026 20:04:35 +0100
Date: Wed, 30 Dec 2026 20:04:35 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jingyi Li <jinli@everpuredata.com>, olteanv@gmail.com,
	netdev@vger.kernel.org, pabeni@redhat.com, edumazet@kernel.org,
	davem@davemloft.net, klaus.kudielka@gmail.com, f.fainelli@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when
 unregistering
Message-ID: <e236dcfb-c68b-4507-a94b-e723a89b452d@lunn.ch>
References: <20261230001434.1608545-1-jinli@everpuredata.com>
 <5f911a98-fba6-43b9-b92f-c5852cb9529e@lunn.ch>
 <20261230105626.75105607@kernel.org>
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
In-Reply-To: <20261230105626.75105607@kernel.org>

On Wed, Dec 30, 2026 at 10:56:26AM -0800, Jakub Kicinski wrote:
> On Wed, 30 Dec 2026 16:38:36 +0100 Andrew Lunn wrote:
> > However, do you have a real use case for unbinding a switch? There has
> > been push back on patches like this, since unbinding is normally a
> > developers tool and not used in production. So it does not actually
> > bother any users. So the patch should go via net-next.
> 
> At the same time, if it crashes and the submitter has a HW to fix - why
> would we delay this after the merge window and have to look at this
> patch twice?
> 
> I'd prefer we didn't ask noobs to route the fixes to net-next. 
> The routing depends on where we are in the release cycle. 
> Let the person applying the patch push it to the right tree. 

In that case:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
