Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799324;
	b=B6WeBA3yjI3NMCc5Tgs408LWn0J6EzLNIdK3nzzlUJPU7Rs5ytOK3TH77GxoaAnVNmEf
	 X5DC6vimL+m47g+7oM+B1U+Up9XuAxoNII9mpdWOrMYU6zlRXfrQI65Ga7a8si9vwDb59
	 gNv8Qhag7YHx/ipjbkMIJbJEihcTcr4xOKy6d3LBM+QH1D01iZFL0z3GDWYA1tH6q7dZz
	 wCEPQJ+aiFSkejKSJhpbvpHfkxkPpekE2uxSgQfpGqOurl5+HXrDdQYzESwD2PE9veQE4
	 TVJXSqqre13osXSPruw9lKz5BFA0pRd7Mv3rtrjqD7+SHwzR2CzyXWymyHEvnV/kV/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TYGj+X24SHu7UgeRcjQ/pPJ7dzPch7Yo+q36acrLcQ0=;
	b=LFr18r7S6w50yGu8IuILWGjzss+VTXdYHu1u1OfHEO3MtYqk4LJYVhe3wQt+cgYV9S8v
	 lBChtrxUHwisuQSpgw6UN9E27to+b7ysk280T5CA2r7prZV690EFy9UlT1wimMiZ7JjAM
	 kTyDws0wRgLMF+rGq/oIGLCqAGxoW8TwAf/HC0V2fs+PaasQFN3a8MwoMx0V2coNUpmhv
	 DD1O0nujdK0lJ4A3bapNyPB0AsYWb+Schkmdc7UhRASI82nBLf7DdQ0GPFyr2w9QxO212
	 eLDm8sOSfgViyfraVmJarJc9FT4sxqEPV9j16VlakJydEbS+1KI24RwhXNDmEdfgnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="iPeL3d/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0BB606A31D;
	Wed,  9 Dec 2026 06:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iPeL3d/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF3E1F0092B;
	Wed,  9 Dec 2026 06:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796799323;
	bh=TYGj+X24SHu7UgeRcjQ/pPJ7dzPch7Yo+q36acrLcQ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iPeL3d/FE5Ipmdu2+oq1ev4GDsYMzRe7X/sBQyq2r0UBLvQVv5IG/tFXX52UmZ6+N
	 PdSS0Dow6tUOAg9GduldVKR/NEo5GAe1iG9D7Ts6G3Q2To2mWz6wrcIBf0KXyTNTFD
	 xLEajPNeNxb+qb04cRPct60FKiXf1J30G8hnHUik=
Date: Wed, 9 Dec 2026 15:55:21 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Simon Horman <horms@kernel.org>, Ivy Lopez <skunkolee@gmail.com>,
	ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
Message-ID: <2026120913-washstand-frequent-7913@gregkh>
References: <20260908124119.GW40544@horms.kernel.org>
 <20260909002829.224639-1-skunkolee@gmail.com>
 <20260910094328.GR40544@horms.kernel.org>
 <62aa534e-718f-49fc-a9ec-ebe7dd22cd5f@gmail.com>
 <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>

On Tue, Dec 08, 2026 at 08:38:25PM -0800, Ethan Nelson-Moore wrote:
> On 12/8/26 20:36, Ethan Nelson-Moore wrote:
> > On 9/10/26 02:43, Simon Horman wrote:
> > > On Tue, Sep 08, 2026 at 06:28:29PM -0600, Ivy Lopez wrote:
> > > > ioaddr is declared as a signed long, but is assigned the result of
> > > > pci_resource_start(), which returns an unsigned resource_size_t.
> > > > On configurations where the BAR address has its high bit set, the
> > > > value sign-extends when passed to ioremap(), producing a bogus
> > > > 64-bit address and causing device probe to fail:
> > > > 
> > > >    ioremap: invalid physical address fffffffffe480000
> > > >    starfire 0000:08:04.0: cannot Remap 0x80000 @ 0xfe480000, aborting
> > > > 
> > > > Change ioaddr to resource_size_t, matching both the return type of
> > > > pci_resource_start() and the type ioremap() expects for its physical
> > > > address argument, rather than unsigned long, which is not guaranteed
> > > > to be wide enough on all configurations. Switch the associated error
> > > > print to %pa accordingly.
> > > 
> > > Sorry for not noticing this earlier, but probably this should
> > > have a Fixes tag. No need to repost just for this but I think
> > > it should be:
> > > 
> > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > 
> > Hi, Simon (and Ivy),
> > 
> > This patch didn't make it into stable because the version committed
> > didn't have a Fixes tag.
> > 
> > It fixes the driver failing to work at all, and was tested on real
> > hardware, so it should absolutely go to stable.
> > 
> > It's commit f5f0fcfcb30c ("net: starfire: fix ioaddr sign-extension
> > causing ioremap() failure") in mainline.
> > 
> > Is there a process for forwarding someone else's commit to stable
> > without destroying the attribution?
> > 
> > Ethan
> 
> 
> Oops, misspelled stable's email address. Fixed now.

<formletter>

This is not the correct way to submit patches for inclusion in the
stable kernel tree.  Please read:
    https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
for how to do this properly.

</formletter>
