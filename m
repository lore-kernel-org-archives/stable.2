Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501240;
	b=rJGKkxUOh92XRGXe4/SIHprySFp3WdUiDV7M/m7ktrEbfuQwmvuYRkVqXGX5MMYxkzxW
	 4ACzMJfPkLgfoymz+6aJIj9Vzbs708bSQ9a0L79mpK0rVw5JGMJNgk0qGhvCOBnf+8Zs8
	 HRBOb8N2PbtaASZd+TKRtKC8DmQiX62VU2u8KuwKiOCoeWSW6tsM4adACpXv+s+c6TEq/
	 4lvSbZGlHIyj28y0nRGzesHI7/mfAbuVdic5LvgzSmSuP6Mr2GSkshFqyQO9qbw48Fqz4
	 VBoFFoBdsO5QOyYuXVFfsGA9/uSNdrk3HYBPycXCZGHBBBiQsyyG3qt5mATNs3L6lUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6w5Kh+25TKAM/nnsS7hoEwRdE57s2icilRCOJxDMyn4=;
	b=MbGqea5va71VnfoiOZOedXgboI/pZQO5r1ffzy9tB6Uo3K+oEgPul7YMRAD4Grk/bwA5
	 ZbXXJNt00NITQQkmMQL5UWpEw4zg14aoHHuapFm7bmUTh/8CVBMdRuH1FaZD3NoY4V19W
	 BfUzO4HE+EepnARfJZnweKFRbroKKE1GpXHEEpl4fnFPinbHR/fNP+pZePS+cIV1c+J3u
	 eVflmOzBQ3zpOa6FskEVIjubdSLHjubuj+amd1AjuGxeG5HLkLcYhObp8oxxaBVpOybmn
	 PE0yyIgaS0MZIhxdRFdehrdg9rxxfozJJyOQBzQS9nM0XF/Xn9LRP7derl0DM7WB1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLjp6qUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EDE606A69B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLjp6qUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9178C1F01576;
	Thu, 17 Dec 2026 09:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501239;
	bh=6w5Kh+25TKAM/nnsS7hoEwRdE57s2icilRCOJxDMyn4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GLjp6qUcC+buQCB0v40OM8cok21N3V+GLaLXv0E3KenMaVpBUKN92zpKvFQdc2hDw
	 ZDLB4Emt5ipq8kj2o/YdwqsZkh2o+wzbu0KdVDTYbxGeHx8Ua4IAzC6TyGJ6HYt0Yz
	 Sqq/O3hSwwfdlJ/ciKgMsMtvPBs2RknQVkILRhHU6ILLcrA9ZbwViXxUiHIj/2ThwC
	 n1G5N7vIhNWC+W+aLJ6qIHQ89oqDwcxWp12JN3AZ/WzSd56KKNK8t8EoocJUOxvBFc
	 u5cKjlSUhoBMXYA+YgzI0Lel2mnKpVmZtCBLfGkl7aaqNGc9f1rsmCv4q233mOrXBD
	 q45v4OVkAoylQ==
Date: Thu, 17 Dec 2026 09:53:54 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Manas <manas@hacktron.ai>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
Message-ID: <ayOxH_E7Q1cfZIoc@gremlin>
References: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
 <bdf95ae7-a433-4e7e-8cdc-b8a5ad3304f5@kernel.org>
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
In-Reply-To: <bdf95ae7-a433-4e7e-8cdc-b8a5ad3304f5@kernel.org>

On Wed, Dec 16, 2026 at 09:29:56PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 17:26, Lorenzo Stoakes (ARM) wrote:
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
> > Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
> > Reported-by: Manas <manas@hacktron.ai>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/mmap.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index 7618e72766a5..0471c8d41b71 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
> >  			 * don't copy pages for the current vma.
> >  			 */
> >  			tmp->anon_vma = NULL;
> > +			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
> > +			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
>
> I was briefly wondering whether there should be some anon-vma reset helper for a
> VMA.

Yeah at this point I wonder if that'd be helpful actually! :) Will chase up next
cycle.

>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

Thanks!

--
Cheers, Lorenzo
