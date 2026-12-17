Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500921;
	b=D2Ds7w4sqqo3mf3xruGr7TqmLbKtlp9cyY/sOMS3Tqvtm5Ur+unbCyrZteB++/1kDwyg
	 TeqeiuZ1q26llAxZWaZTds6Y6Z7ea/9HI255Xp4TuOM9agLzV4eohgcOoogpjJ3VVerIZ
	 OTw90dHPz6bxHDJebC3n0+s2SF4ZOOyuEBVbwPmek82gsQtzHviTqFWURXm7zSno/5Y9R
	 8CyLDbQXTEXpRmQVx1ZNBNRKAd1JTSb009yv2MgHdON9B7uw6O0I63D46eu0RTzBpGT6n
	 /G2LPUXwwWJ2hVj2zE8VXNWdWcy3ij++fvhOrFoFU7SRHgMjhm58WHUzdTWoOc8vtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
	b=btZBuxWdAU+l0YYA63Qv8mI2VYKns0kUofXquC9aBdQKkykb+wjLc+nd/MuqanGLVVU/
	 vo2W7LHE4EYXnzkhngoEnETtY0dFJwOd3AICP7+AsEqFGJr+XSd/S5UF2Qor/KVmR0T+A
	 cHiPYyO214spKXZOCqoVm5u+saVw12Q8irtn9Q2YJ2HKlz1+A2r2WejLBYsn50D01w+xQ
	 NFMUp15kOvIsReEPM6Wt1X5W+p921v/dwEx74J9q2nS1e2lWP8x3F7T0/XvqYJyDRtaQA
	 FyHn6VxL6MuKBG9foo1hrKzGt2wvMEvG9Gq0bSt6WK0h+lWNY4t6hDqJZgcK+ecn7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0552606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kna2u5NA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso372854f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500919; x=1798105719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=Kna2u5NASSce7qTzCsZJZRB5Df7pnoxWkCQQLH438uCKzbNa6sgM9ry+qMM+S6eaeA
         ZAMPbHjxW+/pu1dR65Irv8oFtreBf162WcZzhLIaQpqUyETLSN3OcQP98E4CAogjeQKk
         Fb2aq2yO9xbh5hR4VjAfHl4GEmj8em+IhjWq4h24vtTYxFS8vBH6FKcN7tCWkCj3SrR0
         alF2FH8QxKdx8XoIhkUivIvsDHNg+ZoceWZlep8DqXxk6e5+SCoTl8W3ISMfuzmS3sdt
         ktnlWOM8VUTIWVq06zCN8UFHwjgYKdazACSHOBtSMzZrPIxVKliT+dF0r5Uqw121AMtV
         B71Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500919; x=1798105719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTjC8y7AxrYeh/gJPDBUINo/ZZ/8Ai/DmWQJ3zHox28=;
        b=bB73QLnYJL2r7qU892rVVuSL0rdhBd46jj84JgvZyMlEh0bBIBYmS98yvlvvRHj+ry
         t7hRtMVP/4fzmfMO4K65C43xELnj7WVfHcuLMavsongnaNew1FNA6DGxvPMLuYjiGg06
         gXrzVwEiznVKlzLkXCTYH/Nf1UTbzw5RC/gjZ3QNTRNp++4ZpnY5tz+wBx8VrwikMTjb
         1AfdDVY1z2fIR9y/gnI2ljPHCSbwiQTrZSU3FRYvFgt4WF7buf3I/ioOlVv4PRVxH/2P
         UoocnpVhmLmVWaFuHgDwbICkBQWG2EmnVn5b8FmeTRNtQN8i4S3y7OYOmvoPDkl2PXpY
         0bRg==
X-Forwarded-Encrypted: i=1; AL+hErHNy6S4S01w1uzUIId22f6ulkCLSPxfymYbNPkIRWJwXSDTQECz0wTsa4LqniGZb9d3492eMyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzPa0soAFqvbfbnNCYvCy+1bIMI1zuVYj2AWmid5LE4EBz6pgF
	D+mGrcZSWARmLIHUUWdmxYRGUCeWKhD2vN1SKtu25iaCoo4DcSS4FPrz
X-Gm-Gg: AZFdTZecGl3t2jD+Yo+RwfJVRkSA/J4FpLRuTchw6J2mzTjoOWaWy9oy8u6NDqBdSKC
	TshbqBXawK3c73nBVe86dYMsgh+vKHKQLphVUhEZv3Q3w0+AZo0NMjp9KSW5EQmjJegA2FrpwX0
	VDY+5KPpvLJS1uOpFXC/NG3SH65u+2MiyNPhbMyLANAtmYFSveRcpjRLvRBod4aogkutaUrTdVd
	vokmSer+Gia7dB2iVKeS5xQK2YTELYm7NrxRwcxRTdx+2/vrA3bwboC4z7X1P4vl98qZmlkHhIJ
	KVdZW+8imIHMhwP4mzegQsMpKRpDu+4evHXg1UIqu8X6D9/oIRcNQ3su5V+fMiwRXMrXrRVmbYg
	65I4I9uwQnUTi/qFEkVLnVK1qvhtyrTgpKjdIlpJRRVEGulrCDibvMWG36X9MBiApSfTRtMVrzg
	co9TKt00dlu0uzDQFqoVoh1rpGlg8Ie18a6w6nMtu7q7bS8GQ4nYlRyhAEC7Tyxkg0kH6/f2iYw
	j+ENGf+PaEcD6ljqqqjMF4DipWmQ+VQyPihgRR5caz7LlhWkgRylLDfwuvjvRk8r5h7CLIcTJxw
	HDC+bfNXO0FXVXnWgJVPJQ0AjInEIipBnO1aqMCaXj9D5YVZ8M5CjC+nFDn2To1jUud3SHhouku
	8bUvd5Aeq2GnxTaPJewxSdcQ=
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr1395327f8f.9.1797500919119;
        Thu, 17 Dec 2026 01:48:39 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:38 -0800 (PST)
Message-ID: <89129ba9-3032-44d8-8d96-25c611199b8c@gmail.com>
Date: Thu, 17 Dec 2026 10:48:35 +0100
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
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
