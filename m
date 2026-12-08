Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765092;
	b=Iewwqr8WI67rcAvuwEkrnZkFa6iGR1fEqKDiCLYHVijjLIYyeewxtjTYCvalohwYGOtY
	 RTOb3uVTZkB6gl/DexuJsZlvZ96/qI+Lb21ZK55Sgyavf2Yzl/aVpYJ0Lrx2ptV4gW2+2
	 vV/uJHxpgNV8MI1DwItabxpZONr5Jqs1DjHubP2oYzY226GuI7xxo7WDV3x1lty/bj0RY
	 iP74OS1BrY3gzoEL3+OKqisDz4ma57T2Upa9Jb4vfCC30k3/57Ufy0UjRnnSDz4ZTo4dO
	 ht4CcCIAYDkyc2uezgp9WoWCivtaDIYdpM4AvXfKEvngz3ExQd91d11+ecHzznIh5yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
	b=vaQ3pJZXGt9jaS19tCPAIVgaSJpIAsFkGIMGKqHIob1Ihy4HlotpVs+togl8CKnbmU+K
	 oxh0t722qGZfoY9bT8+aAg8Vtt1fncPj9lxf8RDiFsBPFhsWfk1FixaOgXOiwdtieclg2
	 4lsslA9+8TVsFzFqVK4yor8v7UVco//mcOW0QIPo1bBTTxCAn9NkqaHlbo5XQkYEuS7Ky
	 rRIblNy1BXn+vbZPVjaCjT5Oz9vcfkiofAkklt6dLM+IbkA4prQbvS5CrlATfYj++Mnzj
	 fWsdlwAt5PjURixsqi55kueihD474xi2uULYvfKqtxP1VTp8Z6ZaG2YZ+UvZRz11mGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mV/58O4n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45381606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45381606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mV/58O4n
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52640e8b95so32782766b.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765090; cv=none;
        d=google.com; s=arc-20260327;
        b=FdCr3M+k1lu8yHXxfmi1sPcEk6xG5QKWBpVEgi32Ti4d6eEDvt1aNWzRFUJyUL9tzL
         27wOz+JqvhuEV18h3NdgQaFdeNx8Sio32JnprKEfhLDJSM8MYXWVJbQ3dFv5QyabCpuD
         IcKNm1eHm6x1wToVutw9jviy0/Gdi4Jjl4db9Uw5xvpMa7MOqjlCftyTFEsVYvkEKhTh
         CK7APwpB5Z1m5G331K62ffdrUVfXq+dPO2Nq+Y3qRvr7vh2VWx4Sw6CtfnpqwszwzC+z
         H32HYO2eM5xXE5C48AXZYZA+FGM83lVAiTeSyRiZZrFp1jUBb1FulKKTiHu/saRG1ahL
         0I1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        fh=c7A0EI+Y7IEB082XHVtKLdpOCDjip/NO+6Lvzqt38pE=;
        b=a6XtsSfbBL0dxz5BUusmlkTc7vBeVWEwslvQTBi3yg5iSqmkNxp5DPINb2bnZ9R6f8
         Gw49m/uYVECb0lJAuFFdVFOEG5/e9oNGaH8gGfn2XQ2tXGvU1uD/H9eG1TxLfH6aSudL
         sOT2/L85JCyAKQOyGQhW5+lX68elqvdRt9/3ODkz/9Ggy1OeCTneg5V6wNkrs/if9G7w
         ADJDTS3wq65WnvbKivccEF31lZQHpaPgcQPXxQdPG0GiL02L1U8HCqlr+1PC3mUYKGZw
         NvNd4pM3FV8E414TUTdt/HZ+LynogsooCXHAMiBw6jnOUQTYEApvgIIV+cYGsjxBA+/V
         +FaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765090; x=1797369890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=mV/58O4npZvxv1CXqrqOT/Yuc2Px6nZfCjCxZIdbVvasfkK+s1FvKnoGJ0oMRkvA9p
         /jdb9oklvcIf/yHoYQEhnldVpUbUnRDqnliaEZq0GpHuzZZM76rz7eT2IRt+JoPs+/ty
         /DsJC0L280VijmwajRvN5nUm9ccE0pTOdTnG3VvhxpGP7YHWTfrkLPWo8I8Cz6LgPbnb
         N3ol6CBZEAChMjJV8ahQVSRlZ/VcQqgRAC2wMZJiE6Mz2myWNviaUeJ6qu3R632jLTJW
         Van/JNYJudemcMVfJ2qrQ9YkBCjE1qJEU7czrUGbeaNO82O1ycdjHS/ZTWKTrEJ/7mG2
         yKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765090; x=1797369890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=gTb7Z9Ul33piwVXy2ucN3jHdkurXpAb9xiwDyraNDtqYC9bp8z3Lm6cLJQnoYXqziO
         X8O8Q2VQJ5SZpAjKPtJZOJeALXwRNjVq9U8n13lymBqxwYguv0wV7I1meeN6gIECGd0T
         pPfjD6H6pgg/8eE+n/UJSdCFrrvu0vk1DC1CQapjxa3GRbMbNqdQMQl2bjwFBFYGBIco
         J5MkSlTiFFQd5taXN5PG/neCxkB9FYWacuyfWF9ca4QdWRub2j5J9lHt79ENLUoxjHee
         4jKaTnhipdsx6cD4TgvU+i9FEWcs2Dmv2Mj+ksHOywWckMHaogu1Y6y7rkVu9EoYZqfg
         RoMg==
