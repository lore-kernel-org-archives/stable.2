Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645125;
	b=l+GNOKIlyNi5IZPAEhd5txn6QiuLoPqAWeDTzynOX8LdoqJyNgVzxV5Syyvjs/PztZO6
	 UO/+lUKz4J618Ooru6lbJfK9zCM5HgvoKkxcqzYU59Od8extO2JBT6j9B/flwUGLF5FLT
	 00cqJoLsuroxngFTwFxhYHmdBhsi6wV0sPXdwgiBLDnkIq0xYndkXeJ1r/6rlJ3wYTnFr
	 60K/pe54UwHA/ghfu5IXdyYw5wjj5Vv6DM47mxXKAjQae4L589kImM+WdWUHPugTTUUUb
	 /UvpemWcjqhSNCdgbRKKXraiO2c3MW2oOszU9fTzwqnK/BYS+AcqU0mJ2SAy900WuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645125;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=7ZfJaRartpmX1xhvjRrNuMh4nIFGjaK0aSxVYkn0zDY=;
	b=QlCe1qzoBqe7E2lIA0cn3AF+wjISs+W1e4WJ9sg39bs/C49+QwRtWLgSQbo/XBqIdYqo
	 qKP4y/Z/g/gp863cyZoig/fYvvbT6QgkzFEUbp/FozwMXFP6vqC7IZPwCLoEf1+vWm7he
	 M6haD+jI2kvr35jJGNCJRRmbZ7DpCWjT4Ka0JXtAgXutaD1mt7UczIgI8Bj1VPE243MKw
	 ui8UrAY0W/vwU0tp6dCQTXZIYGhzZzstGcuVBWqUB9eNOYIH/IcWXLM/iICGamqqY+1zp
	 XL/O5Ns7uI69SyGsiHPC9xI3hMWzY/nAg081XQrdzpxE3M2RJCV6SxYOQGG+bFiEIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4OOjp72T;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0E9606A31F;
	Wed, 30 Dec 2026 15:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=4OOjp72T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=7ZfJaRartpmX1xhvjRrNuMh4nIFGjaK0aSxVYkn0zDY=; b=4OOjp72TlTPpYbiCumHwD+9+BD
	LuGVjKGj2pikS0T1c5nMHEyrA5u0ItQRLaDfQ0jSE/kWeED6YaiUEpUsM4nIZuS9T4L7Fza1gixcU
	Vw1Tv3JGHRvUBd4B4YqiUqZKGwUKzQjj/kMy/66m/kjRZj+97YPOiFqpzSIpVTWAA+Ws=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xivl6-007cN1-Gk; Wed, 30 Dec 2026 16:38:36 +0100
Date: Wed, 30 Dec 2026 16:38:36 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jingyi Li <jinli@everpuredata.com>
Cc: olteanv@gmail.com, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, davem@davemloft.net,
	klaus.kudielka@gmail.com, f.fainelli@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: remove MDIO bus from list when
 unregistering
Message-ID: <5f911a98-fba6-43b9-b92f-c5852cb9529e@lunn.ch>
References: <20261230001434.1608545-1-jinli@everpuredata.com>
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
In-Reply-To: <20261230001434.1608545-1-jinli@everpuredata.com>

On Wed, Dec 30, 2026 at 12:14:34AM +0000, Jingyi Li wrote:
> mv88e6xxx_mdios_unregister() frees each MDIO bus, and with it the
> mv88e6xxx_mdio_bus that is its private data, but leaves its entry on
> chip->mdios.
> 
> Since the buses are registered in mv88e6xxx_setup() and unregistered in
> mv88e6xxx_teardown(), the stale entries matter for a DSA tree with more
> than one mv88e6xxx switch. Unbinding one switch tears down every switch
> in the tree, and the switches that stay bound are set up again when it
> is bound again. A switch set up again that way adds its new bus to a
> list that still holds the freed one, and its next teardown walks freed
> memory:
> 
>   BUG: kernel NULL pointer dereference, address: 00000000000004f0
>   RIP: 0010:mdiobus_unregister+0x5/0x80
>   Call Trace:
>    mv88e6xxx_mdios_unregister+0x36/0x70
>    dsa_tree_teardown_switches+0x85/0xc0
>    dsa_unregister_switch+0x74/0x180
>    mv88e6xxx_remove+0x7a/0x190
>    mdio_remove+0x1f/0x40
>    device_release_driver_internal+0x162/0x210
>    unbind_store+0x9c/0xb0
> 
> Seen on v6.18 with a board that has two 88E6190X switches in one DSA
> tree, by unbinding switch A, binding it again, then unbinding switch B.
> The code is unchanged in net.
> 
> Remove each bus from the list before freeing it, so that chip->mdios is
> empty after teardown.
> 
> Fixes: 2cb0658d4f88 ("net: dsa: mv88e6xxx: move call to mv88e6xxx_mdios_register()")
> Cc: stable@vger.kernel.org

The change itself looks good. However, this Fixes tag is wrong.
a3c53be55c955 added the link list.

However, do you have a real use case for unbinding a switch? There has
been push back on patches like this, since unbinding is normally a
developers tool and not used in production. So it does not actually
bother any users. So the patch should go via net-next.

       Andrew
