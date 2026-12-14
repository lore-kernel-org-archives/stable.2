Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243562;
	b=scIg0E6ClJk60n6fk0+Jz00DXrM5tkDYQmeernpILw0VoIQ8y2611PcyS0JEfVNhF7VZ
	 s9wcwDy5CvahJgssagPKvAn+kURqUhcosERnhGravM02N/B6yZHwpu0OA+/jx4kF0wKU1
	 qtWhq6IoocBFN99rq0FV2jRaLmm6TGXFaFHVSQHw5jrvlHHVC5buaBP5zDF9b0EvYSZot
	 dutAAdQyvOyBDdJi65ES2hJWjaEdnSMN3tjcWtwXgDzeL/H4nrSJRP25Xf3PDYv6+vdvU
	 BDi04i27ITJ1DvCUEZaEEsvtNZgwO/+bUmxWUvwtJGL7m806l6g+i2OHxt/S8Il93fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mZ97qRascjTon+Cg/w0GhXlKRB7/n26FFzXUQUFpVmw=;
	b=cfOsYDxWoZf55mZBgThJX0xucIOFOcLrDfVc1H7SESrCtKyn1lFlVzbioACWiESzYzjE
	 tiMMjipJHe2zdybIroyEUaNKYgyzNFWprTb6ssps+BJHhAYn6A68aKhdMS0BQThT0ylhK
	 pX01uta5nu8//4vyAAKYaYBolFRwKUx4TVblOcmagvoRY/xLcuUqpZAX5lPzuU5ED2Lez
	 dvCnaSJzZCIbkwMG+/NAoZe8aULbaFFHOhWbLcjOOl9cNWnIcU/Ip7uiv70vPDiIZgzqK
	 eeWnraJ5vccUtM/W1hNAhTBedeBxWbJ36a/elGGkFafHIZX2uKjAyUMUMbgrfOldE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aboRRUjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB2C606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aboRRUjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF231F01563;
	Mon, 14 Dec 2026 10:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243562;
	bh=mZ97qRascjTon+Cg/w0GhXlKRB7/n26FFzXUQUFpVmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aboRRUjGK4/Sh8Ex0o8VQKQMLApk8lntyGhR4id7/nP60P/xJZXFD3u8kPo7vCxQ4
	 t5VqimZp9OjNGq4ixlCLIsKxwiJ10X9ddECCRXJ6+z/P9h3n1x+GQuGxRaBJdzbVIW
	 4HGiaN1Lcu+Vl7TlO31KQqDpO8rSbT29Gh35LP5NagE8fI4HNuGsuzKZBZU4fkhZfD
	 DI1RCHjQ0o9MCZQS5cL9SBHZOKXnULSU9d6X4M6IcewkAPpKWjka8PnuM0nZg6fjn6
	 JsDiFfNNf1ZKdn7IB2R5ewXGeCQTMFMeBwc5wd+4l3gXuwu/zvJAG9AXKsaTiXcjvb
	 1P3EMxT65fNmQ==
Date: Mon, 14 Dec 2026 10:19:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: thamrinjonathan@gmail.com
Cc: stable@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Sasha Levin <sashal@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
Message-ID: <ax_ABGlLnMbfTdoq@gremlin>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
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
In-Reply-To: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>

On Sun, Dec 13, 2026 at 04:51:27PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
> When ->mmap() changes the VMA flags, __mmap_region() retries the merge.
> If that merge fails with -ENOMEM, it falls back to a __GFP_NOFAIL
> mas_preallocate() so that the following vma_iter_store() cannot fail.
> That preallocation relies on the iterator still describing [addr, end),
> since commit 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling
> in rare merge failure case") dropped the explicit vma_iter_config()
> there.
>
> Since commit 97f295d2d436 ("mm/vma: update VMA iterator state on error
> in new VMA merge") in 6.12.119, a failed merge that moved back to the
> previous VMA restores the iterator with vma_iter_next_range(). This
> leaves the iterator on the range after the previous VMA. That is the
> gap, which can extend past end, or, for a MAP_FIXED mapping over
> existing VMAs, the first old VMA, which is still in the tree at this
> point. Before that commit, the iterator was left on the previous VMA,
> which is not [addr, end) either.
>
> The NOFAIL preallocation is then done for the wrong range, and
> vma_iter_store() writes the new VMA with a store type computed for that
> range. In the MAP_FIXED case, old VMAs that should have been overwritten
> stay in the tree after vms_complete_munmap_vmas() frees them. This leads
> to a use-after-free of a vm_area_struct (for example in acct_collect()
> at exit) and to bad page map reports.
>
> Set the iterator back to the new VMA's range before the NOFAIL
> preallocation. This also covers a failed merge that did not move back,
> where commit_merge() left the iterator on the merged range.
>
> This needs an allocation failure in the retry merge, so it is hard to
> hit outside fault injection, which is how syzkaller found it. On
> 6.12.121 with KASAN, the reproducer crashes the unpatched kernel and
> runs clean with this patch while the injected failure still hits the
> retry merge. The mm selftests map_fixed_noreplace, mremap_test,
> mremap_dontunmap, mlock2-tests and madv_populate give the same results
> before and after.
>
> This is a stable-only fix. The retry merge in __mmap_region() was
> reworked upstream after v6.12 and mainline no longer has it there;
> __mmap_new_vma() sets the iterator range right before preallocating. So
> there is no upstream commit to backport.
>
> Fixes: 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling in rare merge failure case")
> Fixes: 97f295d2d436 ("mm/vma: update VMA iterator state on error in new VMA merge")
> Cc: stable@vger.kernel.org # 6.12.y
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

Ahh damn yeah, it's the merge retry we got rid of in mainline.

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Stable-only fix for a 6.12.y regression; mainline does not have this
> code path.
> ---
>  mm/mmap.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/mm/mmap.c b/mm/mmap.c
> index e2c51c6ed8..a62c130ffd 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1515,6 +1515,12 @@ static unsigned long __mmap_region(struct file *file, unsigned long addr,
>  			 * ensure the allocation for the store succeeds.
>  			 */
>  			if (vmg_nomem(&vmg)) {
> +				/*
> +				 * The failed merge can leave the iterator on
> +				 * another range, so point it back at the new
> +				 * VMA's range before preallocating.
> +				 */
> +				vma_iter_config(&vmi, addr, end);
>  				mas_preallocate(&vmi.mas, vma,
>  						GFP_KERNEL|__GFP_NOFAIL);
>  			}
>
> ---
> base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
> change-id: 20261213-m1-mmap-retry-ed089899ce7e
>
> Best regards,
> --
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
>

--
Cheers, Lorenzo
