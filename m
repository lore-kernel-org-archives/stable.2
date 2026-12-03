Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796329888;
	b=cF+HZiup7x9hnF3jwP1DimqO1dpa5ukt+AmeKvcTPxxssoRzbsqayzfMihxqco+K9v7L
	 YFE3eStLqjDFIOZDICAmKVHjFEL0n6u1kN4X0q8sHHHJLiI2orYwlK9NA9Nux2pLRDzW5
	 JuB9hrqh13HlGeZ+MBvMxO5O7yme0Nsm7LdrGRKhbrmL7nB2U9Up6NUmhAwhEyTxy595Z
	 5bhxB8RsgbPKWgXExpuC/QoOo5zfx0FiLc8cP2Ryvz7cQPDZWag7I4e26pmtbcONrcf30
	 5FEEkPvS13vDBurS31pATnCacCYITMskqlslW1UFCRXitmVHI1psr0Ec4PghxfvacVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
	b=tmWz8G2gNFqC82yc/qnX1OJtiPdK3A5FJCLfEOo+P0GT6BCdYjzYAMviD/8lRKHMpn6X
	 dYtnhymnuov0ModCxJhhZRhfl01zNLBKLQ6nQGqHZYwAbFIDdIgQhAXi+iy7bKiK2laIP
	 NQ9RO3QAEmH6LB1fCJKzdWf0r2/owU/+oYnbxwoG2fJFg3EpCDc1aQ7Wo/uP+mfF1xTnL
	 SYNQ0Lfv/nxW5gJk8pskxcOUl5REZVnRqIktpsIIC8qj2L0Hn+rzYba1E81v5eXVlzq06
	 u2NSVFep+OgjCyrcxq1mWVSb5JC6m0iW6ifn76/xFTN3uJPQ0MJ1cck0I1y78IPuNow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jfZX+Qf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB84B606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 20:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB84B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jfZX+Qf0
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55df91cf1e0so49781cf.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 12:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796329887; cv=none;
        d=google.com; s=arc-20260327;
        b=HIozuseuqW+InaCFLXPvoMyjqTTL8In/bSP+ka5GqWS6CdnGMZHUNeHPaaXsM9GR96
         DKOeallnRJFZpcaAW1RTELdoj9ruphNNfq7a+TyasOuAMhHqiA9KOIrx9JsYlnXJ/zMF
         kO8Vjn8VyZpuduzmYOjki5VlGSiXWaO74v6D5+ibnHTSFvEVgnNYjpXO22fGv8Ow61Vt
         clncEsu8/+NvKSMVva08JNBdqKOdSZCWhqLU3RMDXc/Z9PhBrfDrzyYH+06acHfRuvg/
         pHd0kWZZB4NrXxGg1HtN2/lMwJ8tEiYu2X7RdxWoyZZ7trjitdomZEEJkpJBWVrE47RF
         tINw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        fh=gUD4D6kyKauU5npZOf5UqYHccTVEypinUmSTCO136nk=;
        b=euvWjHOOUknsn3wLGsp1QFaIbhr9LfSx8fcHkX3K58NHKjg62B3pLDSFcrT+wXv7hg
         j8nB4cUtkJ4mAsM81kXY0x8qmxE9xVZen/J+OAPowgHkf1lOn9q36iLZuKhrbROLgJPy
         OPU7AnHHMat5yH/wqNtyhrLbPCZIWyEAuTxIwdv6idZNXJmsheiSznlLV2GL5I+zYj6W
         AjqMDwkud8dCW1XAzGZZpOdmVI7qwiINtiL8H0n4YrGNnZoelDzk2rrwaQzabQJ5tppo
         R6GgSmdOfSxdy0g1SHWmjROGjBXy8Q/LXIBJ79MyzHai20mPlD+d7GJ/d0DE8qibeRxu
         +EUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796329887; x=1796934687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=jfZX+Qf0dC3xK0BfvPmKNpPJdi91/elEbj58XF55CnotdfyFd5m/T0veeOqlcvifSu
         WzyiHoqIb9cG9wmUoR50g288Vx8IlAsUhLbZioy4u5kJLAMBEMJNwrY3i8RLVEwHMnvl
         ML8i8w70Wt1nl4KQUVcyf6FZnRUvmPUsl595+vB9RQ0tWUR9PsEpN47XQhfvdDvU2mVh
         wu4wTfb7SeH88hwvhvzfXeJk36MgSoHYbh6q8dvYbRmvzYaq9G+pAOJp/OUcUV65Jk1p
         XzwuzrZDH/rfMFzZqlAshUo3/aanatKzCmxBHBxJ0PFxeCMLMrvywTnBsOct3om8tjfc
         gfWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329887; x=1796934687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=FjJ6IyTxqy+ol7lZjvv6EzPubRIA8Gzb9rJKMJVRz1FoLCrRtQKg2cZjpIPyNOA9NV
         303emTa0YNrCMtOW+g03wevgXCBqv92C0n0X/SZemP8hzEyZm7c6HHmVyOegH4v58F0z
         RnglAIT/B8rFzeJbwqY9mtnPN74wR2zNgvpIw2wqsJQGRrjXrfiMSFrPGt8TUT3zzKMz
         lLy7QtLScTYligTakolG8WQt1K+PUG/SQ2pY/CCVtaVx9AbsMRB0O8dR10d5i5ivRg+j
         fqZ46x7tKgyor/Bjtl3iphPz4+0+CzjqPoGIJ01kvzDclS5WS0Lz1zzJzRU7eYbJmddy
         wW/Q==
