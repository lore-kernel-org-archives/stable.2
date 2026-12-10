Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887377;
	b=h5AtkUPsIxmFv2bIy3+daXgounPUn77NvP80dy6brP8W2102/EwRrWzf7Nlnwoh8xEKq
	 cf68Vu7kNpu92TkrKlFql1PbsEBjcVoUcKBmrqsw4Hhw/iZz+08MdbzzHrVd9SoIRcTKr
	 sAR4eT2ek9tG3czdsLqk5KH6W1psFZHgZ0uTElrvlRTHMqiubpoEpOw94Eb7hLzLihsjF
	 4y2gpWIHi854PGa2l8lDnD8FWksddY0W7zdUb9mneZGg0zpyhafLNWvXtL0IL1bM+HtZj
	 vLSFEsNk3iMiEHXiLN6Rd4YZUO+Rj5JPwbQBqHfdB60A23AANJJLwR+4vGODlUCtj2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887377;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EGYN6Q5vXhzvCHAviy2zLpYlBeuXyTQOGxTp8VPa0Xw=;
	b=ab9+LRKdQauyzQxfJnt1ftCEvvQkGxQcJL4YKKNWE5gG2rKO3pKsH77Q/0mx+1jjrqV3
	 A8ti8+Ohtpw7lkbL2O6onOyxtmUYS3uGL6aHwx+P5KVvkB1mlEvym/ogmQme8qLLc4K79
	 2ucKI7Z8ANPbnoiznUymM35i83EchicSbCxUb8XJYni0h0OBc1X1X12Ummp6jEfQHu7A1
	 JCU6MPuqNhJoWvZMGi8O+uIPV28dX0+oiXcifMUOWIAPNgumlhgM/1cseLhDgpFmc9DSI
	 FKsIKXXHs9JgF8OVrNVD2qH3nINV2YNrd9GkCfAdrNDGzcaEByL1sU1Nc1K+ovBpfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk;
	arc=none smtp.remote-ip=95.215.58.223
Received: from mta1.migadu.com (out-223.mta1.migadu.com [95.215.58.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6067606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6067606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lm21JTAk
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/Og1Ivulqr717/ne38xJZPHAv5YMGC9G5/qxAoT2ggI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887374; v=1; x=1797492174;
 b=Lm21JTAkHUyX2V6MAxCp23wxomijIhB7ZnNeLvGCP3jPT4jtiUHPcpHxUPAMGcc0TOwYtK6D
 6hgS50bquR0S0snfRYWm4YD9K79zNsLbMWkuvvLG9lLOdQNVRqE/H7dTuKVE5EJNvz7NxSFtsul
 VEShIrfpaaj6uSjVET3M8Om8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5bf460582d0f4e69;
	Thu, 10 Dec 2026 07:22:54 +0000
X-Mizu-Trace-ID: 5bf460582d0f4e69
X-Migadu-Flow: FLOW_OUT
Message-ID: <96924240-da8f-4c18-a39f-76d672ff16e2@linux.dev>
Date: Thu, 10 Dec 2026 15:22:46 +0800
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
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
To: Uladzislau Rezki <urezki@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev> <axkrUIjwIelxPTPa@milan>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <axkrUIjwIelxPTPa@milan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ulad

On 2026/12/9 18:20, Uladzislau Rezki wrote:
> On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
>> The comment asks the caller to call flush_cache_vmap() before calling
>> this function. flush_cache_vunmap() is meant here, the old comment that
>> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
>> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
>> vunmap_range() both use flush_cache_vunmap() before the page tables are
>> torn down.
>>
>> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
>> ---
>>  mm/vmalloc.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>> index 1fe81a7e617b..1580b2c72727 100644
>> --- a/mm/vmalloc.c
>> +++ b/mm/vmalloc.c
>> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>>   * vunmap_range_noflush is similar to vunmap_range, but does not
>>   * flush caches or TLBs.
>>   *
>> - * The caller is responsible for calling flush_cache_vmap() before calling
>> + * The caller is responsible for calling flush_cache_vunmap() before calling
>>   * this function, and flush_tlb_kernel_range after it has returned
>>   * successfully (and before the addresses are expected to cause a page fault
>>   * or be re-mapped for something else, if TLB flushes are being delayed or
>> -- 
>> 2.25.1
>>
> LGTM:
> 
> Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

Thanks.

> 
> But Fixes tag looks odd.

Ack. I will drop both the Fixes: and the Cc: stable tags in
the next version.

Thanks
Best Regards
Hao

> 
> --
> Uladzislau Rezki
