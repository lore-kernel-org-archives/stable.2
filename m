Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332180;
	b=AF4LAIkyb7Yvx+9z14pS5sT71rFrSkBYbNZYVA2ic8y3qIpcMDG29OtVkM0QoUKlV07g
	 EWSBFamlHm97Ua8au1syC7GToyDXbZU54sjgvIiO/AIjg/6wYxYUyXXWgkTILaAV63/Y6
	 Xq3qLgjLww2E6e5zFkxxKuZd7UIJnzyMO7UMeLS4VI0KuIe3YSWcljcdQtCOqnItzOCSe
	 GAurZcnJk8osScarqJ8c/tp28QQhkbHeBvvkYsJ6kDwRLP+QNFflYMkSIJlYkir1e/4Hy
	 b8AdG17D+TKB1/bQn+pWkSiioaHEwinTz7/gjjJ2X9PFD3fv8LOSoBegSgg5f6exZWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=vlaoW5WlECkuzrykCL8AAdlQv4Guqjz5hjo0Zw+02M0=;
	b=1iQkb/aEGhO16AN0Y43Dttdjy1TYd6/4yt0YAVC2BjCe9qHF0ehIMMBmMy2nA1DxxnX3
	 PIx2yi28MC7J6aIVWzh5vul1fL5pN9z05OR8XnACrWKOGEd/p+aTQbV++fjySORPMgpfn
	 5UbsEacN8Q6D19H+aJYI/ek98abAmh4YvUdlX2Z1QleGLlyGeoWwci8W5sERhMGbr07fQ
	 tJn4LzwtDzpTJ0yTmNM6fF2O41Sa2QtSPq8cTm12pWcVFo1VWbbtWr2/swCqbNardbNgK
	 dRkm0nZAn2sVxprwnD9bKBqbNPXbQoJHr+AhCkK6A+V2iIFjuC4Y+2SPRLRNww5kqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9UYZYYI;
	arc=none smtp.remote-ip=95.215.58.244
