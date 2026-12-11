Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015653;
	b=fFtncvWIaOJr9XMgkocllch2LVjFwbWc4GaKZSdIRstXXJFaAX7Z/QgGvurKIqxe8Awy
	 OhYrxytKJtcuy86oySFesA61FPaoSdEAFZL/KUSQRBUUlDvH7ULuxDx0z7sWp1zktio0N
	 mph8W3I1Mpxla3XWdj5Wnkir4iYP61DnUBbBXELn2+DFs9NTnA8/KL3iQH57QZSlC3iPh
	 j/QWuvnRTZHlSpS0CDm0f/WwrgaS3BGb0O8TwUYyJ5xk11baCCvNVvi7bPXIL/5RmM9YS
	 1K+4Rt1bP5xLHOaq8bluawqGc7i52iNhy3MynWkN3SKdMV20O9S/gCCxDUz/XT0JMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
	b=FIoraYJjt8SMk8xIDP2vRwic8L5RkNPQad4b3ifm3x8wkStuCtDIF0QOEgho5uX7FQkW
	 tuf6J4TNNZrstRN6Wu0gmO+Pf4C8Hkjx9Hc3q5TfGxqLpEdFb+xXgVSQdfwSgk2YavVJz
	 XJ74MJWxSvp7glUK9qsgnmJrNxCBEyZEk91v968LcRYh/XZ77UtzRyfk4ynPwQNQb68ri
	 M5tLVgeAW2QtOy3ZyRgvdKDvaBiEZv+TLIrPBDgg2Fvl7Z2JtLdcd6Due0GL6PVRvSd/Y
	 +CvY11H4toWsqT0J9Qhnkc2gppB9Mw9g1zTeJ1uAsI3eLec4RVAvk1B39wnA4AfFbRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aiXR3ANw;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F979606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F979606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aiXR3ANw
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so2603839c88.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015651; x=1797620451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
        b=aiXR3ANwW1Sd8g6wSn6Ota8+wxPyKFrKTJd9WONQhuHal6GEJdvX/JLmAnp/l6Krhj
         LVacWIsKiK9P1ooEU0+XLDv5w1PSLDJ/xz+7JZf9OIRppHO18c1GP8P6+Ro6Mit9YAhc
         TghpSRLFaVjuCDkTqR/lbC9ybdaiKgZQOpIHds4b3jf8NyG9VPFmj6C1gdLUW0q1ghNR
         KzaqYc0ZHaLpl9DcQHFMMjpVEklVVjmD43Snej4wZMB/BJL8RZkuQbsYO083BOwo9UPy
         4qn2G+StKAGHcDk5It/sedwJZbILosxQM+lXXC8ZTKrDQdsgO9Nimm7c6LIrspS+vUla
         tihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015651; x=1797620451;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HFfDKWnuLWWPJHntu1/gRwhtrx23On2fZ8v+YzNg2yY=;
        b=LoBEadBb9qmFru/1kglWD2GJaH11g39fyJ1tbFWPI+1VW4ddygXoUhIPYIXpnCgNbw
         qNrQf7+e9s0uCBHr64usDg/uoHYCrqMGMVwcD2wx85fUbvdjIw+2LWSUltbWYRQSXfNd
         OkJD9Eh1NcOda5L2cLR2jjxfWgtAhv63s2PJBjlgfSncNCn1bgu43exZbLspmEJTNVV8
         olyIohxMuSJnN6dC1AGcVx0c5EQnTAqkIl2rEunY0d57Kul6Q1EC0mMtOOYTO310QBbe
         NxJYsD5jtUL4oPbt1Z25R/TethlXkR/QVmcB85ui8CYlC2mO2GJKWDd7MIuDN4IrQil+
         dhRg==
X-Forwarded-Encrypted: i=1; AL+hErEaYeNA87sDKFhPcfJ0njXs2PUYqVVncA3M0RUDJ2F6AmvMrAON/gHj+ceJ/U8Q48zDukJ4Xrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FZ/c9sSJRP0qENmDFRiLG9SrQYiAj36D2vYr2pJHPm41mudva
	++LVK+b4Ru1mmVRPbHGV3I+j2aZt4yMMVFN01vbyKaIitnZadQtDMWunSfYcnPXrRBJAgdkeC4Y
	DeNlDU7t1Fpns8tQrtUMeiNYAsw==
X-Received: from dlgt4-n2.prod.google.com ([2002:a05:701a:cbc4:20b0:1b5:55a9:d18a])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc18:10b0:1b6:1a15:ad69 with SMTP id a92af1059eb24-1b61a15b253mr1387043c88.9.1797015651089;
 Fri, 11 Dec 2026 11:00:51 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:47 +0000
In-Reply-To: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190049.1029532-2-almasrymina@google.com>
Subject: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"

vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).

On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
this bug because vma->vm_page_prot already has _PAGE_RW set. However,
when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
with write=false install a read-only huge entry without calling
pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
vma->vm_ops->huge_fault() to upgrade the entry in place. Because
vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
and host CPU soft lockup on the next userspace or KVM guest MMIO store.

In practice, this livelock is triggered with userspace soft-dirty
tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
an unprivileged process holding a VFIO device fd writes "4"
(CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
subsequent huge faults. On architectures with software dirty tracking
such as arm64 without hardware DBM, passing write=true also avoids an
extra minor fault on initial write insertion (since pmd_mkdirty() clears
PTE_RDONLY immediately rather than waiting for a second fault through
huge_pmd_set_accessed()).

This bug was found by code inspection while auditing huge_fault handlers
and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.

Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
dirty and writable.

Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
Cc: stable@vger.kernel.org
Cc: Ankit Agrawal <ankita@nvidia.com>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: David Matlack <dmatlack@google.com>
Reviewed-by: James Houghton <jthoughton@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v3 -> v4:
- Rebased onto vfio/next (no code changes).
- Clarified commit message impact for arm64 without hardware DBM (avoids
  an extra minor fault rather than livelocking).
- Collected Reviewed-by from James Houghton.

---
 drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
index 511dcb49d2f6..98b9d1f84536 100644
--- a/drivers/vfio/pci/vfio_pci_core.c
+++ b/drivers/vfio/pci/vfio_pci_core.c
@@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
 				   unsigned long pfn,
 				   unsigned int order)
 {
+	bool write = vmf->flags & FAULT_FLAG_WRITE;
+
 	lockdep_assert_held_read(&vdev->memory_lock);
 
 	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
@@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
 		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
 
 	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
-		return vmf_insert_pfn_pmd(vmf, pfn, false);
+		return vmf_insert_pfn_pmd(vmf, pfn, write);
 
 	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
-		return vmf_insert_pfn_pud(vmf, pfn, false);
+		return vmf_insert_pfn_pud(vmf, pfn, write);
 
 	return VM_FAULT_FALLBACK;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