X-Forwarded-Encrypted: i=1; AL+hErExk6NZ5tlc/tyZD3ejex503be0lbBnuNFcm+tYjFZxXt269KAgmeARk+eNXmvhDFQWJlQ2av0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fPlk5bOJ3QV3hBIHNtV63ToBwJYw7kqlas+MlBkEc3tJfObS5
	vt8ue/4Ongh6glIVb8ATHNcx3Ul7Mkd/QvKEfDxkaLHj74O1d6l58AElR3QEHdXfX5EFj8GS2MR
	lMdhSsKc64sDbo4OP9cLAW2uZb3QrghmC1QHcpjxe
X-Gm-Gg: AZFdTZdT9DYHrAddmAASYN/mWuuytW31yN+QO3/zQ10f9CgwVTCupYvPdSZMl/20mvF
	w8yV5fcFTw5j4D9K3k3R1ZyaO6QfCmG8nxCm1hWhvAXncVav36PfX0MhSfP6OfDtHz7PD+V3Hig
	BqetnIDYn/aBJvreW6YuY5/aFIeZs2g0ejt7ohEOIqVlVORwgER4nUvY1aMbEhTpMQ26IGtFu0b
	9Uc5mDzfw9Cyeevk9qBZKnxqVbBPwYvkHQ51cMmA6oIkCRUMLZH9HPNshs2sv4o++6ztO2jk1jV
	pStKp1rtzVoZM9mU58TmHo5vkMTVDxiRpwIFMrE0WWiZ0ncZcEykLBkBcIp/ccnfriecyb0UW6M
	7vJ1NxjXI2UeRbZNPp0eWuTSrRnujl1vzg+fZQlrfpV7ZQAjvnGDxscIewdoxtWjUFgiCWJdWgh
	YwruxZ2y4L8xj8GAMhFn6ZOpN8Vz0=
X-Received: by 2002:a05:622a:4008:b0:536:78de:775f with SMTP id
 d75a77b69052e-55e3406c901mr3397521cf.15.1796329885958; Thu, 03 Dec 2026
 12:31:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-3-hao.ge@linux.dev>
 <CAJuCfpHOZS6mp_no3wKmU3-S4HKspnbriUw8Mwtxf3nmw0-pfw@mail.gmail.com>
 <CAJuCfpFv=sCeib+SDWJNW6oqbNnhT+m3YjnfKh8jNkquzuYORg@mail.gmail.com>
 <793d63ff-c48b-431d-8a2a-4044feb45721@linux.dev> <81b05a10-1b20-4132-8cc6-c71b88f21414@linux.dev>
 <b63bc354-0f29-49fb-84ec-313bf4283360@linux.dev> <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
