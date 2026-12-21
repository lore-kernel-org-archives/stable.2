Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838122;
	b=aZOfSNyrpryem0eHVCyR/YAwRgz0Qvxv6Jx/VIw0tN6q7y1Zn8ncgnko+Cn1j78IkUFN
	 0SGGPCV0jH/LHP7f1dXViNlgsWSZFbHmmakNdzRt6nJW9HgMMVuHYUOTJqm0pkGRnRJP5
	 0xivy6Nk4bJsSxZ7gaYJtqqdo5rxUTf5gYi/GR+5uzR5yGkuU5/Y6MOi2Y/a+mYiWQ3w0
	 sA8LcBClkhZYUrOsxJ0VBw3Ur7J4K+2Mbs1t+DNqbdu5QoKmYMOSVvjhDBs3vrO3cyvHL
	 4ziLGhOEpudvtxQRDuz/MANZWqBrDHYdObinocv35Cpe9zs5pjrpjdjomd1SYk8U3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838122;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bNs/BGNn7f9oYZ/osZdeEYR3n2SbCMq/0YsZDibUW+w=;
	b=GZxxtQkKUu0K+YLgSOQi4mvChMuOZrrLQGf4f1x5KHWxJ6Rqx+mGSvNlGP9xaIpE4Krc
	 wzsxICu5EdvcaLqb9j5/8NsExMSyKDSL1scAXSYqCCx3DOmm/R8WqWMzKixi1noW57/ff
	 bgcqxQXmaJfSuOSO2Mr69rERmZXXqRc9k1cfgb2jDSUevMC6LZVM/v5E+oL/70jA5mJKG
	 fkLR/cLRSW7hLgZou7b6qR4WyJZ6BeG07lLsU8KrMvB5RFs9xChtBytovqD0SAauk77cu
	 G/9CSJI51Bim9WMIxcN0kmvOw9n6iZl2mdEOMi6Eri1qUWOMx2Hy7jt5BEuzmmBx0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IDCxiL2x;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EBEAE606A31A;
	Mon, 21 Dec 2026 07:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IDCxiL2x
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 41B041576;
	Sun, 20 Dec 2026 23:28:38 -0800 (PST)
Received: from localhost (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3147C3F86F;
	Sun, 20 Dec 2026 23:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797838120; bh=LZxBk5xScssF5m9saANaYWXfHj7yVDoQn03fW0xFeP4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IDCxiL2xDkBCNPqnWpY3IQMuGlzcupXJtmdu6b9+1vHdGXF8Nnn3Z3GPONB47abWT
	 FX2ti7raTbVoHDr+z3jvUZqAYLUnZrxcvO6oLv6f/pmoab5nfWR5keZHWp69Y8MQ+V
	 077kYeEkwZQ9U8hQLQNSLZyWYC+X0WrnEhFYRG6s=
Date: Mon, 21 Dec 2026 12:58:37 +0530
From: Linu Cherian <linu.cherian@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/memory: Use a level-agnostic TLB flush for arm64
 CoW faults
Message-ID: <hqh7qesgwv2namqg2lr4gcgvnotzjgy4gjuwqqhrl7stzk4dw2@sjksgie5avpl>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-2-linu.cherian@arm.com>
 <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>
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
In-Reply-To: <44a3bfde-8269-4479-9789-78a4754e180d@arm.com>

Hi Ryan,

On Tue, Dec 15, 2026 at 08:12:59AM +0000, Ryan Roberts wrote:
> On 15/12/2026 06:56, Linu Cherian wrote:
> > Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> > flushes pending TLB invalidations before installing a CoW folio, but
> > uses flush_tlb_page. On arm64, that issues an invalidation with
> > a level 3 TTL hint. This can go wrong if the old entry was at the L2
> > level (block mapped).
> > 
> > Use flush_tlb_page_any_level for this fault path, which defaults to
> > flush_tlb_page for other architectures and flush_tlb_range for arm64.
> 
> No; either flush_tlb_page() is correctly spec'ed for this job and arm64's
> implementation is wrong, or it is incorrectly spec'ed for this job and we must
> use flush_tlb_range() for all arches.
> 
> I was the one who added the optimisation to the arm64 implementation. From the
> generic docs at Documentation/core-api/cachetlb.rst:
> 
>   4) ``void flush_tlb_page(struct vm_area_struct *vma, unsigned long addr)``
> 
>         This time we need to remove the PAGE_SIZE sized translation from the
>         TLB...
> 
> So my interpretation is that we can only use flush_tlb_page() when we know the
> TLB translation is PAGE_SIZE. In this case we have no idea what might have been
> there previously because we dropped the PTL before flushing, so we have to use
> flush_tlb_range().
> 
> I vote for changing this to flush_tlb_range(). Alternatively, if others think
> I've misinterpreted the spec, then we should improve the spec and fix
> flush_tlb_page() to conform.

Following the offline discussion, we concluded that
* flush_tlb_page on arm64 doesn't match the API's expectations 
* flush_tlb_page documentation should clarify the expectations  

Hence I will drop this patch and send follow up patches for fixing the
arm64 implementation and clarifying the documenation. 

Thanks,
Linu Cherian.

 
