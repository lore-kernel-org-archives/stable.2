Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538371;
	b=Ilvjth3gWNvkypsnqHyomrsMI91D1kXi/XEcLOFX/yGhcrnNGgCpaylBseKdadzVYoQ0
	 dakpsAWYbE7QxwapNeJFO+cLH5IiyzR1x/2hDH9XGxaW7uAYZjMyFQ6LX5IJAJQjUlHQ2
	 5E8RYdfvG/K9JoOSwl4pfmmG5b9DAeQYCVksIme4pwpMiH23k9GGBpk5HY4W8mtUQ205W
	 zMYTolPF1c7PIclaScb2Z8XYzNW+LXfUW9bPJCWjMgNsna2tiv4xX3LeCETZ39+Z+VjNp
	 /NaRy1E7OnNA+YIMkx5CA+JGb8zxuQs6oE8lkyuhZV13AyqrL6yps6Noiv7dMerAq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538371;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SlhsRbJ6XWeHWlPI9WGdwVqO6w7je/9GEGduUkEAXOk=;
	b=YBYvM+48Z+xPUipz0BA2oXsWoPQFNMXcA82U07Rlm/5xLRQafPCgWdFUhHSrqL1aR1yq
	 VDO4hs3wGmDX8IrKiovf7FR36lHCGkByECx/epnJSTn/itGyaxqnK8gW1QG9FQgho/5nD
	 6MXqafUEth28QAiTc5gmnwpAcpwq8WbQuZpfWzBUTWMiZX6co1GIPZrWovfi4calE81Nm
	 BzKOil47dSgl6kJ9M+B985HUaLBIjUQPEEtKfVPYrw5dNZHuy3hl/W5VKQLY214zIlL2w
	 vx2qAVPeVQ8NH0mlVBtT2m9qyH990/vUecaHtAaVuNlR/nJWmUG1HJrv3tzzP9rWzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbSLgGey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F35606A338
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbSLgGey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6284E1F000D9;
	Thu, 17 Dec 2026 20:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538371;
	bh=SlhsRbJ6XWeHWlPI9WGdwVqO6w7je/9GEGduUkEAXOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jbSLgGeyFAJbHOz0PqwDgRD8vOm+Y4wwqBa/yIq4Z+9FB8SFuvb76W5xsvWu7bpCP
	 kWiVtmzkifbJWffDmHXdl5d+56mum2+KGdal3pX9IeOAG6RmMdFe2o7vm5Us15Cg6A
	 s0ORYgGhmDvUHD7sAdYRlxjWu73f9obUkgROQAWdLs2XxXY1gv7WsQ7m2wsBg8fX7U
	 MA06fR91fc8CBRHG+/TM70/f3VZ/zBU9vKZNLilEXMAwFEw2eP1BKVLFgq9FB7j5qr
	 e6RozVD0MURS2md2QxCMPFtOg9+xuI5wIAoT4hMgVK2FA8PMNr4HHDEk+KzKb1y93w
	 aDd291rew/Tog==
Date: Thu, 17 Dec 2026 20:12:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Manas <manas@hacktron.ai>, 
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayRCJRRzGAhhgJCv@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <179753173962.2329398.5797303452277620708.b4-reply@b4>
 <179753232350.2329398.943467758724804856.b4-reply@b4>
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
In-Reply-To: <179753232350.2329398.943467758724804856.b4-reply@b4>

On Thu, Dec 17, 2026 at 01:32:03PM -0500, Gregory Price (Meta) wrote:
> On 2026-12-17 13:22 -0500, Gregory Price (Meta) wrote:
> > On 2026-12-16 16:26 +0000, Lorenzo Stoakes (ARM) wrote:
> > > On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
> > > child, leaving it unfaulted, but retains the parent's page offsets.
> > >
> > > If the parent VMA was faulted in and then mremap()'d, this violates the
> > > invariant that an unfaulted anonymous VMA has page offset equal to
> > > vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
> > > should the child VMA subsequently be split.
> > >
> > > Reset the page offsets when clearing the anon rmap.
> > >
> > > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > > Reported-by: Manas <manas@hacktron.ai>
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  mm/mmap.c | 2 ++
> > >  1 file changed, 2 insertions(+)
> > >
> > > diff --git a/mm/mmap.c b/mm/mmap.c
> > > index 7618e72766a5..0471c8d41b71 100644
> > > --- a/mm/mmap.c
> > > +++ b/mm/mmap.c
> > > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> > >  			 * don't copy pages for the current vma.
> > >  			 */
> > >  			tmp->anon_vma = NULL;
> > > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >
> > tl;dr: sashiko just wants this instead
> >
> >                         vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >                         if (vma_is_anonymous(tmp) && !tmp->vm_file)
> > 			        vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> >
> > if that looks reasonable, feel free to add
> >
> > Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> > Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> >
>
> (to be clear: i've already tested the above change, reproduced the vDSO
> issue, and it solves the SIGBUS)

Yup a fixed respin is coming, I'm just going to abstract that :)

--
Cheers, Lorenzo
