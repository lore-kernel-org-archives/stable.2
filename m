Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440063;
	b=uG2JB8UygbL/4NMfMUlHJteQW26RG+vc47XonZr95GXSSWz3jqEsOMAEQAdxf+fRWrTS
	 cvFlPXLCbJssMgj4/uWpJWTqC3gn1MnnabM2WEofIslyUM5+p4kVlVj1vRC7CdtXn4kwv
	 2IQwkp0M6lfGhuw3rIRW9ZrQNNMaRCkC/zOmWr62+uuudaZWBi6mzwilPV65Dte3LnIhf
	 L+i/6VroCgnpmEEEXK+G7BEDC4XNGqt/B5FM86zq9KXz4+oRcYurLY06uV6YwS8p0Zxmd
	 Skn+IgYpN2EHc0CglHDMVLHYQ2R3K0e/jfNXHkkhlgCGp/4LUmJLeSrHMd4hB5DK9Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
	b=lYA6ZRSqMP2K424S3Hq7SgE/T7GMxbowzJn2CDV2Ocr9h0QQKXE1OGi1VKivuNA0Sh+4
	 Ap5DLRBEy6nuOrio2ErYDYVpALomBM3+hMc+TX4Gs6abk7mBIsLMToVGbKXoVgBtEHLWh
	 BVRupdlQhmYRzRdpVpN61NgOvboXW5PS0P20YNmTX9pKRdA4A2wb8ZWX3L/0K9A7aMWFU
	 A8cKwGJTsed4lkwB1mf9dSSiOcZTl7RsDnY1/8NzbJYuW1vrdkdgVrfu40Bq2+LbYzYXO
	 vllgvl2gV33JxlwcEnyji7Jg2j2Px9SwWxoQKZp1UTtj/5piXzxRzD5IRnfwfJ5utNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QcL/HcmN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C83606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C83606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QcL/HcmN
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553eed3da8so305085266b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440061; cv=none;
        d=google.com; s=arc-20260327;
        b=rx6viCgjdtw3fK4mbbsZPnmbT5WOWgqUL+doCul3xWpXOFCV0e3TLGwYRIBV9tLjeg
         ZKQ+F9kn3ycRiMLVds22I3jsfnmuv0iURsZhoz+WG9/zVjvdYowrXnuMS3YZNJ0yY0a0
         ElC6K4WDXWt/MoDI07k5+vF/xCJ5MmYsll0IFsKj4sXbPdsQjWcA6kk/IEHX9BVxhfKw
         ZVhNTBj//Gv6afXLECFVZ6M7uZ15FlTstREgVtjAMlemyq85iVo4rmGO8EcnOFzoGD49
         58YMQBXc6G8K/xRxAPy9Pnn8hO7oQRSJynzIk5zcyxK5QduWU5/7F0RF1EVWqWeZ7It3
         Txfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        fh=EN3JPjKrkR0qlxqElW5OYf8dFW/nrFrO11R4TbDYFMU=;
        b=QQ6WssenJc9gAbF2KwWrEvkNFsrJhV+DF4ClRzLPxe4y8JTLqZdwcYw91Ax3KTEz24
         3AhiYQvd7h30Cncd+iMpk/181jX/H6g3i1wla6p7n04OZwcBHAl3h0Yxlk/WuvCLPQ6C
         ttFpRw090yHvvD4qDxClAQ3Ww9czZB21Ivfjx+khv+vjx7qHM2SbFwzVAx1XKGQnX95J
         0iGwnrzz0TIP8kXHHAwJIoheBz2zkSAhOoDAriNxBZ4iASpvEgvulTLv1MpVk404w1j9
         qspYUCy1VKdK8U8J3S6cCwPrdfJM4ABa/ivFoeiJXTPHIfagKWlH43Lewcvzx85dzHEI
         66qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797440061; x=1798044861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=QcL/HcmNdqtoya27X0DiqRHZYPvDqC9J3Ms9FfSEmUXfDjYvydFB+QnUiw/ho0jiPg
         1Kz/dI0gl/MqFgQ22jb5+Qk/PVQQF7zqqQwYgkLXU1A0SRx1YEGORpZMPx3KnsejeFyN
         pdT0iSq8wWCZS7GrHsWD9+iFuPILhzt/hO6MoWESc/WYux8FHsZ6JamTOvpPFTxMSlgC
         t9lR8dPU+/Cu/Z0Nt/MzTxfZyNhwjfYXRV6IfpP5zRORBx51NfXJup9TIlsEVQkPPSqF
         S9WhMWZuurPhDcURlVg52pqszi9YoAlElSvoohqNDGPd2fZVn4yArA4N+bzaSugJqs3c
         84fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440061; x=1798044861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=otZ+7ioLl+0ghnb35xEqSMGZn6eZtgJWHM9XG1VGLXo8olyGqokbR8fDQttF9upXw2
         kq3a895/Aqunv0hufyA61PkS80rp2Nh1E0LmnUYtcidWHZLsmy8mSz/LE7feub5EUb2S
         XT4HkNi0UH1NZxw25LD1iGE8jX0w+ZmHVaUoNbO+MvyqjA9rg24/ckcSAXNQM2EwMXhO
         03i6A9VshJHr0WUEGUrEMOmu9djyrgW3o/tY8j+M/eObWa/cQFsCiV23QrSFobnrDaFK
         ambiIGOEsp7O0Y45juQ14PxHLXOg/9IKHFw7UyPijmmehsqNp+6Wrs3l46nbKlYbI1ng
         xyAg==
