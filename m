Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345322;
	b=u9CzCmphm2rh6Dz8e1cNfNIJQnjrEiUIFWOaGx7VBF+RMQ6zgLWFU6VSQqHk14HFxOdb
	 DOdASbGv/EJ2m7qB6Xjc+OpF8SbqBwNPgeOk/7/OYKye5w0VeBLoflO1NGjk0xjLNZUSG
	 6xBvWPCjSWKMr2S3ZgWkcOZGpk2Rn0DUfTdo/bSKnIHisuxf65OWSWw9OlDfzn1FQvE5C
	 5VZFul+HbF2qN34/YyCSi57sLMvweivATX8ZXbeq72LIeDkSVngiYVqre367OQJMZsVcU
	 X2KPx1P9BhuIKHEhxP81dkKXouhNe3FOEgTkTIX5GXme0d9MvUTLHkZE7XHOUEkdcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345322;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=Y688yjLtrzWFrL8iR3eN0r654RST/HHNP8tJTl5S43I=;
	b=SVwx+zURwy+lKI+5vuKty2OD7jGMhbkt8NyRfTS5jvlqAib55C5pi+ligpRc0FFj4QBG
	 X8N1h/aVSxnyVBClk/GtOWgD9VSeq3HI1J/cjcZwdyfvn9QFD4FxUSLe/MkmAfLC4mvHS
	 lyikCVAHXwTZZh3XrqLBZ53idnT6MWZnJhVcunNgj8sy4TwEwZJjPhTypCqtC3b4gpgWt
	 fG4SGf3u1DcQTva192Wnwfz7+IB04GMdk/N2GmX00QoWlXiyz5VOBKH2vyTlCDgKzqg6u
	 Y+AtIlaqgkDYb8ecATmkORD2Yv0UAMPi+XOBzP/fh6+0/q47tm6iL/4Z5cpv3bqYkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixZUDFXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537B2606A322;
	Fri,  4 Dec 2026 00:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixZUDFXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D6E1F00897;
	Fri,  4 Dec 2026 00:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345322;
	bh=Y688yjLtrzWFrL8iR3eN0r654RST/HHNP8tJTl5S43I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ixZUDFXpOP/yIecmoU1gMKA83H5yOE6ua9tFm+a8OareqXnQi6dqHCGmK0E3KDSrR
	 HetQHxGTU+k7em9NP/QnMsgDhTHtHPu1zwS5oWFPrwVLOT8YZQDpG1YNTYhvx64oKW
	 Vd/ACSCkboB34MoPNR9iDj9SrWI34pFIwRbcFZXs+B7VwhEs9O/3wQxp1vdISvb11I
	 HDktBCWZkLpM2wHYvrwcWtBOFtKyn1ciw4SQhpXIlAT12YRTYsO+G0oAEDpaKP5DYa
	 1qBs6U+amvlIN0z0u/XAKnA1Zk32rWmiIwKbxJJuzcfmZWDxfd+jvhaUi7JO/hEv/M
	 T+In9/FGee/ng==
Date: Thu, 3 Dec 2026 19:48:36 -0500
From: Brian Masney <masneyb@kernel.org>
To: Joshua Covington <joshuacov@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after
 unregistering it
Message-ID: <axIN5CQpNIX30a9y@x1g10>
References: <20261124231751.83938-1-joshuacov@gmail.com>
 <20261124231751.83938-2-joshuacov@gmail.com>
 <179629359981.3767986.8254684000680163977.b4-review@b4>
 <20261203151954.139565-1-joshuacov@gmail.com>
 <179631580115.3767986.8710364303949635390.b4-reply@b4>
 <20261203174218.142726-1-joshuacov@gmail.com>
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
In-Reply-To: <20261203174218.142726-1-joshuacov@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

On Thu, Dec 03, 2026 at 05:42:18PM +0000, Joshua Covington wrote:
> On Thu, Dec 03, 2026 at 05:36:41PM +0100, Jerome Brunet wrote:
> > I'm not too the sure the WARN() condition is needed though.
> > It is very late for such a consistency check and what it is checking should
> > be guaranteed by the registration code, no ? Can't we just skip the check ?
> 
> Right. I took the check over from Brian's proposal, and it never
> triggered in my testing, neither in the KUnit runs nor on the CM5.
> 
> __clk_register() sets both pointers and clears them again if the
> registration fails, so for the clk returned by the registration the
> check always passes. The only case it would catch is if
> clk_unregister() is being called with some other clk of the same clock,
> e.g. one from clk_hw_get_clk(), which clk_unregister() has never checked
> for either.
> 
> Brian, unless you had a specific case in mind for it, I will drop it in
> v4 and clear hw->core and hw->clk unconditionally.

Yes that sounds good.

Brian
