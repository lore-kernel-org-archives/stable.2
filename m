Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318959;
	b=n1NB/osMARGqvjMti/+mPP9fC/rmTLhxieOsL9q+8stJvDigR5u1/Qp2VudZ519R9C8j
	 LbW9wl6w4veQvGDC1xt1mE/2iPXxz3V3d5Ucg9Y9pwLy+0Qit6W/5VvjNB9vue8xh/wLy
	 VL7Hs5bWeEBAEO6MR9nZ3aQ8FHb511l4BFU4BRxLkod4QC36o4cTYXVBupGMcRNfEixvV
	 5mGZmqrDp9GuZghM7sfq4zwzgq/xl0XlLbLIQdqbqaZU3xlsLFXm029gij3GfMPIhUN+7
	 xfdmME6zU+0/WidCtulO+enFxX0Lw3CLvyRSAKKkDyi9GjXkfQVdPIt2e3ziELhWO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318959;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RDeu8u6l2J9hjVq50Z//zAc4UlyGeQG0J3evVvi5IsA=;
	b=r9MpR4XFT8UQ4lLPvSBecqIppjy4aSnopj3ktkPnk/+yzU9xJ99qGe9UTjVJY2PP3tVL
	 Zai5ojlMSvcO6gEBiedAhEJkK3NbHcDfxFEs0T+QeIdeEPDI/vzfDq36MdFpZg9kxgVjw
	 MLtEniJK8nvAJsPGNs96tuDmpbqdOOGjdZXo44S1N/szOecVSDrxmiRiRjRrmfmHHVAJ/
	 aLbeZxNrOCjGBjnHb3Exqwy1CkRd9dxL1vhMwmMEsNQpVVq88r/Y5TbrJts2l7/EyYum/
	 u3N6Mt2WIPbucuKzkjcwadgbi6rV0AqoFO44eA0mofLctrI7ONRrWW56dCIskSDZEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q7iKQ8EK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 765A1606A31D;
	Tue, 15 Dec 2026 07:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q7iKQ8EK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1D64D1477;
	Mon, 14 Dec 2026 23:15:56 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B6CDB3F632;
	Mon, 14 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318958; bh=f+AtORqQyWmbkw7fSNjcpj76KXbyIIcvKcxeZtBdseo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=q7iKQ8EKx+4CXuEwRfZanoYBAN5Zi1Pb8pCkkwx/uhBS9dWS+jh6aCI3HyZH4pP70
	 wkC02bB0st5vXp3dqM71Z/+RRtqBUFLrc0ryWCjkFBDkAbGu5p998HDTDlC7MljlM/
	 Mp5OtqUbm47P9e7AH3a2VV9NI8AvpA2ODePFCy8A=
Message-ID: <abe9f8c1-b0e5-4736-bbc3-b9af644cfa09@arm.com>
Date: Tue, 15 Dec 2026 12:45:51 +0530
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
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
From: Dev Jain <dev.jain@arm.com>
Content-Language: en-US
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 15/12/26 1:21 am, David Hildenbrand (Arm) wrote:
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

It *should* hurt these uffd operations :) for other places using flush_tlb_batched_pending()
like madvise etc, they do it for one pgtable length. Currently the uffd paths operate
on only 1 PTE under the PTL, we should (irrespective of this series) batch this path up,
and then we can have similarity with other paths ...


> 

