Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277910;
	b=edT9RqUEupH6WBYw4yo95NBk0a37uF8xz9zis8jTz0YTlv7N/T/SxPGQg/YfJO3arlss
	 wkikFsVFEKD5yswrc7FBb/uj3D2NgCn7BN+K1MPO423ExQc+Qb6gAtMNfzw542Jo47dXi
	 7AFOVZ2MlOpg8vSChZNRiiBVDYfapvQt2uBToO5/SeHqeSjihRQVBqfdbx61p+lJleBX7
	 NNt8kAptncCR7ydSS9xbQx0xjFvQk7SnsKJyMZz1RUhgkKj2HTHnf7MjNmw0iT+HAw6CL
	 Vg0ahoNKaZjZQVrodsRkChg54NPLDbs+/Rga3wNZXILQuiODiMwfSgXSXSO+mWnULUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277910;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0JhGjbyXyAvS3Vh34eiBHvakKIcEE6ruxpT458pS2ZE=;
	b=k0Klpgqi/Pe4xyu0gwZUMkl45BilOnxr9tAmz/rDd53DFzVfD00CzUSzHpx63UDEDAlT
	 LbxGsIpa1GRN2HtwQkeWHGhNXZM6h43jVMYa0UTfWzlbFjsw4TR1TDy5Qj5Tza7uKlAWQ
	 Z/dcrQRoYOGrGjR0jCrHXIaa/d1Pt+0n2+0YjFZKqrVKPYuAcEfEVVvNS83LokcMd6Pya
	 DQjkEM/B9lQEi3UKakRW0VGVd1GDU8w3164iZ5rFE1aCJaguY6EnYBso29CMzOTTEkSQh
	 Drz/Hb2ouqrXgmMVLhr0FyA+Bwsde/GOg+a57fq7Nffy5dGOWZzxyUbVG1Ayo55yFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAwgmhkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275DB606A31D;
	Mon, 14 Dec 2026 19:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAwgmhkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619111F00936;
	Mon, 14 Dec 2026 19:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277909;
	bh=0JhGjbyXyAvS3Vh34eiBHvakKIcEE6ruxpT458pS2ZE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VAwgmhkjoYZttYSVoOwdO2OKWzlb/Jxc4riI7J8vmnoH3iDLTXBzk1XSahGUyKwH/
	 +3rxZdvG2cJ1arfulwnHBGg+p9zHlAYKyGNkC2n0E4Uoyv7gUflT1DNB66pHccJfnY
	 em4yo8wk+CmhDaXzr4Ny9rDkuFTfanTMLS7uI1FFhDr6jQMrOWnyfAW/bPywJw7xwL
	 v8k4hhqPIyshJvVr12ha5CbD1VOb/25RRiso+i/dkkdww7bTElcPBQoPenl9yttWxY
	 H3qWxqQTX0iBPgWifdW/6ctZpufb0AiytBIRk0DHvxq9VcZ0P0KAASy3Q6VI5Nxst9
	 4xGMY+UbYJbHA==
Message-ID: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Date: Mon, 14 Dec 2026 20:51:42 +0100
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
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 18:25, Ryan Roberts wrote:
> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
>> On 12/14/26 17:41, Ryan Roberts wrote:
>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>>> zero page. Neither operation needs the old shmem folio's lock, so either
>>> can complete before reclaim flushes the old translation.
>>>
>>> On x86 and arm64, a thread can therefore read the old shmem data even
>>> after the ioctl has returned and another thread sees the new contents.
>>> On arm64, installing the replacement PTE before the old translation has
>>> been invalidated can also violate break-before-make requirements.
>>>
>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>>> =======================  =======================  ======================
>>>                                                   Cache VA -> A (RO).
>>> Clear the PTE for A.
>>> Batch the TLB flush.
>>> Drop the PTL.
>>>                          UFFDIO_COPY takes PTL.
>>>                          Find the PTE empty.
>>>                          Install VA -> B.
>>>                          Drop PTL and return.
>>>                                                   Load VA through the
>>>                                                   cached mapping to A.
>>
>> I think I argued somewhere already why we don't really care about it, and why i
>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
>> that's not how UFFD is used. UFFD users either zap or never fault in in the
>> first place.
>>
>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
>>
>> So I don't think we have to worry about this in the context of this series.
> 
> Hmm, I think you're saying that if user space does dumb stuff with the API, and
> end up losing coherence, when we don't care? Dev has a reproducer that shows the
> user definitely can do this.
> 
> I guess on x86 the user is only hurting themself, but on arm64, this also

Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
different reasons" :)

> violates BBM requirement, so left unfixed, a rogue user could theoretically
> force amalgamation in the TLB, which would be a security escape.
> 
> I can look into fixing it only for arm64 if that's preferred?

I guess we can fix this here for all. I was just confused for a second why we
should care ...

Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
get rid of mfill_sync_tlb?

-- 
Cheers,

David
