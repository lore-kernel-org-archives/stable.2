Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275930;
	b=W4QuZ9w/r+Eiz30qRdWjsxwLg8fyys8N9uQjsKIHcRSJnkLohS8R2G/34WhlygQ2XHv8
	 UKz2xXL1gs8/Oybx8N0nAPP+HIOtLhvPo9WKd6pwNirY55JH5JqU1HqoNgsXtuDahFSD+
	 yQL6WgOL3qvWzII1PnL4oMHmcEivhL61bUqWWO6PE4Jmavn0L1z8yXIEwhgVK6qLKxJeA
	 XDgs3NzVdznR1Pbmj+g7PPZS6QAuv9H+vCq8myGtT8GSbOZ4vHD2GVVcWa1jfceUMPWix
	 lBp8ZOhnEucem6mHwoWVmceBxzB/Rx6ZZ+zFqT5q8ELjQsWRi9T4mlJ1lak5CrAF5XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
	b=170zwrzc/+sfPxCbFs/hXw9uHiryxD/KK5ssKSOU1i63/0UMWmqy43FKHeogZ+T1Rk8K
	 jK7f/O/c6WaOp88n4UquxjXH1zp+5kJ627yL3G8LmyuMisDtFzi2OktJ93Z04zKJwzd09
	 2O6J7wCSDSAU3fo4+jTmFtKP6OLv+OSm96wkCxskG1zWAKSmiOPuRvL6Y8LerjuDnrVEe
	 tBSY/DUoUDDDJ+g0FzP31F9icPcY3OYkp72BbE5n83QynXsrJ2oJkC4B9Tm1ES+HcqrIs
	 CRDys/uTy7nBTC+UAhYYdFx3STTzk9hsmdMaMhFvNzCBMbIfHwotGBFTnxVpR0vOkOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="a/cgO2Mf";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24324606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24324606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a/cgO2Mf
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f429e7f22eso5665ad.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275929; x=1797880729; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
        b=a/cgO2MfBfuk5Wq5anCH3mmq41xPTeDAhLLCQNs5DTYKmc9l4svyfS8ycO75prVmba
         iZziWVk48VpkCndgm2dzMPjHQuVc8b57dVIjuh273/7AVAiHDMFlfHa1lPFbV3zqElq3
         Ne7481FRNbgb1qEYyGSBVleIHqK1Lyj+WHZ3zzWLWaEwKNLf8aBHQF1h28oUpjMjKOmD
         XNVX29A4Mko7voOxQ3kZCcF0EjZn6FnLsgkGdcS24l5KkZxlNU9IdAUmgVqATMLpaPY4
         r1nI+dUgIrBOM2FaflmNUQzMHOKwhoydodcdD0cHFQFZBBcW4KcnHTN7/nVVUcMPKGbG
         5Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275929; x=1797880729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
        b=t1KHv0e4evWoCpWFCXEs9XEwaMeBq7r9f2tXObyeIfXBLeIlPxXcW6JOXOo9Y9HqsI
         jAHWGHFlRlZxj+6g6jDzzcoQMHfXwksSekpil8ySuaSPF6pOVXjE9KC1OAsqgF8BedS4
         YgaKz9A0uGDnv7rPfmCtYZFP9VJ+P7JYnjoSSFPBoWMa7bhWt6Pwvxuao5/+0/1YAnIw
         jHeF5ZnLl75vGl4nel13G6h6PCGpto+3rdBEySvEMUEC3EBH3qKYolbeC0yscSDUWcnu
         tSuSsQCG3Xb70syK0U7MafY7KoBuu+xoXO/40Zj+GAwWl7rP1tovM0FMdjlpeIUaBn3J
         pQ6w==
X-Forwarded-Encrypted: i=1; AL+hErFzKkkHRuPw+NCM0cfDigJJk0rDK1BPRdYZiX1tDTxWTgf9MLHS4ZgiX6Vo914k3gd+vP73zqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX9myQTIBRqiYagTaJJSzL3UXtV/IXxXfk+uqgzvV7omGAagSd
	AfUlH7MgL5Fw/GJ9ecp61cVTQs6fqY0+sl/LONal2LHbQRe3/Z2bitFf+IE6ZTMlyg==
