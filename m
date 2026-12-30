Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660819;
	b=T/jfaxXklwSOxw8A3oPvHLEvZaJ0w+fTN7xssd2axIcWE0woLIhcaLXarsFBVZqqSevs
	 7SA6craoaH1VGMEUF3w6YIiJfXHTyghpUkgzC/u5fHidxSdDIbTFk4fk39FI11DJEpVqi
	 NpelKWaGWzVPGMIjcYSodJSO5OyaEWcP0FmJyXxW5XmISez0zjUfLkC2RNshSH4+vuv4j
	 INT94CXv68NZTPzMtYsPUbugdXYfE7wf95cwj3mEqp8CALLGP/L+MApVjuEPTHvpUyANZ
	 OPXIcTsrKj/r7SWW/whILuxGoogab0PV83XCesJQRQUsNzuwXtN1p6VCxHCh9YLgp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660819;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=iqWLzSh9pCebfNim+X7dIIqtrftdVlifkZk1vYbzf38=;
	b=sJ8zbct8ZdEmjayvXtsbAbNqs8pZ+FPSSvZ8EMPAYOSMj0iJEz16QDsuLo0oSiSKlGzN
	 W1Yd4HoyhjSrswCW8lUx9hl0rcglh436QfCD9yyxZ8R/JzzWeZ7ACvtMxx8FSEigkDGyG
	 otbCDY6tayS+URZdRp7tovm3BeqoExaEp68c5Ayr331pgt7wtji6nA6MvckxuD4t3+5UB
	 FcOTgcenW8S4iNgz0NRnvSaAxo5sjdkdHWEJOVuYsdJk/ZMVpdsPTGdyKSDyD1gN3enLm
	 FGOQbftnQafpxs5Q761UoIhcwcE7s4QgAHFPx976HlVFCvHSxeWihRPnnhhnyz5nFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUvOvAxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3233606A687;
	Wed, 30 Dec 2026 20:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUvOvAxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5157B1F000DB;
	Wed, 30 Dec 2026 20:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660819;
	bh=iqWLzSh9pCebfNim+X7dIIqtrftdVlifkZk1vYbzf38=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cUvOvAxAdh148bmKDKI150Y8tSPUZWOuf4GdqopObHf6ax47+d3GPhFmFkqClpDZL
	 NMC9c4rjccuNI3ZWLj1Fe9LPHZwvm2/4ixEfO8CkwxclFgEZcjB0LIKkh68q4ylX0G
	 FrvAERnmlaESSgYtu25njmo9+YR707K7d8/rcyCd/JukpgkfOWpCUz0PIaQqtc7U78
	 L/bXpPl/iQBmBLNg6GqUkf2qYqlLPQqWQR37toLaoxP39OkFgdTPFfhIMA0f1Pk4o6
	 fSbhJL63MVFe13It3wckGc0Uk0MYjUz8H8TGaHY0ffd/UAswYiMIEcM7Q9DKDyS1bW
	 5e1gaPGpQeuHQ==
Message-ID: <d2e74404-f30d-4d09-a4b8-09696b72ed2e@kernel.org>
Date: Wed, 30 Dec 2026 21:00:13 +0100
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
Subject: Re: [PATCH 0/2] mm/mremap: keep soft-dirty when moving whole page
 tables
To: i@dz.ax, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 06:41, David Zhuang via B4 Relay wrote:
> An incremental CRIU dump can restore stale data after a process moves
> memory with mremap(). If source and destination are both PMD- or
> PUD-aligned, mremap() relinks whole page tables and, unlike when it moves
> individual entries, does not mark the moved pages as soft-dirty. The
> destination then reads as clean although its contents changed.
> 
> Patch 1 marks the destination VMA soft-dirty when a page table was moved.
> The page table is still moved as a whole. Patch 2 adds a selftest.
> 
> A small reproducer populates the source, clears soft-dirty, calls mremap()
> and counts the moved pages that pagemap does not report as soft-dirty:
> 
>                                               pages   missed   missed
>                                                       before   after
>   8 MiB, PMD-aligned                           2048     2048        0
>   8 MiB, PMD-aligned, MREMAP_DONTUNMAP         2048     2048        0
>   8 MiB, not PMD-aligned (control)             2048        0        0
>   3 MiB, PMD-aligned                            768      512        0
>   1 GiB, PUD-aligned, one page per 2 MiB        512      512        0
> 
> The trade-off: VM_SOFTDIRTY covers a whole VMA. If the destination was
> merged with an adjacent VMA, the clean pages of that neighbour are reported
> as soft-dirty too, until soft-dirty is cleared the next time. The next
> incremental dump can therefore be larger than necessary, but it is not
> missing any data. Marking the moved entries one by one would be precise,
> but it would bring back the walk that moving the page table avoids. Moves
> that do not relink a page table are not affected.
> 
> UFFDIO_MOVE had similar gaps, which were recently fixed in commit
> 0d6153c3e4af ("userfaultfd: mark zero pages moved by UFFDIO_MOVE
> soft-dirty") and commit c1bbd603c642 ("userfaultfd: mark THPs moved by
> UFFDIO_MOVE soft-dirty"), with mremap() as the reference behaviour.
> 
> Testing, on x86-64 in a KVM guest, on the base commit with and without
> patch 1, with PROVE_LOCKING, DEBUG_VM and PAGE_TABLE_CHECK enabled:
> 
>  - soft-dirty: the two new PMD-aligned cases fail without patch 1 and pass
>    with it, in 3 out of 3 runs each. All other cases pass on both kernels.
>  - mremap_test: no failures on either kernel.
>  - With allocation failures injected into mremap() after it had moved a
>    page table, the move was reverted and the adjacent, merged VMA stayed
>    clean.
>  - No lockdep, DEBUG_VM or page table check reports.
>  - mm/mremap.c also builds with CONFIG_MEM_SOFT_DIRTY=n.
> 
> Not tested: other architectures, and soft-dirty after moving file-backed or
> shared mappings. Performance was not measured.
> 
> Use of tools: AI coding assistants (Pi among them) were used to
> find the problem, to write the reproducer, both patches, the changelogs and
> this cover letter, and to build and test the kernels as described above.
> 
> Note for stable trees: trees without commit 6707915e030a ("mm: propagate
> VM_SOFTDIRTY on merge") need that commit as well, because a later VMA merge
> can otherwise drop the flag again.
> 

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David