X-Forwarded-Encrypted: i=1; AL+hErHrr5naGE8PkIWuH4pJXC2S3ctrT70NjYyeG8qIeCTWcOrmoAvxa4MlenwdG2r9S0zN+fdcdN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy2d9T+kVDRsmtc1uylFdf99G6Oz6SPVb0wbpZBQpL+GD4hr/q
	wiDaZL7zMbNlrZdO3ygDN0IcWkF9B4pdGjh3BuIS1OMrLfl3qDJEIrvsNONPLopaMqFBxoihxyu
	ooweyz1HyTfT2TeojZ3L7BrHhgpspLHerubJhN5lF
X-Gm-Gg: AZFdTZcX1OJ4dCADKfllmo0JnwzC0yyz2SytZpPSyQ0q8hSwk1lcsGxL5xSZsmSivnB
	nUWvfrU1mtXjc2nlbjni/TMTgIf7BWcHkZej5KCdJWwqjU+01EiMj4568rRFOaoOrkrVeDMTJ6t
	83Rx1HGW2n1C/AYxQAzBlOrY1usCv6PYiqqq+YHal/EXllVQhP+4/pcUL33IHdA3kAAwsJpMGWT
	/DHhdNPmiIU1DNCpLQwZ16Q1ZRPIg8sVln98VEYFOBq59hknpQ03e6xfX9cQRT6UpxArWEPlyqo
	IjsdTVtElaKGT88npx0Hb7bdBnu036GB8tGp7CqpIkMqvWibQ2iWWuqGvPDzALI6o4v1Qggseda
	dyIcmXhVicy5QLJ22IWap5Ylcj9mZXzZfXDF1QFFf4Zvwy2+VPLbZgFfRs1s=
X-Received: by 2002:a17:907:72cb:b0:c55:9a54:405a with SMTP id
 a640c23a62f3a-c567517cb67mr228006966b.40.1797440060419; Wed, 16 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261211190049.1029532-2-almasrymina@google.com> <20261214103711.64a2227b@shazbot.org>
 <20261214191255.GA3228929.vipinsh@google.com> <20261216085555.4c1a2125@shazbot.org>
In-Reply-To: <20261216085555.4c1a2125@shazbot.org>
From: David Matlack <dmatlack@google.com>
Date: Wed, 16 Dec 2026 08:53:52 -0800
X-Gm-Features: Aa3M54oIAxgl_PwqmdGjd8IluW-bslZN6NbrvI9ChdP1d6kXhQSEgsL7THblGM4
Message-ID: <CALzav=cWOqW7kT1fi14vZGhWraBzdRObgG_iBVNJ5A=+7wBQJw@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Vipin Sharma <vipinsh@google.com>, Mina Almasry <almasrymina@google.com>, 
	Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:55=E2=80=AFAM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Mon, 14 Dec 2026 11:18:44 -0800
