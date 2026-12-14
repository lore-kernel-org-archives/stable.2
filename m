Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245717;
	b=pgaDnVluoBGzjwRDfppLH8lFanp1GPDQncIxswM6FO+MEIlt8cbFyA+Lx0KaHTj1DRCg
	 w3SabzbFadYNMZheragDObV6rOVfyrE9IivfooT1mtsCYN98Wmo9EpNFav7rOgw7zWExc
	 fFwAShAQY6wTW30OzlBFd6WD03twsRcN/AERCJoe8KHsfXxzb+vBRB5EVgDDDhsuxRxOU
	 /OBaX+YdwKugNPAfkGY6StW2e6+Hsana90TNbMIyYxlPqlweNB1PWplb4IzbDBUBlaiIr
	 Pvq7lbXfaoHWz+He1A2DEqZAbSpQ+S4PxNU9uxNhqYBsVrHhkyCyr6GLK0FnFuUMUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245717;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k4e1Hp+cckynZ4IWaamreu8jghlsmXOzlLea3l3B0kU=;
	b=oE434s1AMwbvHaWefdX5pU/yJ21VkdBthkZpfyWeqaryJWIjjMp/3fZMEsqRn0F9Byd1
	 voMKX8dBh1phJBg+MYOdZkgqk78DI0bp8NDo55I3yBCvT/aP5h36FskqEnU26wJDmSrAY
	 9+apIzWnMFrP3Tui3z+BeSUNB2j0eJ+0e8GaDuCCL6HnuohFRF7XZ57V8jtfWzLn/6jxz
	 czw0VvRequTLj/+JZfO6qzxrsbwbEBL6kFvvILF1NrbCnTaUk/O+Zdkhly8TEQ2dSMIin
	 bjLympTzyxnjR0bx74QJ5ALbZB4xGGz24m2DAGKW0ku18fA9Of/A6w+3ElnlRCKA/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AByp+pnr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0276A606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AByp+pnr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234071F00936;
	Mon, 14 Dec 2026 10:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797245716;
	bh=k4e1Hp+cckynZ4IWaamreu8jghlsmXOzlLea3l3B0kU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AByp+pnr4454HfZ+Q/JKHPUSWvFLP8AVZcisryJlsAZYCH2+z0eAgUpUue9XpFz4A
	 SJftzdCgUSO3xdgrmqbJqIM2gxpqxWaDckx4wz1OJuJhxd7WaBbzwdNaYlCl2dj22A
	 3KbryCavD3P65HujzcSut841pzHfWjz0WbgitK+Q=
Date: Mon, 14 Dec 2026 11:52:57 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <2026121409-unlearned-tribesman-565f@gregkh>
References: <20261120174745.3785179-1-gyokhan@amazon.de>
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
In-Reply-To: <20261120174745.3785179-1-gyokhan@amazon.de>

On Fri, Nov 20, 2026 at 05:47:43PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 7.3.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> They complete the series whose first patch, 52d95a55a011 ("mm/execmem:
> free ROX cache chunks only when they span an entire vm area"), is
> already in 7.3.4 as 8c60564f03e0. The same two commits are posted
> separately for 6.18.y, and this version keeps 7.3.y covered for that
> request.
> 
> On x86 systems with 384 CPUs, udev coldplug runs several hundred
> concurrent init_module() calls for the same modules (kvm, kvm_intel,
> irqbypass, x86_pkg_temp_thermal). On a ROX cache miss,
> execmem_cache_populate_alloc() reserves a 2 MiB area before it takes
> the cache mutex, so these reservations briefly exhaust the module
> address range. Each failed attempt prints "execmem: unable to allocate
> memory", although the exact-size retry succeeds and every module loads.
> The exact-size areas then stay in the cache and are never freed.
> 
> With 569db54d8b7a, the cache refill only accepts a huge-page backed,
> PMD-sized area and fails quietly otherwise. The allocation then falls
> back to an exact-size ROX area outside the cache. d80773cedde2 is a
> prerequisite.
> 
> 7.3.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 7.3: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.
> 
> 569db54d8b7a is above the usual 100-line limit. A large part of it
> moves the ROX setup into a helper that the cache refill and the
> fallback share.
> 
> Both patches apply cleanly to v7.3.5, and mm/execmem.o and
> mm/vmalloc.o build with W=1 on x86_64. The code changes are the same
> as in the 6.18.y version, which was tested on c8i.metal-96xl: 20 and
> 29 warnings without the patches, none with them, and no failed module
> loads in either case. I have not run the 7.3.y version on hardware.

For mm patches that were not originally cc: stable, they need to be
approved by a mm maintainer to be accepted.  Please get that approval
and then resend this series with that information.

thanks,

greg k-h