In-Reply-To: <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 3 Dec 2026 12:31:14 -0800
X-Gm-Features: Aa3M54oR41XV0ecuPFhwYgNHuyDr6aNwxKXfxTVIAgFhlbF4E0oYS8NKqxfw9oI
Message-ID: <CAJuCfpG=ukze-0tftJJAXhBHuVnRYkG18tXXygMM9rNBCTcaOA@mail.gmail.com>
Subject: Re: [PATCH v5 02/11] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:00=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/25 16:20, Hao Ge wrote:
> > Hi Suren
> >
> >
> > On 2026/11/23 18:15, Hao Ge wrote:
> >>
> >>
> >> On 2026/11/23 16:12, Hao Ge wrote:
> >>> Hi Suren
> >>>
> >>> On 2026/11/21 05:49, Suren Baghdasaryan wrote:
> >>>> On Fri, Nov 20, 2026 at 9:14=E2=80=AFPM Suren Baghdasaryan <surenb@g=
oogle.com> wrote:
> >>>>>
> >>>>> On Mon, Nov 16, 2026 at 7:13=E2=80=AFAM Hao Ge <hao.ge@linux.dev> w=
rote:
> >>>>>>
> >>>>>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and t=
hen
> >>>>>> the origin pages. If the second mapping fails, the first one is le=
ft
> >>>>>> mapped, and the callers do not roll it back. The next vmap of the
> >>>>>> same metadata range hits the stale PTEs again and fails with a
> >>>>>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
> >>>>>>
> >>>>>> Undo the shadow mapping on that error path, the same way
> >>>>>> kmsan_ioremap_page_range() cleans up after a partial failure.
> >>>>>> __vunmap_range_noflush() only clears the PTEs; nothing has touched
> >>>>>> the shadow mapping, so no TLB flush is needed.
> >>>>
> >>>> After a second thought, kmsan_ioremap_page_range() does not skip TLB
> >>>> flushing. __vunmap_range_noflush() comment at
> >>>> https://elixir.bootlin.com/linux/v7.4-rc1/source/mm/vmalloc.c#L497
> >>>> says:
> >>>>
> >>>> The caller is responsible for calling flush_cache_vmap() before
> >>>> calling this function, and flush_tlb_kernel_range after it has
> >>>> returned successfully ...". There are no mentions of guarantees that
> >>>> mapped PTEs require explicit access to be cached. Please double-chec=
k
> >>>> if this is safe.
> >>>
> >>> That's a subtle detail. I've looked up the relevant documentation.
> >>> You are right, and my "no TLB flush is needed" was wrong.
> >>>
> >>> The Arm "Learn the architecture" AArch64 memory management guide says=
 it
> >>> in "TLBs and Changing translations":
> >>>
> >>> https://support.arm.com/documentation/101811/0106/TLBs-and-Changing-t=
ranslations
> >>>
> >>> If you change a translation table entry, or the controls that affect =
how entries
> >>> are interpreted, then you need to invalidate the affected entries in =
the TLB. If
> >>> you do not invalidate those entries, then the processor might continu=
e to use the
> >>> old translation.
> >>>
> >>> The undo changes the shadow PTEs, so the TLB has to be invalidated.
> >>>
> >>> I also checked the Arm Architecture Reference Manual:
> >>> https://support.arm.com/documentation/ddi0487/md/-Part-D-The-AArch64-=
System-Level-Architecture/-Chapter-D8-The-AArch64-Virtual-Memory-System-Arc=
hitecture/-D8-16-Translation-Lookaside-Buffers
> >>> rule R SQBCS:
> >>>
> >>> If a stage of translation is enabled for a translation regime that is=
 not out-of-context,
