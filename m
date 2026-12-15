Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330346;
	b=wrJAeaB8fVlhPr0izD7qHosFv6yxFggGZPhFPIuwfMDvANZyQIDykoT4w3ykVA56gaCA
	 qKhlaufdIOodXtDfqHMvzAiYqYGHnJ/YqYXlESKDFCB9o993daKxi6VzvzYNR4CD03LKY
	 4qX/I/p5mPWxRyyG0jQh9frZQ1FkaQuaIVIJ0KukPsnAE107NkSBRXq685eSqXjYNPppy
	 LQM7LC/OdLJU9D3jr9HW7oDd8gNzp2QqkgHyaG0aZ0AQtXaNEwcWUeQnFtaPmcxWfGtAj
	 iBt3iZbXBAYqGRkdSHeUbQkwBj7OEychD4N+GJUvykt9SDTsCztd3DnsLWt+teE8x3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
	b=hjLTwPSEMkubQv1lHqyoJbowqvxS0LQ9Y8suK4nUuUlfawxMzs9ElEN7+DqVCfarnTrO
	 5CW3SmfBEQNX0D07f0Pw2mhXnNZHKYHFCfXmDsgd0CJdGYmUgZFcdIfAcCfbFoWLCMWZh
	 AjyznFaICPzNoe8aTJ0DcQ5s0amvCGae5run7uBzpbvkHKT20opEEgi13SBXQcauV8kXV
	 YmmWHDGpVAMUIyGH936SPWhLzVk8a6043DM8ciQpQ4a1h6SJTrigK6mt+loH3+l2lqIVQ
	 PUmMjEzCQOPWAoMmiResbW24aFkQ8CDJHPm09g1C747itwf8xPKcPpNQVlGMfUgSZSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGYeAgZK;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19330606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19330606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGYeAgZK
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so274525a12.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330345; x=1797935145; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
        b=iGYeAgZKTENVXxmUstjobzLHgjuKkFqMNUbNAmSAQMfDXYmtOrcC8ugqg6kHDFA7pb
         QslG1cMO+K/yHsv74kNGBX9Us1XQnWkqoIMFn6ggIfRriWuq1uc6t459JbmgZifrEj5E
         djjwrTZ1+aSMZb49LoeMh9V8Ch0V7C754fnK4aoOt7AjCE+IlOdjOXiz+hAg9mB1S1N4
         swL1BxKIZ9RZMbk4fWM3fEgvc5/9aYel5kG/My5K/3wFgRRQXvVtZ1q5Edl3X0yK0VmN
         jZACk/hBQfe0lW0ufQF1HkDB/CN2oMTxxRUZPhoEa+zsnA/Fyal3eW01cFiND6abE/NO
         UFMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330345; x=1797935145;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZhtZspP/sdfcmyOTMAvHvXDEncN4mWllyAlYwRZN9BQ=;
        b=MMMrwjfmxS1XLJcYgPz0GMmWkn+j4Fv/MTlb+fnhWINAAkzLSFkjJ8iSqhb9j6SDvO
         u4GP165QU/ItH0oe/mxZikYeqlvccLn5T6jyvMlWcgn/Zsic65UiwTVSY7sel3xiWysB
         pdWX6jUswVyU40YV52utIZldAVFFNtW0uboALiGAvjzPcqdx9s2DXyLZ2V2WBzkisTJ0
         /FYg6eUBZWr1MlXZ5ls6AqdP3Lvw2polZKtoDz3wtPtJeZicxbWKjGVEolC7psXdK51b
         2mFTgg/Ymlj/cPd22GgqAaNKkgZH35xi63uggOgPh51lgPhYcAOGFL53i92vyQXXMOeQ
         nDBA==
X-Forwarded-Encrypted: i=1; AL+hErFnXnSYGFvL9d4e+auiY9xmaNvdHnfJQEl7KAhbsulYDSoEXueyJJrMAJvGjHbl5o9S0dHgqL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVXfDjDDamdHueaIDFAJaHRQV1MMtkwODjr4XyyFuYLcd+9OEH
	qDMOxU8U2kA/90oZlrlDvEzxQMDXc67Ee4jHapKqMBkziq59ULA7BrSMW5Lgv7+n
X-Gm-Gg: AZFdTZfxMBsxx169WhyPv/KklUq0RPCC5t5YcoJYkDPsvE0MWAzsVY/tudnFfv0remK
	qAeElfX7EkdQeaW2YMCVRm1Wkrr/2u3taSnDpoEn7VRXtgnyi/Vc9WJWYQeJIsXAMkj9VfdP4+i
	beUAuOixRCCKtRh27wBhxSkU7K8f2L8usa8nNuvfe6SPv/MlTdkeFXzNBn4u9EX4H2HqgUevUsi
	utxhMjEvjb4v60TFMnwLxyUZIzip3oBbql6AHptav1behwVNx+qmyA0pgRY+jJqMz9KB1ixDYJd
	pQ5J1LU3xSey/bBqvVF7jfdtBjeE6LUPeMhRQjZHpGTcZvqto7EoGnhaV89K4PPn/gRjpcHQ4fN
	o6wu9K2Qlw7kjfHCAcQlwlxFJf0rCtpxbNbu04JagCXKJCnJSvlmEqvrVDeQoxTvyStK3TMDQSJ
	H5hX5KIBoaK0WRJZD61cFKQlnlKBWdyQSe4d8ko4tqiwNB7cHIOprjPTiGjtl4FVC5Q7phv4rBn
	nqnvOTJnSaiG/K2DU+bYTJB3OJ+gezYljmaRqaSJVN3j/OukSSv5dHw1zpcvWT18dWjqMcIW/tM
	mV7nqnyzGj96jNTRQ5lF2fisBQpmHYyFDzk97Bj8sa0p13vp
