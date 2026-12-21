Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882193;
	b=Pt/Y6Gr4hgBSU0+CKyO6BF75wkxY8wc2o0aRY2g9WUnci0YabfAW9d/12KSE+nyXHFGs
	 KHiEiFQ2yJNxwvfcb0965pAztlcd64E08Voryf3WgQnLb/GUV7W1lGXMoaku9XYIClSrQ
	 SUnir3pf/YuXnmoxsxO5PdByPJsFp7o+m4qCvmby4JzJD2esoNw/ezk+objmEgqGiGeUS
	 hLN2BspzjsayfUrrQj4FBeC76djQFvF8nsX6c4SRkUDs4B6o6M8nYpuGLWcUIstsFYANz
	 MljTQy4p2hSnXb68S9llmQ558V3aKY88lmbuZZFuOjT/PI1fflqciAqsFyHP2IUssRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
	b=oHLR/29HOUXY0rVbdqgkruJtiFJtJTGZmvQVSvV0tYD5UjjqdIB2q+6S/fB9zPgGui4j
	 ZcHrKzDvfvnOcuuuLznk4kwLBRP9QxQGwzQQLIKgtrNn6f/bQay8wUEnZfnh7NOxYteT9
	 rfPxB8Uo9WK0KmGU/oRptSaDPfztImtUJ1gNkrSmrr953INMjXMmNIR+T2rOyGAqpzZuf
	 TGg3q+2T1r29LArEZ9jv5oS0JlNIfnJLfiW5R8qrS2JxZ9wK7BKLvn17de3as4XJzkcv2
	 /pdfeVq90t1Vqiw3PbxWBka9L5Kf5dXsF3hR9DFSLRjTeuB5fW9x9hfC6xjKgVg4jnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CC9606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7CC9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1718a12.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797882191; cv=none;
        d=google.com; s=arc-20260327;
        b=Uo+dyUQU18ZDXaL41EG3reenZOmjMfR+V3Sd7tVd4xi7Fa382lq8x4Bub0krauJF2W
         1XkskdBToVEqoM9X9hj9ywmLroKPvBZjqGojvk84ajCjvTcMirpNnTsMtH/3xxkKLimE
         GS1yRDVgTqz/3TdjUmEmdjCHEE9EUU57/PB1O2oUdJ3wljNuhQMei5C/geiLW9hOSVFx
         19PVJWcSDk2CaMe1mG19NlNVaBO5AobGoXV515Dik+IBV9zi7ZKzs2jPzTkYxLTK5zF2
         DcwCJFdub/Ck567L/y8aaxhJY8/uz6lEiHNzFdAk2jQwE2AarLnAszVmLjJiY710QXZl
         lJxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        fh=2BMuUm/SP2LlfUt2nc/IWntRRFx9n5qKeFnepAPxSyk=;
        b=IUNQcNi2mADRpavbAAv8HlUC+p9WbolOOwpNMYksTz1XfIWoVz6s5tsX/NGoFvym5M
         54nY7N2TuIs9uzYldzNI3aKoowwGLNq/8hPOD0Y7lASr4yXcY18cdUraAh/Ix2XQCZJF
         x+8Fp3GopgUTIL+owwR3rdhyHdZssF1/RZt2QrRKYqVch8isza8zx8NcskpO5sLlwLb0
         b9A3+80PzRKXOSVbV6Rv+swFwbW7tjW+wUhCy3xECC1Zf++XPHOHcP6o4NTtro8q1lps
         XtGiJqVhvSah60H26+YwaB6NBhQW7pYnv9PQCcnbgUAPBMzhl+hS6YiqC63CyBYsQeUt
         a4Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882191; x=1798486991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=QCrGIzweTOufrEAj2QUvHetl2QV+3hDBJa8wuyKaihxSXzBUGsbSQahUd6feoh3V/c
         WjRoaZf+CWbiId6uFmcnN/685YLuXcrkGTL2fk99QEoaJpmRYsjOkfrvOqrG1zyg9ALS
         zJF8gU5dg5AFvZDx6ESeP1EXcHuBZVbJCoJMr56jnIDmxgeqJKA3oa1O3kmm3f84+JT1
         qIlulEoEoFAnY92qMERJZ5YEv2cZmCY52ZH3m/fcXyvmPWKJfdj2I1NW29/Jk8eUuAx3
         hbkCa2TycuxbWHiwJSFPzA6TqQfIrDNNdxq+fIrrFSWbKEAJOGQfEdTCzdPREeMz5c7Q
         aPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882191; x=1798486991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=t87tTbBW6a5bemtaJzfKv13K9RJXsPrEpi1+34grzhzqIGsy/3/zrTKLcdKtx1WCVL
         9x6CDyC4h6mBO3iEFTHtJYfGejcNuZ9hXxQ8VORikplX4BwzcGOBw/Iln6G6oab135Nu
         ErOKfs6HLZyktdUeuebH9a62Enff/D4/bgDYeCmKUAPXzoufRQZcxutFX7L6xEnjhi4w
         uNOuQmgrnkwLstjFvsP+0UHEaiUSRncqkQHdWXmsT0MA9XvuIHranCAVAHeSDQ35hQIy
         8IYDmt9jQ5ylzcyZmITJIUAu9J7Ujvy6QX9qEogjQk+awTyUMAlYkFwtCkfSQLT4r6oY
         wrRw==
