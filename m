Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323144;
	b=Z6znhSrDce6CHgB7zD0C8al4YyF5/JP9CzMMRf5nYdSs6WglEEvLec7jnJ12qi0hALqm
	 QYiZ+Sfaal1H540IucDRRxcyNK6hkDKKUFX8gDqoeXRGPFjLiJjhv3wnZ3Pu2v1zIy/ZN
	 FHk6x+tcXJ9QPxRRJlbvkAHAG6sO63t2xa9nIGailHQfki/VOwnheDuOwAIXw/Krna01B
	 HNzl10X2z/Shonfbk9KfwTpFTrYccDHxAni2tH4he76Km1+ThtEmyIWPSEHTrrRR3DwSa
	 EQbv8ok2BENiEafkEEJAuWBgmSFJseVvGvHhmj5ptW8Sj58pDKNUqIlj3s8ama7X3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323144;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m8xASknS9FJU79lHweOfmPWzN5lwPT6C4rGFGI6d+yE=;
	b=UQlw4ysoXADjY300Mc1Fg4iA+KrWRxCMLzcX2r8wKDoC77KN1wXPqMU3uEwcwO1HfcvI
	 jM+HEiUE7a4eEtZq67ZNShC7CG8vxkDLe9rdFhDwvKKvDrrYdH1CZt+mJLq8fE2us9q/D
	 D+gBxJW9nQlTZAVGDxDSyP5kdjyO/OSzhxGmZhIoUnD6+1HiH5TYqTTbBEFMUHhsEMf4H
	 OVW99F8cc/FMXiYpFn8SsQTca016TYfM0iMoSvQ59brS4ylz+tbcHjvYFJyrEwinCNC58
	 hGuAdDprJO3W5xGqBoxKElCAqhzs2+JZvOT1ESBVWB8LFL4LzzrwTK+ez05IQ81B9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ACE0E3K0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CCAB606A31D;
	Tue, 15 Dec 2026 08:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ACE0E3K0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3C0A51477;
	Tue, 15 Dec 2026 00:25:40 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4306B3F86F;
	Tue, 15 Dec 2026 00:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797323142; bh=LfCvm4RtiBIu5of8GJ8kd5Z35pwat/JSKRxKhQQZb50=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ACE0E3K0c+vTxAILW/dMQ0D4PwHmhj47tQIdzlR21wOtR1dmleLeh8onmfxg/atPt
	 KbQM5V4YOJ1IEzO4WGIi2bSC9qHlWFLOmC/nNPH4fzM2a/pCQJfozfKeYauelQLIiO
	 7LB5r0n53tUOjhNXkCvBYdYKUeBULRCQLTXOdj2g=
Message-ID: <6a2b28a1-3632-4b4e-a4c2-2ca180e00961@arm.com>
Date: Tue, 15 Dec 2026 08:25:37 +0000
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
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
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
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14/12/2026 19:51, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
>> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>>>> zero page. Neither operation needs the old shmem folio's lock, so either
>>>> can complete before reclaim flushes the old translation.
>>>>
>>>> On x86 and arm64, a thread can therefore read the old shmem data even
>>>> after the ioctl has returned and another thread sees the new contents.
>>>> On arm64, installing the replacement PTE before the old translation has
>>>> been invalidated can also violate break-before-make requirements.
>>>>
>>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>>>> =======================  =======================  ======================
>>>>                                                   Cache VA -> A (RO).
>>>> Clear the PTE for A.
>>>> Batch the TLB flush.
>>>> Drop the PTL.
>>>>                          UFFDIO_COPY takes PTL.
>>>>                          Find the PTE empty.
>>>>                          Install VA -> B.
>>>>                          Drop PTL and return.
>>>>                                                   Load VA through the
>>>>                                                   cached mapping to A.
>>>
>>> I think I argued somewhere already why we don't really care about it, and why i
>>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
>>> that's not how UFFD is used. UFFD users either zap or never fault in in the
>>> first place.
>>>
>>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
>>>
>>> So I don't think we have to worry about this in the context of this series.
>>
>> Hmm, I think you're saying that if user space does dumb stuff with the API, and
>> end up losing coherence, when we don't care? Dev has a reproducer that shows the
>> user definitely can do this.
>>
>> I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
>> violates BBM requirement, so left unfixed, a rogue user could theoretically
>> force amalgamation in the TLB, which would be a security escape.
>>
>> I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...
> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

I have no idea; I was trying to minimise the chances of actually flushing.

I'm using mfill_sync_tlb() in a later patch as a convenient place to put the
sync_tlb_flush_for_bbm() call. But I guess we are going to try to figure out a
cleaner way to do that.

If we don't care about performance here (or are convinced this won't hurt it),
I'm happy to change this to unconditional flush_tlb_batched_pending().

Thanks,
Ryan