X-Received: by 2002:a17:903:19cb:b0:2f1:9311:2da6 with SMTP id d9443c01a7336-2f504803501mr15497605ad.59.1797330345153;
        Tue, 15 Dec 2026 02:25:45 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm14561905ad.49.2026.12.15.02.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:44 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
In-Reply-To: <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
Date: Tue, 15 Dec 2026 15:42:22 +0530
Message-ID: <ld5qua2h.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org> <mrq8tr0b.ritesh.list@gmail.com> <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Muchun Song <muchun.song@linux.dev> writes:

>> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:
>> 
>> Andrew Morton <akpm@linux-foundation.org> writes:
>> 
>>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
>>> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
>>> vmemmap allocation fail, and kept failing after the fsdax namespace was
>>> destroyed:
>>> 
>>>  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>> 
>>> If the PMD_SIZE allocation for a vmemmap block fails,
>>> radix__vmemmap_populate() falls back to base pages, starting from the
>>> PMD-aligned address rather than start.  That maps vmemmap pages outside
>>> the requested range.  A later hotplug overlapping that PMD finds PTEs
>>> already present and hits the WARN.  The device DAX namespace then fails to
>>> probe.  Skip addresses below start in the base page loop.
>>> 
>>> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
>>> population", which makes the left-over entries fatal.
>>> 
>>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
>>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>>> Cc: Donet Tom <donettom@linux.ibm.com>
>>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>>> Cc: Nicholas Piggin <npiggin@gmail.com>
>>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>>> Cc: Muchun Song <muchun.song@linux.dev>
>>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>>> Cc: <stable@vger.kernel.org>
>>> 
>>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>>> 1 file changed, 9 insertions(+)
>>> 
>>> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
>>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>>> 	pmd_t *pmd;
>>> 	pte_t *pte;
>>> 	unsigned long pfn = page_to_pfn((struct page *)start);
>>> + 	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
>>> 
>>> 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>>> 		return vmemmap_populate_hugepages(start, end, node, NULL);
>>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>>> 		}
>>> base_mapping:
>>> 		/*
>>> +	 	 * Base pages below the requested range would map the
>>> +	 	 * vmemmap of other sections and would never be freed.
>>> +	 	 */
>>> + 		if (addr < base_start) {
>>> + 			next = base_start;
>>> + 			continue;
>>> + 		}
>> 
>> Agreed with Sashiko review comment that, if we continue from here then
>> this can cause a bug on older kernels like v7.3. If next time the allocation
>> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
>> vmemmap_set_pmd() can hit a
>> bug due to:
>> 	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>> 
>> Instead, I think we should do the following:
>> 
>> base_mapping:
>> +               /*
>> +                * Base pages below the requested range would map the
>> +                * vmemmap of other sections and would never be freed,
>> +                * so start at the requested range.
>> +                */
>> +               if (addr < base_start)
>> +                       addr = base_start;
>> +
>> 
>> Sorry, I missed it earlier since I was focussing on non alloc failure
>> path and also on upstream vmemmap_set_pmd() is removed. However Sashiko
>> noticed that this could hit a bug on the older kernels, where we still
>> have that aligned check.
>
> Whenever I see powerpc implementing its own vmemmap populate logic, I always
> wonder why it can't reuse the general implementation. So, I tried using AI to
> make some modifications today, and the results turned out pretty satisfying.
>

Hi Muchun,

After the HVO cleanup - I had this in mind too, to see if we could move 
powerpc to generic implementation instead.

> The trade-off is that PMDs crossing the device boundary are now backed
> by system memory as a whole, including vmemmap outside the requested range.
> Later ranges in the same PMD reuse that ordinary mapping, and small devices or
> memory_on_memory blocks may no longer use the altmap for their vmemmap. I'm
> just not sure if this aligns with the expectations for powerpc maintainers.
>

However, I still would like to have this fix backported to older
kernels, so that it gets routed to all other distros. And thanks for
sharing the change, once this discussion is settled, let me plan to
consider it as part of the cleanup that I was planning.


@Andrew,
If you prefer me to take the current change and propose a v2 as per
my/Sashiko's above suggestion - I could do that as well. I would like to
retain you as the author. Let me know if that works for you.

-ritesh

