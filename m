Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736455;
	b=bnYK+x954T4shnGA1aBxAFVQ4Mr1HE5yO3vX3I0TfhsUuYG5WNJ68etg+UFuQeOZKYuH
	 djInvZn3Wo3csViap+FDibY+ELaelnzouitI7SjeFjDXi9juf5bxVtjjtMiWHoHtAef6O
	 bjh1iczjCPQD0qFfxIIrxD79xzWtXH5zHJMpa6Rpgedp9QOS2u7IDIIgePLxiuRkxQFJN
	 SXRwMDlJYa5xfDUI72f2c4cOYmxrZ4lZpf/kOGO+diN/bkeQJ8zxgWa07g/WgnJok9M6A
	 Oi/cRso4V9OPsqZWwCLSCV+1H+QCMm8BZfUKeQBsJrvR2Gy7liruQcMaxYqWlyTjEHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736455;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Su+8YkQouPAMMOY2EdMXtrmDanHcnvC2MKGbYcp0g4M=;
	b=bAJfKQNmmUKuovoqa74wwQ1gCjA2j51gaPoIpwaS2gU/ofsVh5CT2ezIWvbmsbnhdKoA
	 njX2PWjmBK5Gx6yib3uhJfsM3cChseG1JktPu0ZKWuD44HEhcyHgIshXAF5pt2nASXSzd
	 MVNBGZvaburwghBQD95WTsx7Tyee9uLGlc6iPM0ze0tQxTE6Q/EPvWyFQvpkILkPDDXIq
	 GGYDkXHYWIaSuTpMLf85iMZTdq0c4kwFcoXscCecfqSmi9aWpTtuMyqa9ARdekScovMR6
	 9YIkbjLTeMd7wJDF6VGaVQFrKqPOgjPVynKW8hmdzixJm/+9pcBb2GWBi1403eqZVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7d6Lfi8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81896606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7d6Lfi8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E943F1F0092B;
	Tue,  8 Dec 2026 13:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736455;
	bh=Su+8YkQouPAMMOY2EdMXtrmDanHcnvC2MKGbYcp0g4M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X7d6Lfi8B9fpDhK1aBQC7+FsfFjqR+8pCDKTt8FXOXPOfd52Pr1mDSEkQDMJVaAew
	 oOmqT0gLo+BgtgHMIonRjAEiM86ll7CNXq1rRcdNefuIMtmNcqdiQ6dQN0CQuIf4IS
	 gSulREac3tkw369KCDYhoqSKBcXooBWIoK0qXqHdIBHJ9fBkID668sdc1BPQI0hAox
	 W/YlZ0g1ja8CprZI//5sBLyP8OZ1yr2KwY1/tLDTbUfxp9i4+gFjjFA2ux8VZXRBOg
	 +2gMkBBob8oQqzWWgvsluCwZGCdPMbvzyVSL8JRAQ/MSWXWwgfGJrVY1htGyFv4NsA
	 G5Ym/wPu1YvHA==
Message-ID: <2c17745e-e5cd-43ad-b8a8-4e6c81ded7db@kernel.org>
Date: Tue, 8 Dec 2026 14:27:30 +0100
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
Subject: Re: [PATCH] mm/hugetlb: always wait for free_hpage_work in
 test_pages_isolated()
To: Hongfu Li <hongfu.li@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Andrew Morton
 <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Ge Yang <yangge1116@126.com>
Cc: linux-mm@kvack.org, Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 14:15, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work)
> when hpage_freelist is empty, but free_hpage_workfn() calls
> llist_del_all() first, which leaves hpage_freelist empty, and only then
> walks the detached chain, restoring the vmemmap and freeing each folio
> with cond_resched() in between. The list gives no indication that the
> work is still in progress: while the worker is walking the detached
> chain, hpage_freelist stays empty and the folios are neither in the
> hugetlb pool nor in the buddy allocator.
> 
> test_pages_isolated() can therefore run in that window, find
> PageBuddy(page) == false for the folios that are still being freed,
> and fail with a spurious -EBUSY. cma_alloc() then returns NULL although
> the memory is already free.
> 
> Flush unconditionally; flush_work() returns immediately when the work
> is not queued or running.
> 
> Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> ---
>  mm/hugetlb.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a0f25fbb1a74..6264a0495a0d 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3058,9 +3058,6 @@ int replace_free_hugepage_folios(unsigned long start_pfn, unsigned long end_pfn)
>  
>  void wait_for_freed_hugetlb_folios(void)
>  {
> -	if (llist_empty(&hpage_freelist))
> -		return;
> -
>  	flush_work(&free_hpage_work);
>  }
>  
> 
> ---
> base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
> change-id: 20261208-for-hugetlb-patch2-531c0845b3e1
> 
> Best regards,
> --  
> Hongfu Li <lihongfu@kylinos.cn>

It's probably best if you send multiple hugetlb fixes in one series. Easier to
track.

-- 
Cheers,

David
