Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418682;
	b=d3BJTqW+cxstUZ4O6o4U2WpjHh4ncyLK1q2epyxl9+BeyiAxNYEjht74xmEJhRgTO5Uh
	 fyGgqGinBYh7Rq2j+JXk32gYbE4GXgSrl0mbY7YK5c3WD4/VhqWGKU9BUuU4hlwApD1Vw
	 OhjLQ7LBwRvPPxfK2+X+/1ljHZRDosmMwpUfasBN/Fpu7dMTmBG4pxBovnPHkjqvwebZc
	 laBYayXotI+rwacZ8ia+LPSumGe8R4YlTj9nR99EdUWxBxF49UmR6vr7aOjoKPNUpR8xv
	 wQAK8TaNUeI0aByQsTAgD472LLbmTQdfBdoNRuKC6/og/Ay3xaOe4YO7vvFlHPHrOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S5hON4vL4dPGMs+sk6BeSyOHXUm2dqbjZfIzsBD0coQ=;
	b=vR5IUqsDEUcU+R7Tiz23+H0Wp/lFIWOh4CI7zOoGGhiYqa3ax8+QvK1VCS/FFLYZq7nX
	 rKMiismr3h9H9nJSsEreRCdxQFm+Ie7EstoAQe9DatOFJt2pBxWQYaLycPnmndV24FDXB
	 62b8TTbzQI8d+MTYkjGvuqrXyOA2Szyjc9RhenZulClililH8V/A46iL93AfvrrLOWjQv
	 RSUmwe9+93iMWM7hF24SAA3v9+aNwK8g6lveA/9vSpMvsfVnHP7bcEZRHa5WJtJ0Llww4
	 RviEzoYD6g+a5SS5Iql5CiJAUL010BpZgGNDVyVRK7/zgQgJVkjGHL7vzShirsUzVFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnMRGotZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19296606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnMRGotZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247CF1F00936;
	Wed, 16 Dec 2026 10:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418681;
	bh=S5hON4vL4dPGMs+sk6BeSyOHXUm2dqbjZfIzsBD0coQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnMRGotZg2iyZdT2q21WQKDTNWWAAL0gti5oh5SA5THngIYFEQoYSCygauQ0q7ZgL
	 HgVmHnwBnTx5q5NlVUEOLi2KHHTCaF4Ria2wbENxyFS/VqAJhLhZ/BhME+NoKlDvJG
	 oh8GdkYuc14EhDvXyk+EYk8/Y24SdXE+2htSELA9ID4SvMuTs6IBSrb1AJgLaVRLUK
	 AjQyf7zjbYP14U2r8EtJjV8RE5pl3bFgW9XvCuAP4u88dHPpXnZ5e0ijSEYfChBG3f
	 p4Q1oDBW0E/dfUwBRnlr4Yahn+o4XQq1FuTYx55SkzDb1p5ei97nqswfNFMNCPXwq+
	 cA+bXWzDJll5Q==
Date: Wed, 16 Dec 2026 10:57:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org, Rik van Riel <riel@surriel.com>
Subject: Re: [PATCH v2] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Message-ID: <ayJuigGTMPARjoVd@gremlin>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
 <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>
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
In-Reply-To: <32098079-8c15-4a07-973a-f5fc52d50409@linux.alibaba.com>

On Wed, Dec 16, 2026 at 10:34:46AM +0800, Baolin Wang wrote:
>
>
> On 12/16/26 12:46 AM, Lorenzo Stoakes (ARM) wrote:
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
>
> LGTM.
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Cheers!

>
> > v2:
> > * Factored out a helper for offsetting into a large swap entry and used it in
> >    shmem_swapin_folio(), as per Baolin.
> > * Collected Rik's Reviewed-by, thanks.
> >
> > v1:
> > https://lore.kernel.org/r/20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org
> > ---
> >   include/linux/shmem_fs.h |  1 +
> >   mm/mincore.c             |  5 +++-
> >   mm/shmem.c               | 66 ++++++++++++++++++++++++++++++++++++++++++++----
> >   3 files changed, 66 insertions(+), 6 deletions(-)
> >
> > diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
> > index f89b4b151133..fecdc466a614 100644
> > --- a/include/linux/shmem_fs.h
> > +++ b/include/linux/shmem_fs.h
> > @@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct inode *inode, long pages)
> >   #endif
> >   extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
> >   						pgoff_t start, pgoff_t end);
> > +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
> >   /* Flag allocation requirements to shmem_get_folio */
> >   enum sgp_type {
> > diff --git a/mm/mincore.c b/mm/mincore.c
> > index 0fe50f8a7e62..1e4e8ab3bc57 100644
> > --- a/mm/mincore.c
> > +++ b/mm/mincore.c
> > @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_space *mapping, pgoff_t index)
> >   		return 0;
> >   	if (xa_is_value(folio)) {
> > +		softleaf_t entry;
> > +
> >   		if (!shmem_mapping(mapping))
> >   			return 0;
> > -		return mincore_swap(radix_to_swp_entry(folio), true);
> > +		entry = shmem_swap_entry(mapping, index);
> > +		return mincore_swap(entry, true);
> >   	}
> >   	present = folio_test_uptodate(folio);
> >   	folio_put(folio);
> > diff --git a/mm/shmem.c b/mm/shmem.c
> > index a5713109c843..783e4ac07471 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -1238,6 +1238,66 @@ static bool shmem_free_swap(struct address_space *mapping,
> >   	return nr_pages;
> >   }
> > +/*
> > + * A large swap entry is that of the first page in its range, so if index points
> > + * to the middle of it, offset it to get the sub entry.
> > + */
> > +static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
> > +		int order)
> > +{
> > +	pgoff_t offset;
> > +
> > +	if (!order)
> > +		return swap;
> > +
> > +	offset = index - round_down(index, 1 << order);
> > +	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
> > +}
>
> Thanks. I like this. :)

Great :)) you are a man after my own heart, then! :P It's always (genuinely)
pleasurable to see an abstraction make the code a little clearer/less
duplication.

Thanks for the suggestion!

--
Cheers, Lorenzo
