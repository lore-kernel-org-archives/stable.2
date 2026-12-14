Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237210;
	b=j622OZvolnb/IKUmzbKQbntzI18syV/j9vNONKOlMkvIuwX01aL1e0MYRp/OnfFDUNmK
	 hwHWE7H4T9A8zh2iJ4WMBvJSQ3JjQw9qIFstaWcOf/Gnio86bwiC7JPMseAx+5+KCaEXu
	 HuRguaSETvw7MNRklac2SHCftWhQPJfzGWFH+PtX+N4D9AZswnHOG2gR4p+bRnwkNFpWw
	 Ew87pNKjyQqHcxYAYFX+/8VmauRBL2EWFvY6N4Q5aSLZxRG7xbzGgRCKdITFg4tELIngm
	 /N/irCqwvIlxVGZr001r2epNIsS8BUKwjbrM+ntzGMxbKDQJ7G7jCL5UdhAA86TOviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237210;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=7K2Yd+TEUC6CuUcr6tVDq8TvnNFpAhtw8ojlWNwRRm8=;
	b=SnOzoEFfPcLhfDjnhVuubMjqdFxwzUBolJ1HiHrzVQ9G+Ec0mTQkhKBfyasCsu9DWdtb
	 X7MbvLXKiYwJKi9XxbvowHPaF10jnjPvguX3pHRcyp0RiObj0ysAjEVa3/v0HO/NPyw9l
	 ljk7RrUnQrMLx4OcB4+8kuZ8UUB+Tm+bzzLm8JKN5Jif4c7Yl0b0QtMyoa5E6hOytSh7j
	 ulaGbxuowGAH6zpRtkSQpnBRlexLKxy1/ZtY0WyXl3/zrZXa2KW/6cPI0Bp68oDE/s4wI
	 kIKof9w092ZRodKLojw3IoQIHd7pSveoPKhJGVn7s21cqcBuS2ud8KCMesMo89KrFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IiN+OgJn;
	arc=none smtp.remote-ip=95.215.58.229
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B94606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IiN+OgJn
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JkUB+xHdLcdc8HmRBHD22RqlObe3U0weOhZBLNMNMY0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237208; v=1; x=1797842008;
 b=IiN+OgJnSjOH4joJdo0L7I3v5PoKj2UD6FLHFCQiLZUnbzrk7WSU04uE4KbfwzjFYTbgnVPi
 zcROzm73F+YzSpg3AKA4E/GSJNOkjYmCYHNHN11rwu33WYt/izVlmxLZAqwSaqG4KZC1GtXSJiS
 rrobwKDRNSxvhZqQVt0Ochn4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec03d8e6099abbeb;
	Mon, 14 Dec 2026 08:33:27 +0000
X-Mizu-Trace-ID: ec03d8e6099abbeb
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261213174714.10198B51-hca@linux.ibm.com>
Date: Mon, 14 Dec 2026 16:33:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-mm@kvack.org,
 Luiz Capitulino <luiz.capitulino@linux.dev>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <23864DA4-A3E5-4AD0-88EE-2A424EB28341@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
 <20261213174714.10198B51-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 14, 2026, at 01:47, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
>> The identity mapping and the vmemmap only cover ident_map_size.  =
Since
>> s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
>> (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can =
exceed
>> ident_map_size, so mhp_range_allowed() may accept and
>> request_free_mem_region() may allocate physical ranges above it.
>> vmemmap_populate() and vmemmap_free() then operate on vmemmap =
addresses
>> outside the vmemmap area.
>>=20
>> Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
>> physical address for which the kernel can create struct pages, so =
that
>> the pluggable range stays within the area covered by the vmemmap.
>>=20
>> Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using =
ZONE_DEVICE")
>> Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename =
physmem_end and PHYSMEM_END to direct_map_physmem_end
>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> arch/s390/include/asm/page.h | 6 ++++++
>> 1 file changed, 6 insertions(+)
>>=20
>> diff --git a/arch/s390/include/asm/page.h =
b/arch/s390/include/asm/page.h
>> index 56da819a79e6..32a13d6d4358 100644
>> --- a/arch/s390/include/asm/page.h
>> +++ b/arch/s390/include/asm/page.h
>> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>> #endif
>> #define ident_map_size vm_layout.identity_size
>>=20
>> +/*
>> + * The identity mapping and the vmemmap only cover ident_map_size.  =
This is
>> + * the maximum physical address for which the kernel can create =
struct pages.
>> + */
>> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
>> +
>=20
> Ah, just replied to the other thread. But I think this should be
> max_mappable instead. Guess Alexander can adjust this.

I honestly don't know much about the S390 at all, so I'm going to leave =
this issue
with you. Does that work for you?

Thanks,
Muchun