Received: from mta1.migadu.com (out-244.mta1.migadu.com [95.215.58.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79784606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79784606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g9UYZYYI
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6ZcGA+5Ud+AD1o/OtEJRilKt93ynFw6BoQasEDlJ0oU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797332177; v=1; x=1797936977;
 b=g9UYZYYI1NwB+ImPNehC5Jcj0jDYOFz64jGi97ftrLY186DwydhsMUdg3qTBkXOy1V3kOrth
 O98pRDA0zutvo+v97ByZ12VXPIx6v63H43/ry1/MPmDRwWxejCrMI+AlPNrOcOxZZxmDXYndOFi
 RsAgAeCUXKHLHncJn232WHg4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1223fba7bf328fb2;
	Tue, 15 Dec 2026 10:56:17 +0000
X-Mizu-Trace-ID: 1223fba7bf328fb2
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
In-Reply-To: <ld5qua2h.ritesh.list@gmail.com>
Date: Tue, 15 Dec 2026 18:56:03 +0800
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
Message-Id: <88208A3D-4169-454B-9D19-8A00BE12DD17@linux.dev>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
 <mrq8tr0b.ritesh.list@gmail.com>
 <BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
 <ld5qua2h.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 15, 2026, at 18:12, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> Muchun Song <muchun.song@linux.dev> writes:
>=20
>>> On Dec 14, 2026, at 12:39, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>>>=20
>>> Andrew Morton <akpm@linux-foundation.org> writes:
>>>=20
>>>> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX =
namespace
>>>> failed to probe after a neighbouring fsdax namespace had its =
PMD_SIZE
>>>> vmemmap allocation fail, and kept failing after the fsdax namespace =
was
>>>> destroyed:
>>>>=20
>>>> WARNING: mm/sparse-vmemmap.c:268 at =
vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>>>>=20
>>>> If the PMD_SIZE allocation for a vmemmap block fails,
>>>> radix__vmemmap_populate() falls back to base pages, starting from =
the
>>>> PMD-aligned address rather than start.  That maps vmemmap pages =
outside
>>>> the requested range.  A later hotplug overlapping that PMD finds =
PTEs
>>>> already present and hits the WARN.  The device DAX namespace then =
fails to
>>>> probe.  Skip addresses below start in the base page loop.
>>>>=20
>>>> The rounding came with f5164797284d, before "mm: Generalize HVO =
vmemmap
>>>> population", which makes the left-over entries fatal.
>>>>=20
>>>> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start =
alignment")
>>>> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>>>> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>>>> Cc: Donet Tom <donettom@linux.ibm.com>
>>>> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
>>>> Cc: Michael Ellerman <mpe@ellerman.id.au>
>>>> Cc: Nicholas Piggin <npiggin@gmail.com>
>>>> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
>>>> Cc: Muchun Song <muchun.song@linux.dev>
>>>> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
>>>> Cc: <stable@vger.kernel.org>
>>>>=20
>>>> arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>>>> 1 file changed, 9 insertions(+)
>>>>=20
>>>> --- =
a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-r=
equested-vmemmap-range-with-base-pages
>>>> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
>>>> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>>>> pmd_t *pmd;
>>>> pte_t *pte;
>>>> unsigned long pfn =3D page_to_pfn((struct page *)start);
>>>> +  unsigned long base_start =3D ALIGN_DOWN(start, PAGE_SIZE);
>>>>=20
>>>> if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>>>> return vmemmap_populate_hugepages(start, end, node, NULL);
>>>> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>>>> }
>>>> base_mapping:
>>>> /*
>>>> +    * Base pages below the requested range would map the
>>>> +    * vmemmap of other sections and would never be freed.
>>>> +    */
>>>> +  if (addr < base_start) {
>>>> +  next =3D base_start;
>>>> +  continue;
>>>> +  }
>>>=20
>>> Agreed with Sashiko review comment that, if we continue from here =
then
>>> this can cause a bug on older kernels like v7.3. If next time the =
allocation
>>> succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
>>> vmemmap_set_pmd() can hit a
>>> bug due to:
>>> VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
>>>=20
>>> Instead, I think we should do the following:
>>>=20
>>> base_mapping:
>>> +               /*
>>> +                * Base pages below the requested range would map =
the
>>> +                * vmemmap of other sections and would never be =
freed,
>>> +                * so start at the requested range.
>>> +                */
>>> +               if (addr < base_start)
>>> +                       addr =3D base_start;
>>> +
>>>=20
>>> Sorry, I missed it earlier since I was focussing on non alloc =
failure
>>> path and also on upstream vmemmap_set_pmd() is removed. However =
Sashiko
>>> noticed that this could hit a bug on the older kernels, where we =
still
>>> have that aligned check.
>>=20
>> Whenever I see powerpc implementing its own vmemmap populate logic, I =
always
>> wonder why it can't reuse the general implementation. So, I tried =
using AI to
>> make some modifications today, and the results turned out pretty =
satisfying.
>>=20
>=20
> Hi Muchun,
>=20
> After the HVO cleanup - I had this in mind too, to see if we could =
move=20
> powerpc to generic implementation instead.
>=20
>> The trade-off is that PMDs crossing the device boundary are now =
backed
>> by system memory as a whole, including vmemmap outside the requested =
range.
>> Later ranges in the same PMD reuse that ordinary mapping, and small =
devices or
>> memory_on_memory blocks may no longer use the altmap for their =
vmemmap. I'm
>> just not sure if this aligns with the expectations for powerpc =
maintainers.
>>=20
>=20
> However, I still would like to have this fix backported to older
> kernels, so that it gets routed to all other distros. And thanks for
> sharing the change, once this discussion is settled, let me plan to
> consider it as part of the cleanup that I was planning.

Make sense. I was just exploring where we might head in the future. That =
isn't
what this bug fix should be.

Thanks.

>=20
>=20
> @Andrew,
> If you prefer me to take the current change and propose a v2 as per
> my/Sashiko's above suggestion - I could do that as well. I would like =
to
> retain you as the author. Let me know if that works for you.
>=20
> -ritesh


