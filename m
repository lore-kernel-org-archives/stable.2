Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269049;
	b=NwOVbDSiFaTMLQ8pTZ+wKg4nZ/vPlTxGRsDJTiOPTPoSThjTXOETlZ8UCRx8UJyYnJcf
	 0FHcRSom4yxNVICyiSj444zKqlHhquLHQ0PYdl41zRiAWG/3Xy2zjqnZQa2oC//PMBcnn
	 I2XD+E3a7ujlKUe5xtKOll/7BGd97qP/FkX74PLoV+3Shxj7FRdxSGbR4V6QQGxhO4mps
	 qg8vS8MRi0Le77vvOP5dOYY2g50LTmr62vx0ndAtSkGudXjtsVtUz839vEIaihnMSTbv3
	 R714TLUqGauypOnadtVRwrlnvACjMoZXqFcD6Moen0rp6/Ob7gJiUR/CHL3kCLe1WOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269049;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hT6Lh5aJN6V+7Oz61HWPKjfmRKiIMrHb/iP1pROQPts=;
	b=3Sx/Z+sPPcZud0J8yI7qA78UFjd0JpXmnfdMnuOHoFs6TUO2RijqMkofAM+rs8AF7zWv
	 VWORsgkmrlqnacYpKpuwkZ7++4/xXMvfRJssoehyQqpcX8TSi0xIDSWRPS0iYF5ym/j+K
	 G6n6bnmT2lgJSfwP5MZ+SXE4Edlwrhh3q7WhY14lOIfTP4Z7O6fqf+WwH47REStIS+2uV
	 +QieK29TeED7qoZv37WyxHV7wHshwTIHQgk9/In+Hj9z5x8lxsHy7pE5f6/PTx76cbJV2
	 lWYEq/TM24V8rGg+f0kGoWyhXJ16q4IyOZYb9Z8RhV9oMwl6UL7MIrmZeJ5Pw0g+f6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izUvWOXP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55B3606A334;
	Mon, 14 Dec 2026 17:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izUvWOXP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B871F01566;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269049;
	bh=hT6Lh5aJN6V+7Oz61HWPKjfmRKiIMrHb/iP1pROQPts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=izUvWOXPlKZSJi69UNuWWhuwvthfvx0WpU5SBJQFNOogehW1xyVKZnY80KrmLVBcX
	 XLnE78uwxQHwomjRAMqsox1nL1GiaSVV/HF6FRJ5dBNaz4NOPps1izHQN9O6092iYB
	 HlwQFkihDuW/iVoTvt1OdY1AaNdaNMwO70rdBK+1B9aQFQMd1XW9MxLa2eQi8HdxqL
	 zBAo2nBWU4o/2J3mbrhQiyq2m6+HQfyajtGUtnyBROIxlj4EvRiM/r9jKxh0XQ0/p9
	 e56SAB13U5LCDLnTSlaIUS+Gm2jFAx8uwqn8/YROLdWzWgny8eLX68MhIXL8mwUxry
	 cAgxhnrj/5aXA==
Date: Mon, 14 Dec 2026 17:24:04 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-ID: <20261214172404.GM4353@kernel.org>
References: <20261213175227.3606620-1-lee@kernel.org>
 <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>
 <20261214152151.GK4353@kernel.org>
 <44b5a299-2cd5-4e12-b703-00c7eff4f7fd@sirena.org.uk>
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
In-Reply-To: <44b5a299-2cd5-4e12-b703-00c7eff4f7fd@sirena.org.uk>

On Mon, 14 Dec 2026, Mark Brown wrote:

> On Mon, Dec 14, 2026 at 03:21:51PM +0000, Lee Jones wrote:
> > On Mon, 14 Dec 2026, Mark Brown wrote:
> 
> > > None of these are v3, they're a set of new serieses that were split out
> > > of another series.
> 
> > So you actually want me to resend all of these again for this minor
> > infraction?  Despite requesting that they all get split out to avoid
> > people receiving too much mail?  =;-)
> 
> > The version number doesn't even show-up once applied.
> 
> > I will of course re-submit if you insist; [PATCH] or [RESEND]?
> 
> What you've done here is confuse b4 even further, it has figured out
> that everything except the multi-patch serieses with cover letters are
> competing new versions of the "everything from Lee" series you're
> splitting up and each individually superceed the whole thing meaning
> it'll take even more time to manually babysit.

It shouldn't have been split-up in the first place.  Each patch had
several things in common and could have easily been treated as a
coherent set.

I don't know enough of the internal workings of b4 to take this into
consideration, but wouldn't it have confused b4 anyway?  They all have
identical subject lines as when they were curated as part of a set.

All that aside, how would you like me to take this forward?

-- 
Lee Jones