> >>> any translation table entry for that stage that does not cause a Tran=
slation fault,
> >>> an Address size fault, or an Access flag fault is permitted to be cac=
hed in a TLB or
> >>> intermediate TLB caching structure as the result of an explicit or sp=
eculative access.
> >>>
> >>> So it may already be cached by speculative access even if there was n=
o explicit access.
> >>>
> >>> For the kernel side,  Documentation/core-api/cachetlb.rst
> >>> https://elixir.bootlin.com/linux/v7.4-rc1/source/Documentation/core-a=
pi/cachetlb.rst
> >>> says that The "TLB" is abstracted under Linux as something the cpu us=
es to cache
> >>> virtual-->physical address translations obtained from the software pa=
ge tables.
> >>> Meaning that if the software page tables change, it is possible for s=
tale translations
> >>> to exist in this "TLB" cache. Therefore when software page table chan=
ges occur, the kernel will
> >>> invoke one of the following flush methods _after_ the page table chan=
ges occur:
> >>>
> >>> The condition there is the page table change, not whether the range w=
as accessed.
> >>>
> >>> Likewise, I believe flush_cache_vmap() is also required.
> >>> The sequence in cachetlb.rst is
> >>> flush_cache_range()
> >>> change_range_of_page_tables()
> >>> flush_tlb_range()
> >>> so the cache flush has to happen before the unmap.
> >>> This is exactly the contract that the __vunmap_range_noflush() commen=
t you quoted spells out,
> >>> the caller is responsible for calling flush_cache_vmap() before the c=
all and flush_tlb_kernel_range()
> >>> after it.
> >>>
> >>> The code will do:
> >>>
> >>> --- a/mm/kmsan/shadow.c
> >>> +++ b/mm/kmsan/shadow.c
> >>> @@ -258,6 +258,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long=
 start, unsigned long end,
> >>>                                             o_pages, page_shift);
> >>>         kmsan_leave_runtime();
> >>>         if (mapped) {
> >>> +               /* Undo the shadow mapping set up above. */
> >>> +               flush_cache_vmap(shadow_start, shadow_end);
> >>
> >> Sorry, this should be flush_cache_vunmap.
> >>
> >>> +               kmsan_enter_runtime();
> >>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>> +                                      gfpflags_allow_blocking(gfp_ma=
sk));
> >>> +               kmsan_leave_runtime();
> >>> +               flush_tlb_kernel_range(shadow_start, shadow_end);
> >>>                 err =3D mapped;
> >>>                 goto ret;
> >>>         }
> >>>
> >>> Thanks a lot for catching this, I learned quite a bit about the TLB
> >>> along the way.
> >>>
> >
> > Let's revisit this. Unless I'm missing something, the unmap counterpart=
,
> > kmsan_vunmap_range_noflush(), appears to be missing its TLB flush.
> >
> > Taking vmalloc as the example:
> >
> > vmalloc
> >     __vmalloc_area_node()
> >         vmap_pages_range()
> >             vmap_pages_range_noflush()
> >                 kmsan_vmap_pages_range_noflush()
> >                   installs the shadow/origin and flushes
> >                   their TLB at the tail /* flushed */
> >
> > vfree
> >     remove_vm_area
> >         free_unmap_vmap_area
> >             vunmap_range_noflush /*shadow/origin PTEs cleared,
> >                                  no TLB flush */
> >             free_vmap_area_noflush() /* area -> lazy list
> >
> >     ... later, when the lazy list is settled:
> >     __purge_vmap_area_lazy
> >         flush_tlb_kernel_range(start, end);
> >         /* no shadow/origin tlb flush */
> >
> > So unlike the normal paths, KMSAN performs the TLB flush when the range
> > is reused and re-mapped, rather than flushing it immediately after unma=
p.
> >
> > I'm not sure this is safe. Reading the documentation, this should not b=
e safe,
> > perhaps I have misinterpreted the documentation.
> > If this was intentional, maybe a TLB flush is not required here, but if=
 so I would
