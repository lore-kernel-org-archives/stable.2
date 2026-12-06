Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594850;
	b=wMARDScQUSjjspxkCFn6M0DF1HKkPG7LuJlv3d6jhMgZp2pEEiYRYK2pYoduEMHvrN1Y
	 2fIqK5/MK76sqj3Aey4AyjTYKgWppHhIk6osUVYG73Pa6YLUCaT9sLJGZ1WfmDptd5OKm
	 7l6hS+cpfWqNUHVGcY08hfkH0tlJwb41XS3PNHp9Q6I6EWA2DDeA468tsCegGzB+TNsW7
	 KwcO4AQ8WNlQCV4OnvJJMsctosCJtXPae4yThS5a+ppfvQSHjIttUS53gY9rstEx8oIGR
	 hByu8mhpzyichGEq2lnzFUhkqPB5hdJ4WAQ3rmh7/homyIt85gjvUCVQ7hZBd5QFIjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594850;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pE8f1k8PE+EpP2yrIsPRKDC0FCUl3mme7epRVo9dnfU=;
	b=hhKZfQeX9PAoejXtAhsRIYFYbcYAlurYU81rvG0wSE6N64alQzssgL4PtNZCStubFgHM
	 XPDI5eml1ny+XDzVDYNdNJZ1NiG4nK7KokTp/gz11uysqqDAqkLips70uvrcCT04C/cZJ
	 N61e3PRdUzaomx6uYbRp7HgTMy7bVhrRSbFgInxPoNCLM+7FV+Ax7SfMYGbUhX5GOrENO
	 fvtr8CAlL6ZC/KQ8lJAmleScsTqTWBrR8fFWdzarDKzpsQqYaJYxxZvkmgtIzTAfVQQBg
	 9Y3RhVkYwB+5mM/0sGbOJX7I8KG5YwNQn1vqto4i9sCtgmBSXPXOWahQmpNe5vxgX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=WkAUtVlj;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8C7606A31F;
	Sun,  6 Dec 2026 22:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=WkAUtVlj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=pE8f1k8PE+EpP2yrIsPRKDC0FCUl3mme7epRVo9dnfU=; b=WkAUtVljcP5gGUP2/JXtYX1E9R
	YigfyrQnRIUPv3wEM82eCWLsYoQoCq1GFbL1MqCqLItahCV4YKXcjJX+bIVr8udWCtQmTzNQ/btIP
	WVENCBCEdOeDuU/NxriKolSyoNp7/z8lWblNhJRkjZNj2+TmIlwfoXtLJwddggwR+sZ8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaKNr-003ZVL-OR; Sun, 06 Dec 2026 23:07:03 +0100
Date: Sun, 6 Dec 2026 23:07:03 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Frank <Frank.Sae@motor-comm.com>, Jijie Shao <shaojijie@huawei.com>,
	Chukun Pan <amadeus@jmu.edu.cn>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: motorcomm: Take the MDIO bus lock in the
 YT8521 LED callbacks
Message-ID: <15d25a96-f377-4cd8-9342-81e26f0783e3@lunn.ch>
References: <20261204184945.1687040-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204184945.1687040-1-praneethb2002@gmail.com>

> This was discovered by a static analysis tool: Clang context analysis
> checking the locking rule in the comments of ytphy_read_ext() and
> ytphy_write_ext() (an LLM was used to turn the comments into rules).

Did you LLM also found the comments which are wrong and result in a
deadlock if you did actually do what you say? I know of one case which
has corrected recently. It would be interesting to know if there are
more.

I actually don't recommend comments about locks, at least not in slow
paths. It is better to use lockdep_assert_held() since that is
actually tested, and so a lot less likely to be wrong.

> Fixes: 355b82c54c12 ("net: phy: motorcomm: Add support for PHY LEDs on YT8521")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
