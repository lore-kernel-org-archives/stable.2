Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268603;
	b=RXB9glbksiZyNrwWx6mXgSDshHH3626ML4xS2tG+whwt7S225dgYV0d5D+jwS2qPNcH1
	 4rF9okxZvK+WD1TmJAF/nDKQbJB8wDYKBg1tzwdiHpz4eaJeRCwkDqmBDEtb3Td88+Fu1
	 3SwDDKXG5YnadphJIgwdIzPXD8xhYNvA5Vy73vi7Gw2F51Q4cWu/OJxnRtjSw9PfQQV8b
	 YcGQ0sa/cRUygH9RF94DLR0/Scae9Diy54M1mvip08miFhOe9hnMIul+COvQJVi4DW0p7
	 /g1i/nJbNsToHbin6iaHD5m2Ghv8GgwNY2kItoACTXZ7VvZXWu9Zwg9j8V4cZ1zq/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268603;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=gi+Pqdt9tydS6je+L60CKFildue8q9DibvBr+svEzIag+5xEd98HBXVSTbfh30PCci7w
	 MnM9qr7JaA+LWPZWvMTYQBjNxjeRq8h5Z55i82XNdQLQR31KIDhxGjCu98zxBAz1kHfdR
	 DSWdGEeNWcpC1tf7E8JceP8T1BIOL1sNyYbQwahTYi8QrbKZqsv6mYPrYsdiJwlF2mA+u
	 8G6XbIo7j11Q6O8QgzR0p2S+5wek/DPWbQG265QiYjtY3Bew9obnGr9cig+SoN+jw28J/
	 gY7BhlEDXBQGgW78WevlpoYApbfyg5I3uiwHeHz2Omg6qL2UlWzihz4Mm+jD+nk1n7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RC+Z718G;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85322606A334
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85322606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RC+Z718G;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=RC+Z718G9BGFCWwvXTwEu6PHR1sgGHukylPEGYdvhrLqrq5jjDJ7KOHK1ImtlU3inuN5Ts
	wVirC2r85vnIof/cg45Tq0VmE73Waq65GTYUJtJBGiFc2Zi+Y5CU0Z9tjpHpZnkb82HUg8
	+6DMThAD+JRo+WzeJxZfVrw8azfAFIk=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-dyapRmU0MPqvt23VO-iWRg-1; Mon, 14 Dec 2026 17:16:37 +0000
X-MC-Unique: dyapRmU0MPqvt23VO-iWRg-1
X-Mimecast-MFC-AGG-ID: dyapRmU0MPqvt23VO-iWRg_1797268596
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso193246eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268596; x=1797873396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=rijG5YSjivtcKxIHtn4wJBQXedUCapz0cakjfM+IgP7EdgkmNd+e5q/9PRNJmtGbfw
         jMzKSgi/MizmZjpsIovhOH1hwM7xi6HTcMb9YJqG+3Luwq8VvPrfEWQ35b7hLDlCnO2y
         bjVuZneY0qZ3vPT1bIFbxRnheQ29p153qeH03AX3KV5X78Mf9KYHbYugHYYdK1R4xH3q
         Ot2+9//+ghBzzASxZfyILvTLWjaNZpFYggwAaEsIWMFDCWDN/P+f5I5zUd/J++2F85ct
         kn2q+japT3CxuhXitjHhCCRmq6s6FiO8BMzJevmv2ecwdmdInhI/WKK2H7/6WW9ioW1V
         XGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268596; x=1797873396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=1Deg0/yf1V1hNul9RO7AvlTwYutYpnLjeTBu/YKqY6M2+wfWXlPK719SpcF7wGsNZV
         LmB9+sOSr1vK/KxvOaqojguVJnVsCgbLAXi/DPKpIVgHDFE4Rw+h2M1tSud75DF4yUtT
         6t83OhiURSoYbXN31xHZoyC5fjhojtKA14IEFGoQ+FwnrzghgbahIL3dOpssDQrtmVQl
         Ud02dxucF0Q1mjndLQgFLSlkwgMMUR2HueDogAMv7LIDNlt43/eSf724neMT/fBJqWmB
         1YAbjeE3n1wNoYf+0lOhXjigkkAGkd3A720Wx1NQRsEfzzpt8Ybmr04rhYUvDOd6RuUs
         sgZQ==
X-Forwarded-Encrypted: i=1; AL+hErGnMcmk7seFV9CDWLlyoe57xJ8ercA8IkZ3AYmo2IzZ4nruIAQFJJpHw9Sn5Z3EvC+qjJ00WFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNxiQgBOdWaHBD6YfV7C9MFMQyuybfknlv+lIjHhncH33YjNhk
	IXlqx/kJwT2XPn0Fovo/+dZ/HLvOzmsKSQ7o1NN2Rm3q2iBlKTm9jfQL1GZY/5eSjYjCaRZv3pZ
	7uJFfmut/2YfGa2w03UeKkyzxPJR8l0ZE4pE4Y7rlloywec9T63+Df53c4A==
X-Gm-Gg: AZFdTZeWtf3S2fRSEkVWUvmy2XqQqHGmfm4yFBAx9NskeZkBEDMEPcZSjphoZugIhT1
	Vn0KnOKiSr77YugwH5COoIxl/ZUtk46jjz7EMBeWTIxDfV5fP/9yDCqJUQneq1FCXnQA5GGseAS
	A9wd2IyIR+XOKUB6+QeWP3ECa6mJI7Rhnf9MWaQPZxfqYDJxJvLnQ+5yzymrtpaQU219eO7l1S4
	ApZ2uF12c0cYjVVVzfCCv5liS/Y46YE/pjyY2Y+b33yY3VaKKyURqHzLQWKtt7T9HsPNhPnx14B
	HVRq8jVOOktSuaVRSj4bYtJ7it1oFMzStrX0Q5Z6ijzwjdy/A+34L14gCq8M5P34NSW4sPvw57P
	6ZnISqd6ebLWVC9dc+WlmILXvFICZ/ariuUCKFdg71TcD
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031581eec.0.1797268595767;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031545eec.0.1797268595046;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm27554005eec.2.2026.12.14.09.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:16:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:16:32 -0500
From: Peter Xu <peterx@redhat.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>,
	James Houghton <jthoughton@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org,
	Ankit Agrawal <ankita@nvidia.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <ayAkcHX6GzG3hU2a@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211190049.1029532-2-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:47PM +0000, Mina Almasry wrote:
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> 
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=false install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> 
> In practice, this livelock is triggered with userspace soft-dirty
> tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> an unprivileged process holding a VFIO device fd writes "4"
> (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> subsequent huge faults. On architectures with software dirty tracking
> such as arm64 without hardware DBM, passing write=true also avoids an
> extra minor fault on initial write insertion (since pmd_mkdirty() clears
> PTE_RDONLY immediately rather than waiting for a second fault through
> huge_pmd_set_accessed()).
> 
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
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
> Reviewed-by: James Houghton <jthoughton@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu
