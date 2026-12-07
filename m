Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656467;
	b=0hHPzctcfwJoKH/Dd7TfmhcXRUTwPWhwGvQZ/WaJaJkECFhPIefh0U4wHnYovvwjQKr1
	 SvDia5BQQc0DirSBromKMwLukKvdDd7fA+xwJfi673pgQUezvWn52iATz5o8qvZUW2erj
	 J+cT3qt16/fb6gtFoVpdIWLlpFt2O4Yjk+/ItTnHPibP7f5R5bQMVvJEGga/3DfOFO/HP
	 ck8p1H1lnMUuI3FLuBbbfbeTvM6TW+tPfoKUwQYoNE1fEzP4SJUPW9UDdTxQz2XpgRQc7
	 zRWdYZsVWHggiDPIJJV8dZJy9YAigRNkw8kl9kDnhSnsgg4NKbIvs/vFTobUzSpFlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656467;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MsmyxnpZIhXC5WKmIO7GIgqEo4kZl2wLPAfEdEAebdI=;
	b=jtEnExv4h0xBnmGMM8V3+KWC8BP7jfYhTkmVl4t6WNumcueUtBAGKM3DQ+GYulsLUmEU
	 vHTzVuHdIWduhRI6S/21OHQWXpllniEs2XiHTE0n0JmE8Rg12yw3v5j7bGHP/Z96+oUbK
	 RMHINd31sVkUIX000aPj3J4PRtryzBUICN9zGq0+0NllIjEoLWtXkPK7pSApgCqc3cbkg
	 wrvOnEe431xxxEfQH7p8ibTz4YCE1F0NXLd8F2byResf8OX+Y5q2w9x6r5kp5Xg4f75Ag
	 o4+cy05q1ls0yqa0+mAivUtHhVuuXfzyQuasUbgS/8RzO+yZzkkCss64fhKsYOrgLRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iv77ODm9;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896CB606A684;
	Mon,  7 Dec 2026 15:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896CB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iv77ODm9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=MsmyxnpZIhXC5WKmIO7GIgqEo4kZl2wLPAfEdEAebdI=; b=iv77ODm9s7iWX5SKlzaVuM0G6/
	691FKLsDfdvq/Q6brjr0B3REjcD34HNfUiVbfnYhl19shkkRpique15V/Nbz2GUmvcQWs1TIFq8C6
	W0s6XHIKJGGgBSnDp2jE9To33T83+As7JfB2a9stHBomi2VwHcoTLMfZxx/9CR8iT7JQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaaPm-003jql-Q0; Mon, 07 Dec 2026 16:14:06 +0100
Date: Mon, 7 Dec 2026 16:14:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: praneethb2002@gmail.com, Frank.Sae@motor-comm.com, davem@davemloft.net,
	edumazet@kernel.org, hkallweit1@gmail.com, kuba@kernel.org,
	linux-kernel@vger.kernel.org, linux@armlinux.org.uk,
	netdev@vger.kernel.org, pabeni@redhat.com, shaojijie@huawei.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: motorcomm: Take the MDIO bus lock in the
 YT8521 LED callbacks
Message-ID: <8a9d6fb1-9d9f-45f5-9ebc-0e572a0bc39f@lunn.ch>
References: <20261204184945.1687040-1-praneethb2002@gmail.com>
 <20261207124030.211165-1-amadeus@jmu.edu.cn>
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
In-Reply-To: <20261207124030.211165-1-amadeus@jmu.edu.cn>

On Mon, Dec 07, 2026 at 08:40:30PM +0800, Chukun Pan wrote:
> Hi,
> 
> > Another user of the bus, for example a WoL query through
> > ytphy_read_ext_with_lock() or a register access from the MAC driver,
> > can then change the selected extended register in between. The LED
> > configuration is then written to a different register, or read from
> > one.
> 
> Sorry, but I haven't been able to reproduce this issue on the
> Radxa E20C (YT8531).
> 
> Execute the following in a window:
> 
> while true; do
> 	echo 0 > /sys/class/leds/stmmac-0:01:green:lan/link
> 	echo 1 > /sys/class/leds/stmmac-0:01:green:lan/link
> done
> 
> Execute in another window:
> 
> while true; do
> 	ethtool -s eth0 wol g
> 	ethtool -s eth0 wol d
> done
> 
> If my test is fine, then the issue might lie in the function's comments.

static int ytphy_write_ext(struct phy_device *phydev, u16 regnum, u16 val)
{
	int ret;

	ret = __phy_write(phydev, YTPHY_PAGE_SELECT, regnum);
	if (ret < 0)
		return ret;

	return __phy_write(phydev, YTPHY_PAGE_DATA, val);
}

__phy_write() needs the lock held. The __ is a good indication of
this, it is a common pattern in the kernel.

If you want to test the locking, a much better way is to add in an

lockdep_assert_held()

for the lock, and build with lockdep enabled. You will get a splat if
the lock is not held, no need to actually hit the race condition.

    Andrew
