Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454534;
	b=eZQjm8aoxPL7nKOZVVvYYkFHn5/22ZRf6dlUbpGsagSn1L2FahwtYLPL+raIkv50rfMz
	 MaaCbegyPqbh6xPVFj/2hZucsmKxpaeSc387+p+igazi23bGP2KcTLJmWH0V3f4F+4r1v
	 w1KIy9BQsdD0JqUor14DZpiUg21AAeNO3q9Q/ovO3b/tnximWBbnDceZxZgrnyTvRhf/h
	 8nQg1j4cszIOyvjM+KKD1kVhfe1ibjcmuPVQ1xAdDUsmqnjOPJMEIKI1JohnOY9DGoo/4
	 2rVYwH3K5Qc1PNAUm7uKhzr/cglMOYkDqOrVapq+aTsCixXXneBweaZhjdKE+KYkRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454534;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WMCOrOR1/FfYm7h10caO6vhE+RzAreZ1QcSUMs6KPp0=;
	b=rHroCudH7MMXf5NeSa0vs6WKy3OAi8/6M+qUR50BZWJKbI/x8nTv4Zcr0B3HjNmShzb/
	 KYcZ1VuNhM1KUU4qh9+hIoMiTv/MAFZeg2XcEQlx4SubmmbhH5YDH5oVyDjvC5fbdG4wC
	 sL00QaZgNNlRgjfmAPsVRZ85g6oyJMkIy43OKwwpyF+1NmKGM2sQt6bF0FgGyRlk/yTGH
	 OZ69mHGUt9PY64kSa01hgeQ4b5MoBMwGHNj40kt1kMG84JlBAb8Iq5E5jcSsX5BkSA7FU
	 oT4UIbyo9VA4srd0sJnPKdoSz+XogeeSne7AyJ1P6Ynqntn07BF6DzW8P2CZg9WJs4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuaoboMW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08A9606A31F;
	Mon, 28 Dec 2026 10:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuaoboMW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18671F000D9;
	Mon, 28 Dec 2026 10:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454534;
	bh=WMCOrOR1/FfYm7h10caO6vhE+RzAreZ1QcSUMs6KPp0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OuaoboMWGRvppJ8fJQUbDRkW9EFHBwxzfyLHhvlbFkh9SV3My+kI7r/AmrxeQuPcO
	 MLH/6Bg89zDxrhJkY5mQtjZDH62zvfTlhvuDmv5QqJ1EP86wwhKVN1QNrXvqj1S5fA
	 HapYpWpc56sYdksfMGtN9JHqk2wGooVHNFQNTS3FKcpYzRv6SK+f0Ly2/NHHqhYZiM
	 6t0WRKXovzvOIv3eg0juPfdz7O2zvZmdyQw7vhnLxJWcVkGRZxGhtPboj3a9yiHVfR
	 dpskA+EE0YdgfyHChf3a/qHhGa1cVr/4MibLCFPluidFRnc0cSS0X+dUtZVdLIh9LX
	 pTNWwcwMCYYLA==
Message-ID: <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
Date: Mon, 28 Dec 2026 11:42:09 +0100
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
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags
 helpers
To: Jiaming Zhang <r772577952@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227101045.1829312-1-r772577952@gmail.com>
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
In-Reply-To: <20261227101045.1829312-1-r772577952@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:10, Jiaming Zhang wrote:
> When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
> folio_flags() verify that callers did not pass a tail page by reading
> the low bit of page->compound_info:
> 
> 	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> 
> In struct page, compound_info shares the same union word with
> folio->lru.next.  Memory reclaim and LRU helpers such as
> lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
> update folio->lru.next via list_del() and list_add().
> 
> Other threads holding a folio reference or lock may access folio flags
> without holding lruvec->lru_lock.  They call const_folio_flags() or
> folio_flags() and read page->compound_info without synchronization
> against concurrent LRU list updates.
> 
> For every valid non-tail folio, bit 0 of that word stays clear.  This
> race cannot trigger a false assertion or corrupt memory, but the
> unmarked read causes many KCSAN data-race reports.
> 
> Annotate the page->compound_info reads in const_folio_flags() and
> folio_flags() with data_race() to silence KCSAN reports caused by
> list_del() or list_add().
> 
> Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const_folio_flags()")
> Cc: stable@vger.kernel.org

Stable, really? :) I don't think so.

Note that we are in the holiday season, so non-urgent submissions will be ignored:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

Best to follow-up after 7.5-rc1.

-- 
Cheers,

David