> > expect it in the purge instead, together with the main range. After all=
, vmalloc is
> > frequently called, and lazy TLB flushing is an existing optimization fo=
r vmalloc.
>
> Update this point. While the logic is shown here, this change is not pres=
ent in v6.
> I originally expected this to be relatively straightforward, so I've spen=
t the past
> few days working on it. The code change is not large.
>
> However, I've noticed one subtle detail about the x86 TLB.
>
> static void init_flush_tlb_info(struct flush_tlb_info *info,
>                                 struct mm_struct *mm,
>                                 unsigned long start, unsigned long end,
>                                 unsigned int stride_shift, bool freed_tab=
les,
>                                 u64 new_tlb_gen)
> {
>         /*
>          * If the number of flushes is so large that a full flush
>          * would be faster, do a full flush.
>          */
>         if ((end - start) >> stride_shift > tlb_single_page_flush_ceiling=
) {
>                 start   =3D 0;
>                 end     =3D TLB_FLUSH_ALL;
>         }
>
>         info->start             =3D start;
>         info->end               =3D end;
>         info->mm                =3D mm;
>         info->stride_shift      =3D stride_shift;
>         info->freed_tables      =3D freed_tables;
>         info->new_tlb_gen       =3D new_tlb_gen;
>         info->initiating_cpu    =3D smp_processor_id();
>         info->trim_cpumask      =3D 0;
> }
>
> On x86, when we call flush_tlb_kernel_range, a full TLB flush will be per=
formed
> if the range exceeds tlb_single_page_flush_ceiling (which defaults to 33)=
.
>
> void kmsan_flush_tlb_range(unsigned long start, unsigned long end)
> {
>
>         flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end)=
);
>         flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end)=
);
> }
>
> @@ -2447,6 +2448,7 @@ static bool __purge_vmap_area_lazy(unsigned long st=
art, unsigned long end,
>
>         if (nr_purge_nodes > 0) {
>                 flush_tlb_kernel_range(start, end);
>                 kmsan_flush_tlb_range(start, end);
>
> If the lazy region being purged actually exceeds 33 pages, we will end up=
 issuing three consecutive
> full TLB flushes, two of which are unnecessary. I still need to think abo=
ut how to optimize this,
> so I will defer this part for now.

Hi Hao,
Sorry for not replying sooner. I myself is not an expert in this, so
had to do my own research a bit.
I think KMSAN gets away with this by flushing TLBs during the next
allocation inside kmsan_vmap_pages_range_noflush() (even though it's
called _noflush it actually executed TLB flushes at [1]). I think this
works because KMSAN shadow/origin backing pages are never returned to
the buddy allocator; they are effectively carved out. So, I think a
stale TLB entry sitting around after vfree() won't cause aliasing
issues and in a normal vmalloc -> vfree -> vmalloc cycle all CPUs see
the new shadow/origin PTEs before the new VAs are accessed. Again,
this is based on my limited research and understanding. I could not
find any discussion about this on the mailing list to confirm.
Thanks,
Suren.

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/mm/kmsan/shadow.c#L264


>
> That said, it has been a really good learning process for me.
>
> Thanks
> Best Regards
> Hao
>
> >
> > Would you mind taking a look at this concern, or letting me know who I =
could ask?
> > This would be a good opportunity for me to brush up on my TLB knowledge=
, and I would
> > greatly appreciate your input.
> >
> > Thanks
> > Best Regards
> > Hao
> >
> >>> Thanks
> >>> Best Regards
> >>> Hao
> >>>>
> >>>>>>
> >>>>>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vm=
ap_pages_range_noflush()")
> >>>>>> Cc: stable@vger.kernel.org
> >>>>>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >>>>>
> >>>>> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>
> >>>>>> ---
> >>>>>>  mm/kmsan/shadow.c | 5 +++++
> >>>>>>  1 file changed, 5 insertions(+)
> >>>>>>
> >>>>>> diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
> >>>>>> index 0c88d89bf0d6..212449db34a1 100644
> >>>>>> --- a/mm/kmsan/shadow.c
> >>>>>> +++ b/mm/kmsan/shadow.c
> >>>>>> @@ -258,6 +258,11 @@ int kmsan_vmap_pages_range_noflush(unsigned l=
ong start, unsigned long end,
> >>>>>>                                             o_pages, page_shift);
> >>>>>>         kmsan_leave_runtime();
> >>>>>>         if (mapped) {
> >>>>>> +               /* Undo the shadow mapping set up above. */
> >>>>>> +               kmsan_enter_runtime();
> >>>>>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>>>>> +                                      gfpflags_allow_blocking(gfp=
_mask));
> >>>>>> +               kmsan_leave_runtime();
> >>>>>>                 err =3D mapped;
> >>>>>>                 goto ret;
> >>>>>>         }
> >>>>>> --
> >>>>>> 2.25.1
> >>>>>>
