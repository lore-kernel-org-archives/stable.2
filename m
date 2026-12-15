Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316615;
	b=Sh5ltb4zmQ1gmfpoxQAcEBDt9BQbtcTRA+wiTKisIHdnWN2B9A4lDZzAir0Ej61zeTUC
	 ZtjAW9SDJn9PYCGIOaWoW8BMp1a+nZOsgf0j3lK6XQsXHvA6Zy7Bjy03DhvidLTrUbOnj
	 CQWUJ0wMU72Q5PKbjCGNWNplgZv6RgNgDHkbPjjUsQDAvkSh8jtPSi+Qb3jzB584nc5as
	 g8L+D8/TwWA0IglNGOz6Yx0jzrd5GVAkyLG/9qRzxnIetYx9mZOUAEJOq+/OZcMUtyZ/Y
	 y7ASYt82KShtbr4M9xoXoVxgQhtgWxWGfSHME56K+PJ1qePs5ZngL2BbYoVYOuJOOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316615;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hlREFEL3JP+J/i58KbdKD8oOdMuAjItYdatcIvzuR+A=;
	b=SNiQuAUKC00AHShv8U8ZNZsRrMJoffBGNN0iwXzPmz66qthlwQPk0mir2gcq1ZRHnK5Q
	 SSnw52GhnSxLn6xWHf4M60QxkGfhjypRHz+nioL1TkfVBP3PaJGYihESs9xBy1jetzvFf
	 poA56x7FfZK9MQqgvcuOWbpdPOhgmH1UjSPddSoqBS1babCi1vxX0AwWhnmtmg9G7vczd
	 fWr8embUVLmlV8CRxcPiP+E2cXxE7LKyV098sMDkV14QnTYnIftTdEOONITF22qctyZZN
	 Xb7mNs0243SycQvTPL7mARngRmwhTAZjuIM5YjYg8vF3a4oMxi405l4UXGcRIimaAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=No9Lkh61;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1538D606A31D;
	Tue, 15 Dec 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1538D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=No9Lkh61
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3EF641477;
	Mon, 14 Dec 2026 22:36:51 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 30C153F86F;
	Mon, 14 Dec 2026 22:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797316613; bh=L3lOemFSr00hGnRb1l2hjdeUtbtSz+gAiqoS2tOwVfU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=No9Lkh61vfe3OuXXPjvgDXD/7sXZsKuocUyoF4rimHcwRIUPJLtg/jGktJLtWc32p
	 yO5RooduJtfcZAhhFp/Nwgq+PFE2g6xE04MbW/KQp6H4ECtRyq/AsO88DfNCyUBN1F
	 ONZufdEuXpGdB6drLU82eRYomuUZFuIc9tt9joDQ=
Date: Tue, 15 Dec 2026 12:06:50 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before
 dropping the PTL to split a folio
Message-ID: <h6dxp2m6532vm4kzhvmxubwp4krpqwzb4svkyv6beqm56gbvyp@luki2ddizdi6>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
 <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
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
In-Reply-To: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>

On Mon, Dec 14, 2026 at 10:38:47PM +0100, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
> > migrate_vma_collect_pmd() replaces present PTEs with migration entries
> > and batches the TLB flush across the PTEs it collects. Normally it
> > flushes before releasing the page-table lock. If the walk encounters a
> > large folio, however, it drops the lock to split that folio while a
> > flush for earlier PTEs can still be outstanding.
> > 
> > A concurrent zap can clear one of those migration entries without
> > waiting for the locked source folio. Since the entry is non-present,
> > clearing it does not itself require a TLB flush. A subsequent fault can
> > then map a different page at the same address while another CPU can
> > still read from the old page through its cached translation. This
> > effectively breaks coherency and applies to at least x86 and arm64,
> > (presumably all architectures are affected). Additionally, on arm64,
> > installing the new mapping can also violate the architecture's
> > break-before-make requirements.
> > 
> > Flush the collected range under the PTL before dropping it in either
> > split path, as the normal exit already does. This ensures that a zap
> > taking the same lock can remove a migration entry only after the old
> > translation has been invalidated. On retry, start a new batch at the
> > address of the folio that required splitting.
> > 
> > CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
> > ========================   ======================   ====================
> >                                                     VA -> A cached
> > migrate_vma_collect_pmd()
> >   Replace PTE for A with
> >   a migration entry.
> >   Drop PTL to split a
> >   later folio. TLB flush
> >   for VA still pending.
> >                            madvise(MADV_DONTNEED)
> >                              zap_nonpresent_ptes()
> >                              Clear migration entry.
> >                            Subsequent access faults:
> >                              do_anonymous_page()
> >                              Map VA -> B.
> >                                                     Load VA using stale
> >                                                     translation VA -> A.
> >   Flush collected range.
> > 
> > Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
> > ---
> >  mm/migrate_device.c | 28 ++++++++++++----------------
> >  1 file changed, 12 insertions(+), 16 deletions(-)
> > 
> > diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> > index c2c5dbe603d8..dd03f6a6f667 100644
> > --- a/mm/migrate_device.c
> > +++ b/mm/migrate_device.c
> > @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
> >  
> >  		if (ret == -EAGAIN)
> >  			goto again;
> > -		if (ret == 0) {
> > -			if (unmapped)
> > -				flush_tlb_range(walk->vma, start, end);
> > +		if (ret == 0)
> >  			return 0;
> > -		}
> >  	}
> >  
> > -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
> > +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
> >  	if (!ptep)
> >  		goto again;
> >  	lazy_mmu_mode_enable();
> > -	ptep += (addr - start) / PAGE_SIZE;
> > +	start = addr;
> > +	unmapped = 0;
> >  
> >  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
> >  		struct dev_pagemap *pgmap;
> > @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
> >  				if (folio != fault_folio)
> >  					folio_get(folio);
> >  				lazy_mmu_mode_disable();
> 
> I have a very similar fix pending here. I don't have the hung above.
> 
> In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
> the flush_tlb_range() later.
> 
> > +				/* A zap and refault can replace our entries after unlock. */
> 
> And here (and below) I have:
> 
> +                               /*
> +                                * Once we drop the PTL, the migration entries
> +                                * can get zapped without a TLB flush.
> +                                */
> 
> (I think this is clearer)

Seems like migrate_vma_collect_pmd() probably should be factorized into
some helpers along with some comments in order to make these TLB flush,
pgtable unlock ordering requirement bit more evident ?

> 
> -- 
> Cheers,
> 
> David