X-Gm-Gg: AZFdTZcHJGTFNYhXAZjOcNzwBfaHuNC+Rd+EAHBpSewwttX1SwWIPrjq0QumYTO99HP
	IR8IoG9S+WOcxn9dtH7i2ZjZgj15UhxpsFEAXyB5Aq2zFrIzKpKIDhDJLxQaclrP+0epUTm7Ka8
	MWiP3VBJt1fDq3qwl8AmstnzGYwj5Zbp3pp2ywKK5iE9tYk+y0K/A9yrS4OyDKoP/opDTbHRZfx
	qbxzYZ9AlxgZpCvY6irlg4TFP0glfBEqpqGkUVfVMphvxz2Uao1aNY3LoJAMCxXxfkZJa9ln827
	hDZzynhItMAh6FJ2TVXqZZ5Pf4JfAPV/D5WUDySUVQNn5/AU73DCVCPDmlgCUdx7pFCMeNK8LL3
	eBPgbEzL0GFtBV//n9QZ6btTTmnZEl0/FXGnNgt2nhOND9Qwh54thUq4C4KB448eAJStvCG8Q/9
	x6SQPXqKj4WRuUXN0Esu9//al9RSxSE+SwdXmYCIh/OJ3ylzUOb+2z5XQ7Oig/EYv4orYUOLEkv
	z5mAGj2hNt9PugCUC2gl3tudnw0fkY/LhlOLn3R1LlIKwd/jO6bTPGjA5sK+uBuio2l3McCSAEG
	kEyqKZOPTLPNrL4rc9Moox0Pt547f/ivtTWoTF+Vt1FcLz2bQpCC0sDqBFvPyL4BrCA2beLfXuo
	LUR9lEFWA5Z4WnRbcad56mGW20OsHLd3v9BA=
X-Received: by 2002:a17:902:d4c1:b0:2eb:188a:1c06 with SMTP id d9443c01a7336-2f503029c72mr238395ad.9.1797275928905;
        Mon, 14 Dec 2026 11:18:48 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm4279938b3a.8.2026.12.14.11.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:47 -0800 (PST)
Date: Mon, 14 Dec 2026 11:18:44 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Mina Almasry <almasrymina@google.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261214191255.GA3228929.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
 <20261214103711.64a2227b@shazbot.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214103711.64a2227b@shazbot.org>

On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
> 
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> > 
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=false install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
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
> > such as arm64 without hardware DBM, passing write=true also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clears
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> > 
> > This bug was found by code inspection while auditing huge_fault handlers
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
> > - Clarified commit message impact for arm64 without hardware DBM (avoids
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> > 
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> >  				   unsigned long pfn,
> >  				   unsigned int order)
> >  {
> > +	bool write = vmf->flags & FAULT_FLAG_WRITE;
> > +
> >  	lockdep_assert_held_read(&vdev->memory_lock);
> >  
> >  	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> >  		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >  
> >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
> > -		return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +		return vmf_insert_pfn_pmd(vmf, pfn, write);
> >  
> >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
> > -		return vmf_insert_pfn_pud(vmf, pfn, false);
> > +		return vmf_insert_pfn_pud(vmf, pfn, write);
> >  
> >  	return VM_FAULT_FALLBACK;
> >  }
> 
> Seems we're all happy with the actual fix, while the selftest still has
> some refinement.  Given we're at the end of the dev cycle, I'm inclined
> to split the fix here and apply it for v7.5.
> 
> Any objection?
> 
> Can I trust we won't abandon the selftest if the fix gets merged?

My feedback in selftest patches was related to small nits and they can
come in a separate cleanup series also down the line, I will recommend
to have the selftests be merged with the change.

If needed, you can add my Reviewed-by in those two test patches. They
look good to me.

> Thanks,
> 
> Alex