X-Forwarded-Encrypted: i=1; AL+hErHFp60VEpnd9FVogZA0IzPdKAjTL0yrenygh449O9FMqiOBk3GDF7+OHkuQf4bUGVtCtq81LfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ckfljuJSlTmxzjjwgdjnJRGLCws0PzzR1E22I++9v+F+QBc8a
	JTbD35iHDqijxip6xpRh7nsTa9fpIjhXS1e0YuWQnq0F0IRE6PGxTmtLOR+NI9hBxxH/ZoymCDc
	OpLohvjE0bZCjJBVJv4sGkV9+qkxVKXkr8LNDH5IB
X-Gm-Gg: AZFdTZf9lfdy+u/DIgs8b7t6qCHggqShzWj3y3gf/nQqf3vipz1KovHJGusjbmTJp81
	clJsib442a5vTEnziVYPECtXG82ziN00GPmox/YHPaheHH8tmVMTjc8/Q6Tomqspn4teg7uQrIR
	YAR5+CckAo2ZUWxMl44eQ9tZB3W1OlCTGC2n9mHgBjqI+81gYpCTuUJmV4vbczuaFVkBfxexltF
	Ai9E6SdJsf/7AX70Sa9cV4rlkS3YqQ7E+VzIGXSIRhTKd2/TsGiNMT0yLlCqz/sij5l/9/12Crf
	FaV5quO/sBavaXdCigP+lWBY/svbRY8tvOOmHjoJ5mhV8hM5zPxe3BiqPf4pSmScTNVH+MNlab2
	LVgslnPQhi+eu2FiR2kZ5GS5PhAdOFVf93QnQ/8X3HsDnVc1/oJmKXnMWf6+4YgiivGe9liUOLE
	b95NDh5rmo3ePymTDhTY5Bhg4dqhIAwB4UH2UQMI1tz85zTW4NjP76LPyUNOVF5S+rcwNGGieMr
	3IFDLG3vP7e/rfp4/gU6LLXBKwnKkuVVmBD6TNiCJ6JdX0UlwpuBz8=
X-Received: by 2002:a17:906:f209:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c55961bc2c9mr50171666b.25.1796765089320; Tue, 08 Dec 2026
 13:24:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102230445.3993629-1-almasrymina@google.com> <20261102230445.3993629-2-almasrymina@google.com>
In-Reply-To: <20261102230445.3993629-2-almasrymina@google.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 16:24:11 -0500
X-Gm-Features: Aa3M54p5E0hOfDb-HDMW5r35CiLfuLIF-ueHHfhRHXL6o7GTysS-0Nzt6DwWulA
Message-ID: <CADrL8HV6QRTzGfQTC-CPU1z5690mcLSaV2Fz0Rhgbk0ODW9uyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Mina Almasry <almasrymina@google.com>
Cc: Peter Xu <peterx@redhat.com>, Alex Williamson <alex@shazbot.org>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	Kevin Tian <kevin.tian@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Vipin Sharma <vipinsh@google.com>, Alex Mastro <amastro@fb.com>, 
	stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 6:05=E2=80=AFPM Mina Almasry <almasrymina@google.com=
> wrote:
>
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead o=
f
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
>
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=3Dfalse install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
>
> In practice, vma->vm_page_prot is read-only on a writable MAP_SHARED BAR
> mapping in two situations:
>
> 1. Userspace soft-dirty tracking (CONFIG_MEM_SOFT_DIRTY) when a process
>    such as CRIU (during pre-dump/checkpoint), a VMM live-migration loop,
>    a memory profiler, or an unprivileged process holding a VFIO device
>    fd writes "4" (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That
>    clears VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
>    vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
>    subsequent huge faults.
>
> 2. Architectures where shared writable mappings start read-only for
>    software dirty tracking, such as arm64 without hardware DBM
>    (CONFIG_ARM64_HW_AFDBM off or FEAT_HAFDBS absent), where _PAGE_SHARED
>    sets PTE_RDONLY | PTE_WRITE and pgprot_noncached() preserves
>    PTE_RDONLY on MT_DEVICE_nGnRnE mappings until pmd_mkdirty() clears
>    it on a write fault.
>
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a 2 MiB-aligned BAR mapping
> after writing "4" to /proc/self/clear_refs.
>
> Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> dirty and writable.
>
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: David Matlack <dmatlack@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Hey Mina, looking forward to a respin of this series. :)

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
