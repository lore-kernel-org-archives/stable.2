Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129391;
	b=3cx7NIZja2PfWnKDCvaBrJSoWYO/gyZNrPy08/zfMiaf4fKUfhfYrt4CyJNvErhUpbkP
	 Q5FhyoVqXz3FWFA1G2zQPPEqTk3+j71Dh8pPKIooRMx0L3O/JszpQRoWuN/akWkhYDWuQ
	 qJBqboKsDiXcVfaKDq4YsUsO7tjwTPN5IuppOtR44lkzPIHMqlKAIeUC2WWAWzUZ8YRas
	 SXkXl4h+zgyyb9cdRUZV8VHwx7cBxlz5lkak72SWCBI5SafHCSGU+f9J8f+A4B4bl/SzS
	 3bgnkCrAasEYxlZwJC89KvmdHKjYNCr3BV9CE5MfkSe+wafttFjDXKjJ6b7bPwU7qGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FkiHhNzOR8ATHgrplPvxJ4eRcUasAINC5QPiOCYfjLA=;
	b=NuHK3DJHiqKw28VYqTq2j4QubHSPDoZggLI2YPmpnI/pO/rvsgD9kSdThumklFqwenDB
	 VEr+kQ2BhhUOGc3RIeN4RguRCRkSzp/3z2Rz1B+TVNcQqvo3dwxwJNMg1MysucJ7MeUud
	 Cw24XPNGOD8h7S1C55tBkgxarVskEA359FE1t+xTGMOosa8qPo7KezwDn6Mco5Q6zSCLA
	 9arhBpRMelfd5jqDZNdGXFN+Ukq33NvUJLctCgUpCvR+X3ZNkvJ8uJ8BvM5dF1KniaA+7
	 jPKSMr008dR+HdWfGDEhzn74fi4JEoZXywRO/JIJ1Jmc6BkM+6fsa/zw95RFb7kZ7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAwNNFc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26768606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 16:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAwNNFc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DA71F000D9;
	Thu, 24 Dec 2026 16:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129391;
	bh=FkiHhNzOR8ATHgrplPvxJ4eRcUasAINC5QPiOCYfjLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kAwNNFc60BMXBqeMCBaV37D1mCTcJVV/TwOli1irPEVGzVZLJlYLJb8t8rsUAKmOu
	 Q4dc70unGdg/5lohpZmZPZyPTAPvFmUWD1elTA05v1MM9WuNJZvhYS72yQVY8jWzNv
	 HWTpeUGXt9F/WxpT0zxgE0kyMAKfsg+jahoCBHTj9sRUU2B6OjU5eXaZ8K1DITeokd
	 fi6Dk6+zbfdw6sgQPEBSgMB8OtMr8rcP80ehACZreNC4NkIaB16bQMCl3Lx2QHVNeh
	 +vFEtsuvHVvkAIaO9zOOgWkSrV3k+DcIL57EYwrjDqtIRKODa/qaM17LA5L5uOO3W1
	 4Yr0bWZGMtDxw==
Date: Thu, 24 Dec 2026 16:23:05 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Message-ID: <ay1GwWQbBvDJjTSO@gremlin>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
 <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>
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
In-Reply-To: <1e82acdf-63fc-43ce-b57e-ba9022a0b9a3@kernel.org>

On Wed, Dec 16, 2026 at 09:31:02PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 17:46, Lorenzo Stoakes (ARM) wrote:
> > A swapped out large shmem folio is stored in the page cache as a single
> > multi-index entry, which however contains the swap entry of its first page
> > only.
> >
> > mincore_page() as a result incorrectly looks up this entry for every page
> > in the folio's range and checks the swap cache for the first entry only,
> > thus misreporting residency.
> >
> > This is an issue as the swap cache may contain only some of the folio's
> > pages if it is partially swapped in.
> >
> > For instance, madvise(..., MADV_WILLNEED) could read in only the first page
> > of a folio, after which mincore() reports the entire range as resident.
> >
> > Fix this by introducing shmem_swap_entry() and using it in mincore_page().
> >
> > This function looks up the entry and its order under the i_pages lock and
> > offsets the swap entry to that of the page at the specified index.
> >
> > While here, de-duplicate shmem swap sub-entry lookup with
> > shmem_swapin_folio() in shmem_swap_sub_entry().
> >
> > Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> > Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Rik van Riel <riel@surriel.com>
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> > v2:
> > * Factored out a helper for offsetting into a large swap entry and used it in
> >   shmem_swapin_folio(), as per Baolin.
> > * Collected Rik's Reviewed-by, thanks.
> >
> > v1:
> > https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> > ---
> >  include/linux/shmem_fs.h |  1 +
> >  mm/mincore.c             |  5 +++-
> >  mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
>
> This is ... mostly shmem.
>
> So I will take this through core.git ... once we approach the new year :)

Ah OK, was wondering if it made sense to take through the VMA tree, but
yeah... that diffstat answers the question I think :)

--
Cheers, Lorenzo
