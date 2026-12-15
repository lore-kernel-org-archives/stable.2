Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326309;
	b=rdJXz2wef/6BMux3ZSU+QqzcIZaAQyLnAaXvYZGt7hvzgGPgm+ayBC1SYwaP4vg24bkK
	 X3McFNRgNs0sUBihSSOH6G/PHZqgB8DnZsAsF/a2Aucu45vG635JlGvkGA3DL/s4K13ct
	 QjAGsy0pd447GUFVP+IHV7LseSAQnWHLKr71ysuKLjtz5u7LVqw+IrXVjrKYjop7Xsaa7
	 c/SgqbRp4OBBTRmCwF6JwJ7NG18A5IqDsKdrVXKBACv1BwUF01Rb4cEnwY4PUg8OsX7MR
	 8d6jTp1ETXp95gDASUQPBTvwBph7VKc+SSohMF68FYolU1ymMAVepaPLEtyZNFskS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326309;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Y0a3IA8VST+kgwJvOIDIwtnnYqitzlgDDpzgOer8Sr4=;
	b=ye9/pm1i0/Q/YjXw9bThLyP/aIAkPGIiG+mKEr1zsG4txKi45MPeH8PZ+OoHDaD30/e4
	 spy3cNb06/+KR8f1iBtpiD9X+JTzaJHf20ieXDVoTEpvvBlYTeyoY8UEtAhaxqYF9ekR3
	 X2nYH4cCv3L5eYJb0wH58EXQ7Vi7sCAeazP8rHzk2sbuU401y7DKYtZT4CVho2Csu9KFh
	 BkV73cTJT66Bq61UT9t7Nxlj/9kfdSctZK7VmQ2/h0rluKwNpM8V1ihL8AYZGbMYHXMVc
	 vlI4g8EU0LsS/9cQSFFB7Jcg2nRdR4f2W8zer24KoV9pfiiNy/38uGFRYYOsZ4IObFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rpsFkyf6;
	arc=none smtp.remote-ip=91.218.175.132
Received: from mta0.migadu.com (out-132.mta0.migadu.com [91.218.175.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9254606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9254606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rpsFkyf6
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9zFP9l33Z6xXMA3twEzlOCBYBRUBxIztSxiHK6P5li8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797326306; v=1; x=1797931106;
 b=rpsFkyf6CPmxsEbslyASqXL+QFYm0zU+IbuuJmcbyH1k8PxPLHmFoU/WT5WDPwCZpnU0BdJL
 aQNNtDKL43unhzG4MpIxz8I+iAKE9z9/ZIcULs6K9xh5iM99NCAwGouym0qsvf2UkBWxGaXPGMn
 ySGAvVOGr9OsKS02lVV2V31I=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7895f1d9db8f1e75;
	Tue, 15 Dec 2026 09:18:26 +0000
X-Mizu-Trace-ID: 7895f1d9db8f1e75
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
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <mrq8tr0b.ritesh.list@gmail.com>
Date: Tue, 15 Dec 2026 17:18:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 Donet Tom <donettom@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
 <mrq8tr0b.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Andrew Morton <akpm@linux-foundation.org> writes:
>=20
>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
>> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
>> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
>> destroyed:
>>=20
>>  WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>=20
>> If the PMD_SIZE allocation for a vmemmap block fails,
>> radix__vmemmap_populate() falls back to base pages, starting from the
>> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
>> the requested range.  A later hotplug overlapping that PMD finds PTEs
>> already present and hits the WARN.  The device DAX namespace then =
fails to
>> probe.  Skip addresses below start in the base page loop.
>>=20
>> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
>> population", which makes the left-over entries fatal.
>>=20
>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>> Cc: Donet Tom <donettom@linux.ibm.com>
>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>> Cc: Nicholas Piggin <npiggin@gmail.com>
>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>> Cc: Muchun Song <muchun.song@linux.dev>
>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>> Cc: <stable@vger.kernel.org>
>>=20
>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>> 1 file changed, 9 insertions(+)
>>=20
>> --- =
a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-r=
equested-vmemmap-range-with-base-pages
>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>> 	pmd_t *pmd;
>> 	pte_t *pte;
>> 	unsigned long pfn =3D page_to_pfn((struct page *)start);
>> + 	unsigned long base_start =3D ALIGN_DOWN(start, PAGE_SIZE);
>>=20
>> 	if =
(vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>> 		return vmemmap_populate_hugepages(start, end, node, =
NULL);
>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>> 		}
>> base_mapping:
>> 		/*
>> +	 	 * Base pages below the requested range would map the
>> +	 	 * vmemmap of other sections and would never be freed.
>> +	 	 */
>> + 		if (addr < base_start) {
>> + 			next =3D base_start;
>> + 			continue;
>> + 		}
>=20
> Agreed with Sashiko review comment that, if we continue from here then
> this can cause a bug on older kernels like v7.3. If next time the =
allocation
> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
> vmemmap_set_pmd() can hit a
> bug due to:
> 	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>=20
> Instead, I think we should do the following:
>=20
> base_mapping:
> +               /*
> +                * Base pages below the requested range would map the
> +                * vmemmap of other sections and would never be freed,
> +                * so start at the requested range.
> +                */
> +               if (addr < base_start)
> +                       addr =3D base_start;
> +
>=20
> Sorry, I missed it earlier since I was focussing on non alloc failure
> path and also on upstream vmemmap_set_pmd() is removed. However =
Sashiko
> noticed that this could hit a bug on the older kernels, where we still
> have that aligned check.

Whenever I see powerpc implementing its own vmemmap populate logic, I =
always
wonder why it can't reuse the general implementation. So, I tried using =
AI to
make some modifications today, and the results turned out pretty =
satisfying.

The trade-off is that PMDs crossing the device boundary are now backed
by system memory as a whole, including vmemmap outside the requested =
range.
Later ranges in the same PMD reuse that ordinary mapping, and small =
devices or
memory_on_memory blocks may no longer use the altmap for their vmemmap. =
I'm
just not sure if this aligns with the expectations for powerpc =
maintainers.

Use a general-purpose implementation so we don't have to run into these =
potential
issues caused by conditional logic again. If there is an issue, it is =
most
likely in the general layer.

The final implementation of radix__vmemmap_populate() became the =
following (much
simple).

  int __meminit radix__vmemmap_populate(unsigned long start, unsigned =
long end, int node,
                                      struct vmem_altmap *altmap)
  {
        /*
         * The altmap decision is per PMD: a PMD-sized vmemmap mapping =
can
         * cover more than one section, and the range may span multiple =
PMDs.
         */
        for (unsigned long addr =3D start, next; addr < end; addr =3D =
next) {
                int ret;

                next =3D pmd_addr_end(addr, end);
                /*
                 * Only a PMD-aligned mapping that stays entirely inside =
the
                 * device may use the altmap.  Back the others with =
system
                 * memory.
                 */
                if (IS_ALIGNED(addr, PMD_SIZE) && altmap &&
                    !altmap_cross_boundary(altmap, addr, PMD_SIZE)) {
                        ret =3D vmemmap_populate_hugepages(addr, next, =
node, altmap);
                        if (ret =3D=3D -ENOMEM)
                                ret =3D vmemmap_populate_basepages(addr, =
next, node, altmap);
                } else {
                        ret =3D vmemmap_populate_hugepages(addr, next, =
node, NULL);
                }
                if (ret)
                        return ret;
        }

        return 0;
  }

>=20
>> + /*
>>  * Not able allocate higher order memory to back memmap
>>  * or we found a pointer to pte page. Allocate base page
>>  * size vmemmap
>> _
>=20
> -ritesh


