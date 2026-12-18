Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608719;
	b=k7uQ5IMz/XDRTI2wYYWSEUD9M+Lv3l1WgvyfFHpeFZWVoE1/nKJBb9WOpsCLijLszGMF
	 gsGv3wVrFrTe0957IEofXR2xYREJ5PUjnuRUxqlCybayuZRwT+Lfp6JyBxPC2KnDruuhE
	 V8A5qDIaru3xb1vBU07fHBhDbNZd300hucQXqnuN63TduN8MfiXOkHhJziXlsAfgcarVi
	 wVPjEXlcXzNDdg3pdfdg8wn466/F+jjFOtNyBx9gbfx5qsOrf+k6X9oJ/MzJfjfBJ1lQT
	 VIGXyheXV5pM4WaoXmxcveOmZjz2afyU2ecH6c2jEKYzxSUbYQ56OlIReMz1M/QBAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608719;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D0wyN5Pm8HuxAGzm/GGaHcBTNDOB2wg8lyjqZoW0kDY=;
	b=k/Ybv447Wz0TAT+huw+GpdtfQbSUfSstvsNfJabQ9MG5VquaTmTzsz7+NH7RLv0kVCUk
	 XW4X+BjLHca97gxxiePW6lTxLWpe/5Ef0cFb9dfWZi8E3dOxzWDHIhPozPbqFOiCieOHU
	 i09u2qCQhbmbXNC9u5IUTDjQwSXoAT7Ov6AezpyqcQHrVr24kFF1g1w3K6fxhZOxStrwY
	 4ehhoS+OAialZLY/lw9Y3ZmjkkYVx+N94yJpHRA4P9O54LsIGnPy7WfLmHMwYSmgjlld7
	 yJZ2sPXKWMj5VEQS8kiVjmtwy10k9Wh+tFR6bU4WK83OlRkAOV6JCFw8P0VHRf6aZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzghZwSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C90606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzghZwSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A201F000DD;
	Fri, 18 Dec 2026 15:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608718;
	bh=D0wyN5Pm8HuxAGzm/GGaHcBTNDOB2wg8lyjqZoW0kDY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PzghZwSJ9xiq/TtuIqWQuuqtRg3tQN/VXelC6esPt5BdFIUIhpaQMYY1RxFHo/A9Z
	 0tZ8F28htiUeWYLsIaGRtyFcPGL0kYqht9uwfx044up83PddculLtFhtNVS+3FzPKz
	 igrz+aLJDtUlW3EugDaCwOGyjouk8ATBzgOj+XxaPmvP6MiRTQ81HVQMFNYNRja8QJ
	 kGwUSsvvD4eJw/HP3i7mDP2GNbx9tkW5K05ImUFh+MKGBMfTzo3B/VJb96HNjOBZrO
	 f9faRrlvcgCf2RIIwIFX9r6EXdrTcSqCJSSXVhTiJMtiddYHyRaHWZ5eZ/Q3bf0GQ0
	 xW8SB/+mVMPIA==
Date: Fri, 18 Dec 2026 08:45:16 -0700
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Brandon Busacker <bbusacker@micron.com>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>, Weidong Zhu <weizhu@fiu.edu>,
	Chao Shi <coshi036@gmail.com>, Sungwoo Kim <iam@sung-woo.kim>,
	Dave Tian <daveti@purdue.edu>,
	"linux-nvme@lists.infradead.org" <linux-nvme@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
Message-ID: <ayVVDFmvzpiNP1pr@kbusch-mbp>
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
 <20261216055909.GB19945@lst.de>
 <IA4PR08MB791158B094004D5F8B95357BC7D95E2@IA4PR08MB791158.namprd08.prod.outlook.com>
 <20261218082900.GA12640@lst.de>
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
In-Reply-To: <20261218082900.GA12640@lst.de>

On Fri, Dec 18, 2026 at 09:29:00AM +0100, Christoph Hellwig wrote:
> On Wed, Dec 16, 2026 at 07:01:46PM +0000, Brandon Busacker wrote:
> > I went back through NVMe Base 2.1. I don't have the TP history, so this
> > is from the spec text. ETDAS (Host Behavior Support byte 1, Figure 407)
> > says the host supports Telemetry Data Area 4. Only then may a controller
> > that sets DA4S (LPA bit 6) populate DA4. The reason it's a host behavior
> > bit looks like log sizing. DA4's last block is a 32-bit field (bytes
> > 19:16 of the telemetry header), while DA1-3 are 16-bit. The spec has the
> > host size the log from DA3's last block when ETDAS is 0 and from DA4's
> > when it's 1 (5.1.12.1.8 and .9). So a host that doesn't know about DA4
> > never gets an extra-large log or a different size calculation. That's
> > the same kind of host-side handshake as ACRE and LBAFEE next to it. The
> > telemetry theory of operation (8.1.27) also lists setting ETDAS as the
> > host's step 2.
> 
> Ok, this is another of these issues where the spec people have the
> misguided idea that "the host" is a monolithic entity.  I've been
> banging the drum in the main technical working group about this a
> lot, but my time / reach doesn't extend to the MI working group,
> where I think this was specified.
> 
> This is a bit annoying as the entity that needs to understand the
> new format is nvme-cli in our case, and we'd need to set the bit
> for a new enough nvme-cli.  I'm not really sure what the right way
> out is for this, as with containers we could even be mix and matching
> old and new nvme-cli.

Why not just always turn ETDAS on in the driver? I understand legacy
applications won't know to look at the new field to see where the log
really ends, but is that a problem? I think worst case is the device
wastes some time generating a log the host doesn't care about.
 
> For now the least bad would be to revert support for the new format
> in nvme-cli and go back to the NVMe-MI working group to come up
> with a non-broken version of this, which unfortunately will take
> a lot of time.  Better ideas welcome.

Oh, so the MI side can toggle this on/off from under us? Sounds racy. If
kernel owns the feature, we can prevent in-band races from different
user space programs, but nothing we can do about out-of-band.
