Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486772;
	b=pqG82EUkUvJtR8uTYJITR41km1dodDRsIEG+I5kmCM5B4Uo9/95fEVfLBY4u802cF4Kl
	 tM8Fde0y9RfSboy6rA2YpCY/lKNtx1w01Gs1y6G3/UPvfPJ8zqo32nziIIGGlOghW5m4u
	 bSxfPUVCPnTCyy5fq8r+fy0ibriIniWqts5Uzdtr5A6GEIbCWF4Gj+ML88SVUWvjW0aie
	 IszsOmej0sa/8zxghDGQP6cj3xzBLKHSkT2pcrk4ILue0SNHVPdJYH7AsKqqGdMPY908t
	 b6TYhWBGl0EADsRdcVkjBhg6m0GwfIaxHYJXF6uFOdOXfAQd2Rcj6shhyvK3QH2LKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486772;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8KG2sU5hoekHzHC515KEkBhgypdtEhqWOVWN53BUucA=;
	b=dQ/oSHFzrisUi+JRrDOMsMO+rTKJhi9bAYeMrk4er1IaAcE4K45MV0+oGB30OiMS/+My
	 PE8cI+4cQOJYWuDdoZBE8LwTp6RVVwUzYG9I7MMRVHaBm55wECkWvromaSdQDbYcdHKCB
	 mxtF/RTwOTIwXdS5RquH7D7bgmbov7Z8Lj3OhPQiJj0OklQ/GjvYnyylomnW8csGuWHLa
	 6PkNVG+MXk/4VZCncfTJwTCuo6YuOVXvaoNL7pqnjbtu3jAd11qZoKoF/s3Z484t24ArC
	 tDQ5Tur+ZaA+GTK39qEzZQkkT4ZvdK0yk8/5Ircqm63fKmFfdhiaUKjCfJ2O7hnZSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVtl1Usd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DDE606A685
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVtl1Usd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79B31F000DA;
	Mon, 28 Dec 2026 19:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486772;
	bh=8KG2sU5hoekHzHC515KEkBhgypdtEhqWOVWN53BUucA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RVtl1UsdH9DoapYTzOkBq2/8BDO9lxU9OrJ33LfW519V9ox7JERtimpS0QwTRH04n
	 gbYCtR7N/7vpjt7/6hV13qzjGbtsUwkwTduSnTbYQ7pTvZkpd9k3lvbuU1ZNNNUBa3
	 HXGh6dwUhsa3t1+1i6abNe4glXpj6ZWNlPSLxphpvbpOTBdpML+yHcL+xoO9a/QKcJ
	 2Zk0S96pnbJyysfs46BhZe2a8zxxkT8FkezNvTPDxhsA25Y6fKL9LtZlQZXFIioYQp
	 xpYKUbKiwMKeHS5vlmQMJJd1qm3YZtD28DFGleJgf/IU+SovxRBF5jcNGq7QFrU7aI
	 sI1mgaQQhIc7Q==
Message-ID: <c9da759b-280b-4eeb-bd6d-3a2cf91cad36@kernel.org>
Date: Mon, 28 Dec 2026 11:39:31 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARC: mm: don't update the MMU cache for non-present PTEs
To: Pavel Kozlov <pavel.kozlov@ikmail.com>, linux-snps-arc@lists.infradead.org
Cc: Alexey Brodkin <alexey.brodkin@globalfoundries.com>,
 Pavel Kozlov <pavel.kozlov@globalfoundries.com>, stable@vger.kernel.org
References: <20261228182423.10163-1-pavel.kozlov@ikmail.com>
From: Vineet Gupta <vgupta@kernel.org>
Content-Language: en-US
In-Reply-To: <20261228182423.10163-1-pavel.kozlov@ikmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 10:24, Pavel Kozlov wrote:
> From: Pavel Kozlov <pavel.kozlov@globalfoundries.com>
>
> The guard page mechanism (MADV_GUARD_INSTALL/MADV_GUARD_REMOVE, added in
> Linux v6.13) is broken on ARC. It corrupts the PTEs of the guarded range
> and the kernel can crash later when that memory is released.
>
> update_mmu_cache_range() calls create_tlb(), which does
>
>      pte_val(*ptep) |= (_PAGE_PRESENT | _PAGE_ACCESSED);
>
> on the PTE it is given. That is only valid for present PTEs, but guard
> pages break this assumption, generic code calls update_mmu_cache() on
> non-present PTEs in two places:
>
>     - walk_pte_range_inner() in mm/pagewalk.c, right after it installed a
>       guard marker (MADV_GUARD_INSTALL);
>     - guard_remove_pte_entry() in mm/madvise.c, right after it cleared a
>       guard marker (MADV_GUARD_REMOVE).
>
> On ARC this sets _PAGE_PRESENT in the marker, turning it into a present
> PTE with a bogus pfn. A cleared PTE becomes a present PTE with pfn 0.
>
> glibc (starting from 2.42) calls MADV_GUARD_INSTALL for every new
> thread stack with a non-zero guard size, so every such thread leaves
> a corrupted PTE in its address space. The kernel only notices this late,
> when the range is zapped and those PTEs are treated as present, for
> example by MADV_DONTNEED on thread exit, munmap or process exit. This
> can end with a kernel crash in unmap_page_range(). The bogus pfn maps
> to a struct page with garbage contents, which is then dereferenced. For
> example, ntpd creates and cancels a helper thread and oopses the kernel:
>
>    Oops
>    Path: /usr/sbin/ntpd
>    CPU: 2 UID: 0 PID: 178 Comm: ntpd Not tainted 6.18.0 #2 PREEMPT
>    Invalid Read @ 0x4082ffee by insn @ unmap_page_range+0x1e6/0x94c
>    ...
>      unmap_page_range+0x1e6/0x94c
>      madvise_vma_behavior+0x774/0xa6c
>      madvise_do_behavior+0x10e/0x224
>      do_madvise+0xa0/0xdc
>      EV_Trap+0xcc/0xd0
>
> On Linux v7.4 the system hangs with no console output instead. A minimal
> program that creates one thread and joins may crash the kernel
> (reproduced with glibc 2.44).
>
> Return early from update_mmu_cache_range() if the PTE is not present.
> There is no TLB entry or cache state to update for it. PTEs which are
> present are handled exactly as before.
>
> Tested on an HSDK 4xD board with Linux v6.13, v6.18, v7.3 and v7.4.
>
> Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: Pavel Kozlov <pavel.kozlov@globalfoundries.com>

Good catch.

Acked-by: Vineet Gupta <vgupta@kernel.org>

I'll queue this up for 7.5-rcX

Thx,
-Vineet

> ---
>   arch/arc/mm/tlb.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/arch/arc/mm/tlb.c b/arch/arc/mm/tlb.c
> index ed6915ba76ec..d3cd0c0664b3 100644
> --- a/arch/arc/mm/tlb.c
> +++ b/arch/arc/mm/tlb.c
> @@ -476,6 +476,13 @@ void update_mmu_cache_range(struct vm_fault *vmf, struct vm_area_struct *vma,
>   	phys_addr_t paddr = pte_val(*ptep) & PAGE_MASK_PHYS;
>   	struct page *page = pfn_to_page(pte_pfn(*ptep));
>   
> +	/*
> +	 * Nothing to preload or flush for a non-present PTE,
> +	 * create_tlb() would wrongly set _PAGE_PRESENT in it.
> +	 */
> +	if (!pte_present(*ptep))
> +		return;
> +
>   	create_tlb(vma, vaddr, ptep);
>   
>   	if (page == ZERO_PAGE(0))

