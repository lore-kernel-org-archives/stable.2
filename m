Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352818;
	b=XdartUZJVXLvJwEPWblLcU7BqMLNnwXLMLoWtytKmFbYraZLb8fkESRhfUfVNq7j1OwF
	 eM9nLPFcZv0pGRAYm6XqpqXEH/uC4IEsN9GQStilbuhFO7o5HU+7x9W5eb2Vex/pnrpyE
	 PrH9HXTgeqiVtwZqbUJlg/xePw2vT15FhT5QowqZugFlsEkcjuwC+WYB9g3tSQdn5g8vr
	 mbsOk4x/CmleCejK8o/5BQcjNCcWOfPOq/xYCAqhcRGNOBTuwMTv+cUIciCVh9xseqLZR
	 US0XDGlw83gRmGO5Qpf6OhGkvNzUbr2bJLNnLmTJqHWbdzHEjgu0HUg8HQLJ0uX2aCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mXs6z67vw5QZuZlzn9t2hrjHgpmVqbLmj+FSSJ4gQQo=;
	b=HnWqTTmpn325knH5qgjGEyrCPD0DKTnrEJ387n3/qX+ZkWcrj68bXpIvqTSsg5blJd6p
	 PbpigjI3/I6oWiUXjFR1LOKPlhs1rksaEzNjNPJ8j1mQFdSD6yNGOxUV9FnM6dTbabfGk
	 T34zgVfO/uqckdvPUkHnj4OD4IAr2koJUdKADQ8J6yFYsPYFXx+8ItjFHv9MaN4CdtdlS
	 4N0zleMT+5I08vwKzTppM3j6wFJvFtEKC7xXbGHD5lYtkbe0K0NMrYbzBWIexFLaQ/oLw
	 HMfBhcq0Kbx0fdeCJC2iQuIl10avlKWYlhB6TOXSWWMzANch0E3tqmOcjpklxodqvFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlB5ihSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FC3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlB5ihSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395BC1F00936;
	Tue, 15 Dec 2026 16:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352817;
	bh=mXs6z67vw5QZuZlzn9t2hrjHgpmVqbLmj+FSSJ4gQQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZlB5ihSG8vFOFUMVa4iW1hpGIay/lSUkxQt1rWdSUR1Up56ti0phkIV7MTxPm0mAs
	 aTuUP+h/gRfy6OKATRE47jgWp3tympaCrfSYfKNmPnTvl7wUt+T75As4E9ckcxY0D9
	 NDmtMt8lPB3QDLaUjeovySQ6+MC0dvmj6tZBbRdZbyrdxVLol9GPg7TyIqm0x6AurI
	 4qtqhSStrFEK3ce2UL7XABVAtzhNXya8oIhFEJMnsLkP4qQWpFEr+C8uRykpc7/vvz
	 0CUfDpk0rWZ1qjcppWxo7RdnJGaWR2Npcf1tPZo3YYUhCf/XybiwRaZ3FKJnnTVDWA
	 igzcTuSWExvfA==
Date: Tue, 15 Dec 2026 16:40:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped out
 shmem folios
Message-ID: <ayFr9bWqoD1I-FDF@gremlin>
References: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
 <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>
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
In-Reply-To: <f28b1f73-c0ed-4f13-a4df-af705ac3535d@linux.alibaba.com>

(Sorry for taking a while to get back to this!)

On Tue, Dec 08, 2026 at 11:35:36AM +0800, Baolin Wang wrote:
>
>
> On 12/8/26 4:16 AM, Lorenzo Stoakes (ARM) wrote:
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
> > Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
> > Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
>
> Thanks for taking over this fix. I also think the shmem-related logic should
> be moved into the shmem.c file.

No worries! Will keep the logic in shmem.c.

>
> >   include/linux/shmem_fs.h |  1 +
> >   mm/mincore.c             |  5 ++++-
> >   mm/shmem.c               | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
> >   3 files changed, 53 insertions(+), 1 deletion(-)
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
> > index a5713109c843..cf2ac194df49 100644
> > --- a/mm/shmem.c
> > +++ b/mm/shmem.c
> > @@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *mapping,
> >   	return nr_pages;
> >   }
> > +/* Get raw softleaf entry at specified index, and the order of the entry. */
> > +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> > +		pgoff_t index, int *order)
> > +{
> > +	softleaf_t softleaf = softleaf_mk_none();
> > +	XA_STATE(xas, &mapping->i_pages, index);
> > +	void *entry;
> > +
> > +	*order = 0;
> > +
> > +	xas_lock_irq(&xas);
> > +	entry = xas_load(&xas);
> > +	if (xa_is_value(entry)) {
> > +		softleaf = radix_to_swp_entry(entry);
> > +		*order = xas_get_order(&xas);
> > +	}
> > +	xas_unlock_irq(&xas);
> > +
> > +	return softleaf;
> > +}
>
> shmem already has a similar function: shmem_confirm_swap(). Could we reuse
> it?

Unfortunately not - that runs under the RCU lock only and + reads the order
straight after the compare without re-reading the entry.

That's safe in shmem_swapin_folio() because there's a later recheck under folio
lock, but obviously not in mincore.

This is also why the mincore stuff has to be done under the i_pages lock.

>
> > +/**
> > + * shmem_swap_entry() - Look up the softleaf entry backing a page of a
> > + * swapped out shmem mapping.
> > + * @mapping: The shmem mapping.
> > + * @index: The page offset within @mapping.
> > + *
> > + * Large swapped-out folios comprise single entries in the mapping spanning the
> > + * folio's range, so account for this by offsetting into the entry as necessary.
> > + *
> > + * Return: The swap entry of the page at @index, a swapin-error marker if one is
> > + * present there, or an empty entry if it is not swapped out.
> > + */
> > +softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
> > +{
> > +	int order;
> > +	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
> > +	const unsigned long nr_pages = 1UL << order;
> > +	pgoff_t offset;
> > +
> > +	if (!softleaf_is_swap(entry))
> > +		return entry;
> > +
> > +	/* The entry is that of the first page in the range, so offset it. */
> > +	offset = swp_offset(entry) + index - ALIGN_DOWN(index, nr_pages);
> > +	return swp_entry(swp_type(entry), offset);
>
> Logic is correct. But shmem_swapin_folio() has similar logic. Seems we can
> factor out a small helper.

Ack, will do in v2! Which I'll send out shortly :)

Thanks for the review!

>
> /* index may point to the middle of a large entry, get the sub entry */
> if (order) {
> 	offset = index - round_down(index, 1 << order);
> 	swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
> }

--
Cheers, Lorenzo