X-Forwarded-Encrypted: i=1; AL+hErHp2pmieArTH9bH5Bo04W2c5pvDZaEUNUnrb4S5Gu0o3hmltDqvzrW/Ino32YdSuPtARqTynl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUouxwecMQPyDEiL5Q/oHtYpwFtt6J1dVeI3Fxjeux586cxQGW
	ldm5dKox6jIqs/P3WA6fi2I3in4oz4uZ1H//1MhnE4K0T3l/+Gtdg7cZvT0hN15birWM61Je8kI
	M40vYHED6SJ9Qj5GQmETpymdTLYKSRpVnJGl2gNSo
X-Gm-Gg: AZFdTZcaaj4lD1Yr4UUqgDU2BIR6Gb+UOZlGPHF2+cfh9ObREou0uxiujdcogzvHVF5
	S1K1llhyDDgguZOIsv7vMMYzxUCoYR9DDAZNaSjv0z4B1vg4rESUlyf5Feq3NNUYIUJdcwgk0Zn
	iN4gh1AxXItPhubq4eeJdiz+VeZGpKPxRNuPfRGdQgAAL8NW9IoKkusce9lMYvjoYKdKGq/4xxm
	VvzWopL+lVIDIaCZodbeTTHgPZyyZPDBUHKoUcXgNa76W0faYV4XevqrWHB23o0oL3Xh2UH0FR6
	71rLCOQP6ICpNiUVuPIrvZsKyROCq/JjLenXrb31JQaCcXIDBtuatyHQSrIyqqClcL0de7NZI2K
	MmUbuTA5gtByur0Y+rTgaPLPJ5NukvAWu/RFaE6IwQKtGwiPjfL+Tzu7K+9ux3N84phRHY4Oz0L
	5BgpY0Z+hMCMXVgpOEoNkWv4jPfd/RQImrqam5Z+sYdGIZ3l4SCgPYZ7LBH+oXKthMcTnA0A==
X-Received: by 2002:aa7:cb4d:0:b0:6d1:dff1:d7cc with SMTP id
 4fb4d7f45d1cf-6d2b58c054cmr4908a12.33.1797882190451; Mon, 21 Dec 2026
 11:43:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com> <20261216140431.3ecf9385@shazbot.org>
In-Reply-To: <20261216140431.3ecf9385@shazbot.org>
From: Mina Almasry <almasrymina@google.com>
Date: Mon, 21 Dec 2026 11:42:56 -0800
X-Gm-Features: Aa3M54qZE4NuaGOxXdW9Gq_XwplDryKKNP-_7RThNY0UAg9l0FUx7DVeGJf6NIE
Message-ID: <CAHS8izOq82Aap9kGGda6pkhYGF=2YU4saoM4Kh3uNLsyHKQy2g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:05=E2=80=AFPM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
>
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() an=
d
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead=
 of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> >
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mas=
k
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=3Dfalse install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which cal=
l
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loo=
p
> > and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> >
> > In practice, this livelock is triggered with userspace soft-dirty
> > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> > an unprivileged process holding a VFIO device fd writes "4"
> > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > subsequent huge faults. On architectures with software dirty tracking
> > such as arm64 without hardware DBM, passing write=3Dtrue also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clear=
s
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> >
> > This bug was found by code inspection while auditing huge_fault handler=
s
> > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> >
> > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> > dirty and writable.
> >
> > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > Cc: stable@vger.kernel.org
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > Cc: David Matlack <dmatlack@google.com>
> > Reviewed-by: James Houghton <jthoughton@google.com>
> > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > ---
> > v3 -> v4:
> > - Rebased onto vfio/next (no code changes).
> > - Clarified commit message impact for arm64 without hardware DBM (avoid=
s
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> >
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_p=
ci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pc=
i_core_device *vdev,
> >                                  unsigned long pfn,
> >                                  unsigned int order)
> >  {
> > +     bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > +
> >       lockdep_assert_held_read(&vdev->memory_lock);
> >
> >       if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_=
pci_core_device *vdev,
> >               return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > -             return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +             return vmf_insert_pfn_pmd(vmf, pfn, write);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > -             return vmf_insert_pfn_pud(vmf, pfn, false);
> > +             return vmf_insert_pfn_pud(vmf, pfn, write);
> >
> >       return VM_FAULT_FALLBACK;
> >  }
>
> Applied only the fix here to vfio next branch for v7.5.  We should
> continue pursuing the selftests.  Thanks,
>

Thank you sir; continuing to pursue the selftest.

--=20
Thanks,
Mina
