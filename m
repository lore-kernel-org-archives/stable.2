Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984879;
	b=egPokiiirlF7a5ki1iS4z2HTi4DOIlh80HsQtnIEgH9LinigVcRRzt+Jyl3mB++/uoCP
	 Zu9aW0/SaaSaMiLBIBG7Wcq5sYyUgp83Hyk2dnciYMNNyKlosWJMDRjVCORj5Res82R7K
	 2QQuu91M0wssUf3XfvPr6C2NglmaDNFmDop9lWyRi6PWWNqoV1m39/8SaYFYX43/4/9Nr
	 U+7H8uTgWT2E9WWrx2skJ++MNhr/RwQRVg545aWmTntw3Sv2wkPWG/6btk85LJXn+EtSn
	 xlymvwNb07NYpRcJncJ2b2U6lrX9U+5NxpRCgC49MOdZqj5hvqZW/sf6nHsxcbJciGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hvFNkHOZTarAZPKwuMQBwdNnE+f2MMrrmSER22l+F68=;
	b=ajFds77/RQWlRyZPfLCwve064NBKLgn7N4vVzqiCCJOY2KDTi/IjYlFNf6Hp5+40PHRr
	 XzTnrT1oIGFmf9Uv7oKMxUkhcMt3dYjP8c/2GEpZh14hTwCjnHzRzQoHsh4FppjOeTI22
	 RiNnzr0I2/SfscbBAsDKkLWNj09+dT2yDYT+h4GqNrvpPY7xbbSY+FgpmWPHJR9epnYGa
	 RAu9Ltcjxp4SCGLjr8wClh0L3JFkHkvbnZSXdAEwIg6RyrN+ipy+cKQi6LC4MNuXykW/M
	 HKqqsEs9xjJdQztsrWLwaAB5b2bPaCp88Zkj1YD1IhEIOaxHxHpQqUZaZ6dUBYLuvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bfeKBSI8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B38A606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B38A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bfeKBSI8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7E981476;
	Fri, 11 Dec 2026 02:27:55 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C732D3F86F;
	Fri, 11 Dec 2026 02:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796984878; bh=AjL2gePO4PiWYpIc8PHW+/VOVvIzPKpSG1Edn0/sYpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bfeKBSI8jtO9F2qT+fIO4Kmo+IaHM/gF246GdahzgoKYl6dtzWQUsgGYI1Ie8vJuw
	 /dLlsbIDxyy1GlnHwrKP+IL+cg+Ig5Sq44Ohv8ATp/pBOv/KG2oCwNl4dsoUx7m465
	 fJhbvcYUJ4xEpY/xxNnvU7pYZz0uSHO3rntEVSNg=
Date: Fri, 11 Dec 2026 10:27:53 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
Message-ID: <axvQKcJZOV6gW5CF@e129823.arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
 <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>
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
In-Reply-To: <a307c0bf-fb77-4fde-8c8c-c9ce88cd635a@gmail.com>

On Fri, Dec 11, 2026 at 10:45:57AM +0100, Jose A. Perez de Azpillaga wrote:
> On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> > When populating a file mapping whose reads repeatedly fail,
> > __mm_populate() can retry the same page indefinitely.
> 
> [snip]
> 
> >  		/*
> > -		 * Now fault in a range of pages. populate_vma_page_range()
> > +		 * Now fault in a range of pages. __populate_vma_page_range()
> >  		 * double checks the vma flags, so that it won't mlock pages
> >  		 * if the vma was already munlocked.
> > +		 *
> > +		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
> > +		 * the faulting page with FOLL_TRIED, so the fault handler
> > +		 * reports errors instead of making us retry forever.
> > +		 *
> > +		 * The VMA may have changed while mmap_lock was dropped.
> > +		 * This is acceptable since this function looks it up again
> > +		 * and populates the mappings currently covering the
> > +		 * requested range, rather than preserving the original VMA.
> 
> these two paragraphs can be a lot shorter, something like:
> 
> 	* After VM_FAULT_RETRY, fault the page again with FOLL_TRIED
> 	* so errors get reported. If the VMA changed meanwhile, we
> 	* populate whatever maps the range now.

Much simpler. Thanks.
> 
> >  		 */
> > -		ret = populate_vma_page_range(vma, nstart, nend, &locked);
> > +		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
> > +		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
> > +		retry = !locked;
> 
> why not have __get_user_pages() drop FOLL_TRIED after the first page
> only the first address fired the retry:
> 
> 	nr_pages -= page_increm;
> 	gup_flags &= ~FOLL_TRIED;
> 
> and here:
> 
> 	ret = __populate_vma_page_range(vma, nstart, nend, &locked, retry);

My preference was to keep retry handling in the caller, as
__get_user_pages_locked() already does by retrying a single page
with FOLL_TRIED.

For __mm_populate(), we also need to re-evaluate the VMA after dropping
mmap_lock, including the populate-specific checks and the choice of
FOLL_WRITE versus FOLL_FORCE. __get_user_pages_locked() looks up the VMA
again, but retains the GUP flags supplied by its caller.

I initially tried adding a corresponding locked populate helper [1], but
handling VMA changes there made the implementation more complicated.
Keeping this in the existing __mm_populate() loop seemed simpler.

Therefore, I would prefer to keep this fix local to the populate path,
without changing how __get_user_pages() handles caller-supplied flags.

Link: [1] https://lore.kernel.org/all/axJ6F_epADx0JFqx@e129823.arm.com/

Thanks.

-- 
Sincerely,
Yeoreum Yun