> Vipin Sharma <vipinsh@google.com> wrote:
>
> > On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> > > On Fri, 11 Dec 2026 19:00:47 +0000
> > > Mina Almasry <almasrymina@google.com> wrote:
> > >
> > > > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd(=
) and
> > > > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse ins=
tead of
> > > > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and msh=
v).
> > > >
> > > > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually=
 mask
> > > > this bug because vma->vm_page_prot already has _PAGE_RW set. Howeve=
r,
> > > > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pu=
d()
> > > > with write=3Dfalse install a read-only huge entry without calling
> > > > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subseque=
nt
> > > > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which=
 call
> > > > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > > > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > > > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and retur=
n
> > > > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault=
 loop
> > > > and host CPU soft lockup on the next userspace or KVM guest MMIO st=
ore.
> > > >
> > > > In practice, this livelock is triggered with userspace soft-dirty
> > > > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (durin=
g
> > > > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler,=
 or
> > > > an unprivileged process holding a VFIO device fd writes "4"
> > > > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > > > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > > > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > > > subsequent huge faults. On architectures with software dirty tracki=
ng
> > > > such as arm64 without hardware DBM, passing write=3Dtrue also avoid=
s an
> > > > extra minor fault on initial write insertion (since pmd_mkdirty() c=
lears
> > > > PTE_RDONLY immediately rather than waiting for a second fault throu=
gh
> > > > huge_pmd_set_accessed()).
> > > >
> > > > This bug was found by code inspection while auditing huge_fault han=
dlers
> > > > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB=
 and
> > > > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> > > >
> > > > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > > > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entr=
ies
> > > > dirty and writable.
> > > >
> > > > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > > > Cc: stable@vger.kernel.org
> > > > Cc: Ankit Agrawal <ankita@nvidia.com>
> > > > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > > > Cc: David Matlack <dmatlack@google.com>
> > > > Reviewed-by: James Houghton <jthoughton@google.com>
> > > > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > > > ---
> > > > v3 -> v4:
> > > > - Rebased onto vfio/next (no code changes).
> > > > - Clarified commit message impact for arm64 without hardware DBM (a=
voids
> > > >   an extra minor fault rather than livelocking).
> > > > - Collected Reviewed-by from James Houghton.
> > > >
> > > > ---
> > > >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > >
> > > > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vf=
io_pci_core.c
> > > > index 511dcb49d2f6..98b9d1f84536 100644
> > > > --- a/drivers/vfio/pci/vfio_pci_core.c
> > > > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > > > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfi=
o_pci_core_device *vdev,
> > > >                              unsigned long pfn,
> > > >                              unsigned int order)
> > > >  {
> > > > + bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > > > +
> > > >   lockdep_assert_held_read(&vdev->memory_lock);
> > > >
> > > >   if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > > > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct v=
fio_pci_core_device *vdev,
> > > >           return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > > > -         return vmf_insert_pfn_pmd(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pmd(vmf, pfn, write);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > > > -         return vmf_insert_pfn_pud(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pud(vmf, pfn, write);
> > > >
> > > >   return VM_FAULT_FALLBACK;
> > > >  }
> > >
> > > Seems we're all happy with the actual fix, while the selftest still h=
as
> > > some refinement.  Given we're at the end of the dev cycle, I'm inclin=
ed
> > > to split the fix here and apply it for v7.5.
> > >
> > > Any objection?
> > >
> > > Can I trust we won't abandon the selftest if the fix gets merged?
> >
> > My feedback in selftest patches was related to small nits and they can
> > come in a separate cleanup series also down the line, I will recommend
> > to have the selftests be merged with the change.
> >
> > If needed, you can add my Reviewed-by in those two test patches. They
> > look good to me.
>
> I don't have David's R-b for the selftests.  Thanks,

It is on my todo list for this week to get done before the holidays. I
think picking up the fix for 7.5 rc1 and landing the selftests in a
later rc makes sense.
