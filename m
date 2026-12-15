Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298478;
	b=ytJ/KpgjZ5l+b6SFDpimmK04cEFaM6dTsNNd/TXryM5KmSWK3GIc3UDRYg6RlPk3agNs
	 QZEp7lyeuUr+XB/IiVUcJmrkSPLLnTaiyjxuNqjn8b8l7nqmxaJ48cx+mSY1NELDzJ2xg
	 xMHwNubCwI3P2ltrpIY9X049ziMNSTefxizrf/Fu2eg86n+Qpo23bduJuerrEH1HIJ08k
	 gCojMPfrEohn9+EYCoDJaWGKZ06ty1WVOWZAJzaFdVkxDMAZDL3gLxggG7PpjVYxMFCJx
	 xowVlLgJQPTf5zYt2/0TsAbuhBEza4JuYUI7DvG2TZKip4kRM7aR21GdyplmZ+B+bYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298478;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ApGTgUxJECBKy/98mtxrxEWKBK0QqXwejriZti1a5lA=;
	b=ck8pqukR/gazpQ4F9QUn/CXF6NQ3zdpebr+iGK15m1ZdnNZZTXKEPTwY0WHJ4cvREtdo
	 N+z30uQdAsEDmstyM9yG4fsccjJWfait6Cxmv6fWBQglpNr+93oHU//2vEJjJzHoqJVJ+
	 F8rdKGRKXvccLgSMH+gi9HayvK8Q4Q2ETw1lgc5hvw12OSX7V65u22tvJd0gRhoLKmPAp
	 IWr84ybM+AcDvlmWYVJhINcnqXCmYmTJ7+bbTGp0fI6i3Lg8MIqasqznrs6sbYrQWzDpW
	 P7gRULmG4fqVvoQmqY9dsiPpk9qWKvhCQzThECKXC2oql2SDaCoL449c3GgIrHG2Bpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UJbUXSYw;
	arc=none smtp.remote-ip=91.218.175.212
Received: from mta0.migadu.com (out-212.mta0.migadu.com [91.218.175.212])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B30606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UJbUXSYw
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7C6Hd0MRdV5tr2A/N/VlTnKAnU+qsQQZUODOk1ZsItY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797298474; v=1; x=1797903274;
 b=UJbUXSYwCoW+4FtY2mgMKJkd8vVr4LT/wLMv06LQy7NVcxoRfZmiVW/a2uESho+Ota7Jn+9h
 PEKiH/BnEHZ76F4ALwM1efKI00/Tei2OfBXbyWRPj2fLhZ34lN+QePNTc8HBNnYnaLRqCUx/1bJ
 lg2VqXAj7LRWvDS3IAn+z68k=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6fbc708bea84ee6a;
	Tue, 15 Dec 2026 01:34:34 +0000
X-Mizu-Trace-ID: 6fbc708bea84ee6a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:34:20 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
Message-ID: <ayCZHK6C5jnW9yf9@fedora>
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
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
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>

On 12/14/26 at 05:15pm, Thadeu Lima de Souza Cascardo wrote:
> On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
> SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
> to swapin a huge page would try to allocate a swap cache folio larger
> than a cluster, which is not allowed.
> 
> That would trigger a WARNING like the one below and an unresolved fault
> that will loop until the process is killed.
> 
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
> 
> As large folio swapout on such systems will be split into 0-order
> folios, and those will rarely lead to aligned contiguous slots being
> used, such mTHP swapins will rarely happen. That means that checks for
> such alignments will also waste CPU time, so just not try to attempt
> such large swapins in those systems.
> 
> Running thp_swap_allocater_test shows no such large swapins happen. That
           ~~~~~~~~~~~~~~~~~~~~~ typo? 

[~]git grep thp_swap_allocator_test
tools/mm/.gitignore:thp_swap_allocator_test
tools/mm/Makefile:BUILD_TARGETS += thp_swap_allocator_test gup_bench
tools/mm/Makefile:      $(RM) page-types slabinfo page_owner_sort page_owner_filter thp_swap_allocator_test gup_bench
tools/mm/thp_swap_allocator_test.c: * thp_swap_allocator_test

> is due to the splitting of folios leading to a reverse order swapout of
> the 0-order folios. But even with that fixed, large order swapins rarely
> happen.
> 
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
> Cc: stable@vger.kernel.org
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---
> Changes in v2:
> - Do not defensively fall back in __swap_cache_alloc_folio.
> - Instead of masking orders to up to SWAPFILE_CLUSTER size, do not
>   support any large folio swapin on non-THP_SWAP platforms, as suggested
>   by Barry Song.
> - Link to v1: https://patch.msgid.link/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com
> ---
>  mm/memory.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c..312d488d8214 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
>  	pte_t *pte;
>  	int order;
>  
> +	if (!IS_ENABLED(CONFIG_THP_SWAP))
> +		return 0;
> +

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  	/*
>  	 * If uffd is active for the vma we need per-page fault fidelity to
>  	 * maintain the uffd semantics.
> 
> ---
> base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
> change-id: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644
> 
> Best regards,
> --  
> Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> 
