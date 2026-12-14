Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261716;
	b=4ItUFZzcAdRVNHY2pGlIpKk7/aH34gPEP7yqCHq5vIko4cH6pPk2kr3mnsgTZQO+6z4U
	 dd6lHTTMzdjKV0H+/gSEp3DFrnfiaM2PhEatqGbQbpIdrSBZitlLoA919/Zz89ucKZ3bk
	 UkZYxPJcoDCcJ15FvB4ZpiM6xUV4MjquYQqgDm7V43vnzd0PdwWNF9ZAYBC7J8ngD0eWs
	 SBPBQ0ltnv4AeKL0vMlfLCObRm5YEzEujgES6iycqwlWHmR7ik/+H8RqYRh/Hf2zRb/I2
	 p9bnjU4jKIzz5+WMqzIWYq+CNHb/l+2Z7LtFl4EMQGqduHkeuZUC8ppxLxxIGUWC7LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/k4//WcrXIhqQSPkDHdSgHfQyVTV6dlhQ2OGzgJeh0Y=;
	b=jNvTG+24PE9p2/fZbG0sGugk/KvqXZ5JuSBBEptNs5mh6CK0krg713Hu0dciAtOXjApy
	 EieU+4AmWoDINnAgRv5U+pgP38jjMsabQxS3SJtzogaek25eqddHsRnv9yekuOF1FnSSa
	 sbdoKd2lst+x2K35dPN1j8Enkv3ovYMkr2UqjgGD3I47B+NlqZmEQZgQuHSXqK6OYVjev
	 gtojbA7gauHFh1D+IXam1+MG0hmG87XrRQrTxJGRoU8Qg24IB7MaS8VlZNlzSdn9uQCvI
	 A7aYhREmFj49Uo9Knbnvj8uMc6hbhyhSxC+WLb5vUCrcv13sJtqQG7MqcrAthic5xOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fbwt/LOj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6273606A31D;
	Mon, 14 Dec 2026 15:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fbwt/LOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8181F01563;
	Mon, 14 Dec 2026 15:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261716;
	bh=/k4//WcrXIhqQSPkDHdSgHfQyVTV6dlhQ2OGzgJeh0Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fbwt/LOj0VDHPhMe/Z/MJsuon9b+bmx9brrptWWxq/8Nvqthww/Nq+o/QFuUpCmkg
	 uLGQDLO3cslFmTHfFxcPThDv9ZGlRbMt+8eKI9U7VnISB6rzMATjOK1RQANewxyAsS
	 KSPF03196oZSp1DP4TY04951JN9YNiDPjAMFcQ3PSLg9wNPr7yt0y3P+38bJYQW+n8
	 UIZNwcb/kUQYIE3sJigpORfBFisshu8uNbNGjLoJnQvU9Zq/9kMGGo6MwXBXlHVqBN
	 zCQ11b0FF7sifLyGUSs6NMb2P1HNklEG/jNU7/RXZo5z/kwWeEYU8RN07c4wH3APKP
	 /gDQyB1FuXpgQ==
Date: Mon, 14 Dec 2026 15:21:51 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Samuel Ortiz <sameo@linux.intel.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: aat2870: Duplicate regulator data per
 device
Message-ID: <20261214152151.GK4353@kernel.org>
References: <20261213175227.3606620-1-lee@kernel.org>
 <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>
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
In-Reply-To: <5d99104c-6a47-436f-afde-7a0aa2180de6@sirena.org.uk>

On Mon, 14 Dec 2026, Mark Brown wrote:

> On Sun, Dec 13, 2026 at 05:52:16PM +0000, Lee Jones wrote:
> > aat2870_get_regulator() returns a pointer into the static global
> > aat2870_regulators array and mutates its fields in place, after which
> > aat2870_regulator_probe() stores the parent MFD pointer into that shared
> > entry.  Probing a second AAT2870 device overwrites the first device's
> > state and leads to misrouted operations or use-after-free on removal.
> 
> None of these are v3, they're a set of new serieses that were split out
> of another series.

So you actually want me to resend all of these again for this minor
infraction?  Despite requesting that they all get split out to avoid
people receiving too much mail?  =;-)

The version number doesn't even show-up once applied.

I will of course re-submit if you insist; [PATCH] or [RESEND]?

-- 
Lee Jones
