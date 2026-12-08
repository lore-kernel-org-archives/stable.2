Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723885;
	b=gS+Pspqcyfud0ZHOhW8ojIQl7c7b8dv7nrFru36ESl/Nm0ENICJDYiYOnxJHatYJJLa3
	 xGBchkCNVXIpDAJmNt3e2EDQGctQtxpHreUCUcv4m+nS1LN5OanYss04RUBWM1TDHKqTn
	 RKpAsC4fc2LswbLIW9Tkau53MlS10SWqh+hgVaCop+5/VJIbJjkihMG7NmwcRdTHStICr
	 05FbI1QWZYg61Sdsd5Yng1cbvydWFh34e/QvPyraa2GXYRx2+NJzrVDY8B68wAHXAZPuF
	 Vwdg6GkUeqZ6lgECopx+Nf44Mvu96REgdtWhLMrkkpYbv7qxP4X/SgZI6hSUUNc/UMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o8EFuU7je9fLwUCBqKe7WQ7LIjFeg0Qv+u3aktpVFNw=;
	b=uC39i2+27ggxD//SXXR0k/W6S3rD/Gdx7n8GfzCeUetzLFBAFjfsyrLd7PP/d14nXaN1
	 1Sf31v2ikNVD01wlso1PzUpnxDHycMICEBnUGuKAx7Kon4MYKbhyb9CcnoJWjCa6jUobB
	 BFMF2uGCrmXAUgpRBolcFDDrfvqgDX9d/8/qC6bhnlSIiXQLIqw8Od0hG34GFpHUkE/L1
	 H0KHEou9QiDDTG09MfFjJDBtFpYXK22bArxFSz5KZIdF1hh/0MEF/NrDe9vna766VygSc
	 CRT0FG62U89B8xW8CQGv7YVZOLIfNtWWPAuQ3vOqs+MU/fgWb2lasLPlt9eqF5Zp7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs3q+dSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FC4606A32D;
	Tue,  8 Dec 2026 09:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs3q+dSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3867A1F0092B;
	Tue,  8 Dec 2026 09:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723885;
	bh=o8EFuU7je9fLwUCBqKe7WQ7LIjFeg0Qv+u3aktpVFNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fs3q+dSFtNqS1AP55h9ohyvkyQEGuLNvnvf/xFl0NZ+39DXKTsIcqiaPnObwAq6KF
	 YWrE/f8M7FOm6THf+0AHza6Dfhh39cR6Qqvoi1teuYE3XubJqayN/9pD05agZd/1Xq
	 E3hfjSOXA+EWBedvwbyltJAEZ4Fcr9GjR0X2nGBOAFGk/DRF2fpuINJTXeiARgrs1C
	 hsmW0zCykbMRQlf/TbTnOCafAfJwK6a2xXecC1XuP4HXx3ZX+qoi6QHhLmmqhaa9+P
	 OqOXk/FMQWs4V+xs3D3z7VBsLkM72b7dNRkQbfdSMc8tW8XcWGpD/o86zBwW7wbxdD
	 qv7pCiM9OURsg==
Date: Tue, 8 Dec 2026 09:58:00 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <20261208095800.GQ12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-11-lee@kernel.org>
 <20261208094325.GI2592@lst.de>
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
In-Reply-To: <20261208094325.GI2592@lst.de>

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> On Mon, Dec 07, 2026 at 02:53:30PM +0000, Lee Jones wrote:
> >  	if (opts->mask & NVMF_OPT_HOST_IFACE) {
> > -		if (!__dev_get_by_name(current->nsproxy->net_ns,
> > -				       opts->host_iface)) {
> > +		bool found;
> > +
> > +		rcu_read_lock();
> > +		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
> > +					    opts->host_iface) != NULL;
> > +		rcu_read_unlock();
> > +		if (!found) {
> 
> This is basically a hlist_for_each_entry_rcu vs hlist_for_each_entry.
> So yes, we need it.  But the extra NULL variable vs just two separate
> rcu_read_unlock makes this a bit verbose.  Care to respin it for that?

Yes, no problem.

I haven't seen any of your other review comments yet, but the same goes.

-- 
Lee Jones
