Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284335;
	b=TONVsrILcHwEwtR9DOhINLFbQ4DDugk8nKUc0Yv3IG3exdU/lkuCxFg2KdFd00FrGnw7
	 E5R8jWSZ5CszF8BnGTU99H/sz3G557gmJmbX2kqsSbn9s8tIjb1VTC4bYirOAkpACjTCP
	 EzJBxhLM34AMcacX49zbjtcAz9nm8PciVUD/Xok/KbXiS6pz6dwg+uB5NKKOH6KP2d+DG
	 ERF//SVaIE58eltdS75TVOxj3C8qfHyzCq5e0LRN6BTvBDpBZH5vG9DZ87gUovolfwhAl
	 BcEEXr13QqxMQ7vQQogf49cV0t8MKEqetL/f1AXyL0+Psvgeg8+ANi+o5gUdSDt6Pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284335;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4PHfM+Nfnb4nX6Ihz4ePVln6sINoDIDLC6apVfnBC88=;
	b=lYVTdHmumrf/cS0Lv/Nk0hlMW2ycs9MhEjzHmPFeMec8eODUB5TqEiofa5ciFuGD52Rb
	 QmFWEiWW3tB6i7oa21fGMGvKPBc+pi3wBNQKbTnnwiHlp93a4g2MAzzyl7iKiKOj3TWWd
	 xd8Nv3YIiNY9IRQ0ifntI1pyd7JlSoOpbgNMYRukEZLg4oRxGYuDdhHqUshnvR1zQpUAz
	 myKe2wKv07BYiCDrFXttkkNaDZL6FDZZ35q7LQrWbC1bV0qr3elgwGUtxuviU91MomHoU
	 HPD2C3/SsTr1z6FFG2QkRiZT5Kh3y/GFmzqe8XybAv4WPMPmCYIIL71/wDLwmrl17aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxOSfJRW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEC3606A68E;
	Mon, 14 Dec 2026 21:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxOSfJRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792561F00936;
	Mon, 14 Dec 2026 21:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284335;
	bh=4PHfM+Nfnb4nX6Ihz4ePVln6sINoDIDLC6apVfnBC88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZxOSfJRW4HbQfIClAxAozJiP/aNVx/By4Rq16COCDF3IQmKrhPfolq8VHF0UuyvOI
	 /OJEzu5j+gUKZf6/2yAem9uboDaNQ8tPwhVGktuuIs+RWwg9PfMyrcGuUQi6C/0BRo
	 Yu6C9QS7cTNFAoB+cmw/dyugiLaFfybWqaQ4PWOI3hMSVcBwAQPrkIP0sgH8yZZiw1
	 u/OgCvWNXSMo7l6SDF7088YdU4HtIYIGtuLkJH32wRi0B3DzSWkHBNgCImuIhCu5+k
	 c4dDNA0lu//EAMhv2Dlv5CMU6MQYZuhtDyYCGh4FvH3LyPGwkwJ56MqhlnpU0o6ehz
	 8z2XEbIUFM4NQ==
Message-ID: <7f872029-9f2c-482c-9848-3146f5aafe8c@kernel.org>
Date: Mon, 14 Dec 2026 22:38:47 +0100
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
Subject: Re: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping
 the PTL to split a folio
To: Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-2-ryan.roberts@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214164156.176202-2-ryan.roberts@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 17:41, Ryan Roberts wrote:
> migrate_vma_collect_pmd() replaces present PTEs with migration entries
> and batches the TLB flush across the PTEs it collects. Normally it
> flushes before releasing the page-table lock. If the walk encounters a
> large folio, however, it drops the lock to split that folio while a
> flush for earlier PTEs can still be outstanding.
> 
> A concurrent zap can clear one of those migration entries without
> waiting for the locked source folio. Since the entry is non-present,
> clearing it does not itself require a TLB flush. A subsequent fault can
> then map a different page at the same address while another CPU can
> still read from the old page through its cached translation. This
> effectively breaks coherency and applies to at least x86 and arm64,
> (presumably all architectures are affected). Additionally, on arm64,
> installing the new mapping can also violate the architecture's
> break-before-make requirements.
> 
> Flush the collected range under the PTL before dropping it in either
> split path, as the normal exit already does. This ensures that a zap
> taking the same lock can remove a migration entry only after the old
> translation has been invalidated. On retry, start a new batch at the
> address of the folio that required splitting.
> 
> CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
> ========================   ======================   ====================
>                                                     VA -> A cached
> migrate_vma_collect_pmd()
>   Replace PTE for A with
>   a migration entry.
>   Drop PTL to split a
>   later folio. TLB flush
>   for VA still pending.
>                            madvise(MADV_DONTNEED)
>                              zap_nonpresent_ptes()
>                              Clear migration entry.
>                            Subsequent access faults:
>                              do_anonymous_page()
>                              Map VA -> B.
>                                                     Load VA using stale
>                                                     translation VA -> A.
>   Flush collected range.
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
> ---
>  mm/migrate_device.c | 28 ++++++++++++----------------
>  1 file changed, 12 insertions(+), 16 deletions(-)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c2c5dbe603d8..dd03f6a6f667 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  
>  		if (ret == -EAGAIN)
>  			goto again;
> -		if (ret == 0) {
> -			if (unmapped)
> -				flush_tlb_range(walk->vma, start, end);
> +		if (ret == 0)
>  			return 0;
> -		}
>  	}
>  
> -	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
> +	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
>  	if (!ptep)
>  		goto again;
>  	lazy_mmu_mode_enable();
> -	ptep += (addr - start) / PAGE_SIZE;
> +	start = addr;
> +	unmapped = 0;
>  
>  	for (; addr < end; addr += PAGE_SIZE, ptep++) {
>  		struct dev_pagemap *pgmap;
> @@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
>  				if (folio != fault_folio)
>  					folio_get(folio);
>  				lazy_mmu_mode_disable();

I have a very similar fix pending here. I don't have the hung above.

In my variant, I set "unmapped = 0;" whenever we flushed the TLB, so we can skip
the flush_tlb_range() later.

> +				/* A zap and refault can replace our entries after unlock. */

And here (and below) I have:

+                               /*
+                                * Once we drop the PTL, the migration entries
+                                * can get zapped without a TLB flush.
+                                */

(I think this is clearer)

-- 
Cheers,

David
