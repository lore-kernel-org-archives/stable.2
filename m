Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059395;
	b=WfEo+uxWv6AQMwwFY6abGBplRfR1l5eZzSjdbmz8SGXpEro+dKW5ao7Gygw8pfMJ3/5a
	 ECRsB1ZJJHq6IL1ENO+KLFghc0YLSwvoYyL4yGWIIHU+cSyv/UrAjI/LNVPPPucPKTjG0
	 7wVmdqBxcHcAZueuFoinksZcKdllgDaSTtaoTdxc56hysmadfcVgBnjTgYT1nBCxxxmNY
	 7BJip6tw01m7GvF6vMi0XRuaxqkSxq3GJzMD8GoY4FTFn8dMtu9qoqGSDA0/dNVe27Bw1
	 WgPQtDO16K2kMdsUdYHjNHzPqDgY3oDePA+mgYD2/vdRThmuiPPBcb0zJBQzhpzE1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059395;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NuzD60Y7OZdM7S8V6zMk7DL4nUCr1L2lollfkenwxYU=;
	b=JX6yQ3lctdLpr3cpU+DfVl8FvCYOgoqb1AfdRTKr5UOxCT/lkWxUtk3uXL/vGjn5X6vm
	 NtVGs6miFmMSZLKadT1AzlGGwuBFzFCpxQtY7HgXR70RHdRKPsHkN/BxJVOahNzJ5Q0vL
	 CYGqiz30vlAtC6rb64Opm5o6ESJL0E9HVvrxU25j5HV2QDsvmPiIu8trZJAPKfpCqtUxc
	 r5H9wYxjHbNMAq1VxgswP3LCQT8ITFSIVVBzGUgh7t6g5ldhreX3JF3xXA5RtzlcmzZq0
	 Fk/Bqz4QV28Wj7/eIfLJnxQiQeR8j2lAiriKgMLOyiD8gaH2zBMntRmwVgVb3A4zpYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ho0o7WSh;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D582606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D582606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ho0o7WSh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=NuzD60Y7OZdM7S8V6zMk7DL4nUCr1L2lollfkenwxYU=; b=Ho0o7WSh6fhoEeIHr09S2c0lA8
	pe9nfeHeLy9aiiDy03sRpESQvnD5xZGCnJnjoXee9hrCgnGwflbVxda8pcbFnYcBgKgm6R9Mh4WMU
	zrbRlJymqg8S0nKwIjiH/FzAxHTiKbOpQEtvZLU1NDZKsXmX1UvS6+ev6h3fVvhBJCESlPy63chw+
	tIu8UWusDljS2afrRfMVGMJZX8DSKV4imv+YrI0JDiuPmG/oqcEAkoc2FFtOyfdZZioPygcrxVDrM
	FXQ8n4f+eZn5OtYk5xixniXq25F5UkzeBDZ7oxAsoV9pq8TYqempOzz8tDn7OtkE3cJAccbZh+Xm1
	/Oz+83bA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgTNu-0000000E6kw-0gap;
	Wed, 23 Dec 2026 20:56:32 +0000
Date: Wed, 23 Dec 2026 15:56:27 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, Manas <manas@hacktron.ai>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs
 on fork
Message-ID: <l2snmygvrzerqid5gmgvpvb33rdpplsrqegtorm3efeuksmakb@6xc66rnryotr>
References: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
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
In-Reply-To: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>

On 26/12/18 11:25AM, Lorenzo Stoakes (ARM) wrote:
> On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> child, leaving it unfaulted, but retains the parent's page offsets.
> 
> If the parent VMA was faulted in and then mremap()'d, this violates the
> invariant that an unfaulted anonymous VMA has page offset equal to
> vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> should the child VMA subsequently be split.
> 
> Reset the page offsets when clearing the anon rmap.
> 
> Since this operation is repeated in a number of places, introduce
> vma_reset_anon_pgoff() to abstract it.
> 
> Note that in each case, if the VMA is file-backed, the page offset must
> remain the same. Only pure anonymous VMAs have their page offset reset. The
> anonymous page offset, however, is updated each time.
> 
> MAP_PRIVATE file-backed mappings also retain their page offset, as this
> indexes the file whilst the anonymous page offset indexes into CoW'd pages.
> 
> Despite my best efforts there are still 'special' VMAs - that is VDSO,
> VVAR, etc. - these have no file, but are not anonymous, and thus correctly
> retain their page offset.
> 
> Add a check asserting that no VMA undergoing reset has an anonymous reverse
> mapping - as resetting a VMA which has folios pointing to it would be
> incorrect.
> 
> Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
> separate vma->vm_file check.
> 
> Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> Reported-by: Manas <manas@hacktron.ai>
> Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

