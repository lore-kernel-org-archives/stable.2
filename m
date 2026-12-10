Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904364;
	b=FWYkrHk2/RcgCVgwqLRfhTMifg27oQB23SpKl6YYEG2L3T5Mq1QxIhEmPUPDG+8TM9MM
	 GRS3l7SH5l15+eT1XqOV5fZqCEadt0Iy4o4DyFHtwq06aPn3tOXuTh+gfCfLgvqY6OjvD
	 HPdwjAVrBs3PIPN+g03tbqT/RcI52mOxLSDGu9A0ar5ukCdLInCmUXvTzUxxrs43RpbIb
	 grwleXfWhjlgTkDSCa3iqzyHFtmnLn6IvMC/b0MywNlERmQlHwuCx0uSD4HNcGioYvJYM
	 Osg7LIpnNMgERP95iLVIubVpI2hQa3XLWUjxThfbtJeLxM9XCrpnWrHUkHw9URJLD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904364;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6m7fcGw5wpaU4HW/OBtE6gnSLOnIwCnJTAj9W7GbT9g=;
	b=TZu4iimxKbPA0yRJYmRK3gY/ozFQD+Dal5wXUYDhWa5K/DGLDH3BHhNP9NgqZuAwESzQ
	 gBA1pEneLEJMQV99WZL6HwgmpoVcpz/9abExE5VXlEA91e/XVUH7ZRFsoBMdTkZe8BfP5
	 E3qdsPKp/GvttJzVd7RvbszLaW373A6Gbts0kFjL3APLm4pllu89kmbwsHFh0jFeLL9pf
	 Zm1fPbQUCp5OuZn7eRkCLDtB7vYJjpqEUpkTTjRKSNfJQOta1ijNJwwF/zeh1nycl27Tq
	 Fh7LcMDAR0yRspweMN+kSRB33FoDwBnMuTqPpukl2h7bR9GpnyUO1OCWMy3+BDNsqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qs0RPaWo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EFE606A31D;
	Thu, 10 Dec 2026 12:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qs0RPaWo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F16421F00936;
	Thu, 10 Dec 2026 12:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904363;
	bh=6m7fcGw5wpaU4HW/OBtE6gnSLOnIwCnJTAj9W7GbT9g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qs0RPaWopCDliDI4RGw8jideeuFOATuB9fNYQZvUoNWcBvkRVIx+HgSapQnpkk4/o
	 +eUdSD7FK8xzP9pyUhK/fVq9MTyDQhksaEQWpHKU/yH55T9W2NQ2DHd0w7CKvOvYu/
	 YoHn5AjeceB6ZxAuy0a1fHcAccxCxHELKooyKKKhgsIyOr3OhLW9OGJmTl+YAv5JUb
	 cradMvnEpXuYXFkcjdq5JvqdzYxxsqtvR415lVsHbvd7ejS4iQdiVpOvDcijm9HqS0
	 5hqGoD3YveFMeUWeqBGrPKGlyTZJUVmsxkTXTH0i1BWmxi250M7dJjrJzwLJoT7KfD
	 VeGge1TN7Ft5g==
Date: Thu, 10 Dec 2026 13:06:00 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Robert Richter <rric@kernel.org>, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Sunil Kovvuri Goutham <sgoutham@marvell.com>, Umesh Kumar <ukumar@marvell.com>, 
	Shashank Gupta <shashankg@marvell.com>, Tanmay Jagdale <tanmay@marvell.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/4] i2c: thunderx: Set DMA mask
Message-ID: <axqUL859wSaNAKJs@zenone.zhora.eu>
References: <20261113134128.58826-1-paul.cercueil@bootlin.com>
 <20261113134128.58826-4-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261113134128.58826-4-paul.cercueil@bootlin.com>

Hi Paul,

On Fri, Nov 13, 2026 at 02:41:27PM +0100, Paul Cercueil wrote:
> From: Tanmay Jagdale <tanmay@marvell.com>
> 
> Without it, MSI-X initialization can fail.

in a world where LLMs write extremely long and unreadable commit
logs, this one is a blessing!

I would still add a few more details for those who don't want to
dig into the code, but it's not a requirement. I'll leave that up
to you.

> Fixes: 4c21541d8da1 ("i2c: thunderx: Replace pci_enable_msix()")

Is this the right commit?

I'd say it should be:

Fixes: 22d40209de3b ("i2c: thunderx: Add i2c driver for ThunderX SOC")

If that's OK with you, I'll go ahead and apply the patch to
the fixes branch with the corrected Fixes: tag.

Andi

> Cc: stable@vger.kernel.org
> Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
> Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
