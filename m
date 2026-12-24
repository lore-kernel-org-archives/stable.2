Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129270;
	b=v8Sv08T7bwteBXEe4Kg1r3EIbAg+VBSTvBf8MyO4I3Ex8N0OO3urRLyxdR6ww7bQJmYi
	 In8Kte9g4fKyrFb4s2IPY9PsZBRFcU8v6685o15Ry+YBAB1H5S4yQkavV9815T8MISV8v
	 +SAOJYgaW03HLNKWmxZR3+fyg7DSQ7IAWv1H0GCx4xiv4l4/CAFZenpJxst1B7QmHJuoK
	 zDZZXCplqwIJMqm5SrCkZ4ynC3QKS4XswO6oV2xm5EK3FoYcPEm2RN9fmHvyECDOfl9II
	 2DicJI3BaatgCzT7mZGR539FSebGNRdmUqKrh0RqwurL+fCAqWr/qKk2ShP+v2dDAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tlkk91zlIxyLaNssXC0qaVdJYExl1uUhFiuwquJ1Hw8=;
	b=CFHaG/USP0k/LPp5T9qMgZvgTIr1Ja2BL9ICr19heSMLGNp5h4Z1Mu66xtMHAJNHkDXm
	 RaiuTxzZ+Innq/ig66K1qF+RFWAir+7l2Xv3/8AuCZ6FZTv9DZw6cFGpHoN4joPh8rgZ8
	 O6XpKAkhv2eiilQN6AMJx05uLfRlwABX7xr1d3ZeSDojD+1r24c1fJOvvC8zyVHmCeiUe
	 kC0hsuz5VKXXEHIolQVU0WK2lRYEd1n47mIgSE5BoHMr7YcQrPeYac/rmfBSfLL55Lxgk
	 7NKwUPOLzqJ9Qk9XnKZEL1gpxoim6me2SMD/pisr5fp10BirU2CkD0G+qnyq5NsCcrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmowv0hA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90C9606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmowv0hA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932221F000D9;
	Thu, 24 Dec 2026 16:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129270;
	bh=tlkk91zlIxyLaNssXC0qaVdJYExl1uUhFiuwquJ1Hw8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bmowv0hADYnGNGvp6og5ZRh9oSk5iTZAOcH1xiDUBhq+SiIYmYFz25t23mGsZ+GSn
	 VZztY1eunL/zI+FnAbPHLcz7XZ/DXFnKh/qYPh2oLcgsTsDjOKcEo9he3/I5AKT/wQ
	 KihHYF/dnRoBAAgDAu0NDrFNRBb8o6+yq5dllubcRN+PwtpolR1KiceGAt2Mk/pN9z
	 JPChmcRG3JBMbXN+5FahuhtqiZycDV5MIPXjxxedgwwgVpUVcpbvXipHyP37EIhBb9
	 bIuxgM+Qy3NvHhA35hm+7AiJj2TAqabFpNRIRfCg84DYaKw2a54waVp9dE4fTeYEic
	 O+FKDDLfdh4PA==
Date: Thu, 24 Dec 2026 16:21:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-ID: <ay1GX2pDJuPSkHf3@gremlin>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
 <2e80f701-3377-4d9d-8303-d38950f29d79@kernel.org>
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
In-Reply-To: <2e80f701-3377-4d9d-8303-d38950f29d79@kernel.org>

On Fri, Dec 18, 2026 at 11:31:58PM +0100, David Hildenbrand (Arm) wrote:
> On 12/18/26 12:25, Lorenzo Stoakes (ARM) wrote:
> > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > child, leaving it unfaulted, but retains the parent's page offsets.
> >
> > If the parent VMA was faulted in and then mremap()'d, this violates the
> > invariant that an unfaulted anonymous VMA has page offset equal to
> > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > should the child VMA subsequently be split.
> >
> > Reset the page offsets when clearing the anon rmap.
> >
> > Since this operation is repeated in a number of places, introduce
> > vma_reset_anon_pgoff() to abstract it.
> >
> > Note that in each case, if the VMA is file-backed, the page offset must
> > remain the same. Only pure anonymous VMAs have their page offset reset. The
> > anonymous page offset, however, is updated each time.
> >
> > MAP_PRIVATE file-backed mappings also retain their page offset, as this
> > indexes the file whilst the anonymous page offset indexes into CoW'd pages.
> >
> > Despite my best efforts there are still 'special' VMAs - that is VDSO,
> > VVAR, etc. - these have no file, but are not anonymous, and thus correctly
> > retain their page offset.
> >
> > Add a check asserting that no VMA undergoing reset has an anonymous reverse
> > mapping - as resetting a VMA which has folios pointing to it would be
> > incorrect.
> >
> > Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
> > separate vma->vm_file check.
> >
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
> > Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> > Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>
> Jup, looks good, thanks.

Thanks, will queue in VMA tree! And test out the process a bit...

--
Cheers, Lorenzo
