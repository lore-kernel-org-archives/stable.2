Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316375;
	b=jZ0tV9Ji+0VVeKNMO8psfi34ThiaEMA4+/JJIdKDlaJVtgFWwnTaHKK1o8h+rzFpFU9O
	 k3CnsY7+y9CYm7PHm6j6TBP+h1483dLD55BWXxYDPYmj2wWqavhU2xrauDI+a/luShI5Y
	 ZOCOrvn1VFvwGAfQE+lwC1VtAtsH0eeY5l3GNNCsxXlDka49MhX1LJNDujKrOPl5meKeE
	 wM7xsa/0Oh7w2hjn4OGORBXtcws6qzPbgbxLUcLc6+O/DPNawcncqM/TdMj/ThQUrIt64
	 kcs39DyoQUUZsNeyYzLjPXMo01juxQa88QAieGN5wG1NWoP5JLdZRO2TVGM6fSAtUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
	b=0DlE9YHan0vEqC4rtmLKyITeKVIhiLX3mJsGm4zqt/9L0DTMNzytDYvLrFcS4ZqhbuRk
	 kdQncFoI/eRQX5njgXOmf9bMwah+tBfbDifdK5EMAqk8h7ZsxnxmO0BUxeoFUSkWa73qs
	 JW2NrcWzD1SZkXfFdAfj9ffp56+4GfQ4csY95iRfh1SGw/oQkIGXsplC9tOl7dLCBI7NO
	 9+YFn/v780+xHNX2gccG7lyMQb8wXpSbEMe0F78//pHTR8nBfpkUy1k9v9taGnujZgRNA
	 s5sm5Xb7yvYu6JfMggYy1ZA3rBrS2xsawOa82YIimAf2XFlNIVpwgqhCFZWeG4gq1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N+vEuxc;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B918606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B918606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N+vEuxc
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d6bd67045so204344b3a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316375; x=1797921175; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
        b=0N+vEuxcdxgc1nW+5UMuXjH3fZ10cBC16wCHSxYlGrBhAFe+9PuvCagWuEGg9jxvAE
         VG/+ti3IxCZxfkLRxwnhjU9SfwhwFtha5jR5HD/D6/5XSUXEY9Eu0Rkq3XtMtHtB7ZxO
         xP54MFv+Vbc8Obx8mU1m6fGYS2kbMQWUueQ3InR9mMlTuLtsc/fgWeKov3KKtUSzg5Yr
         Tvpsy0hVQuUVixHUagz+Jbp1+NM5No5+wySmayX3v4i1Z7eIBj0/azFyp6MSlfHQ3VNb
         WpEqnZ4tDsw6LnS5SQyamPHX36gRzB6MSl+LMKBrW/42Ii4QZQg5wg8K8qymbCw9USxU
         +m9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316375; x=1797921175;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foYJGsFlFtLRw7JWOqBQsDvF9DiAJhJO/GevubUwqa4=;
        b=hr4A+Gip7at81Rr6AUXLlKon9w4Lo7c1uYRop5ZnEwiEY2FDXhpegmCm1dRLoyJGw6
         TPj/cf7fRHFOhOIT/QXxHbZxkILvfpT7f3ywqzKmdKl5IdwXsCoSOPYiWK5aNHVlL9UP
         w9v0nCkdcthTxWoIt1AJDcI36zXo0HnhSTnMW3PLqEnhIZHxFp8hhkEnmDDzgp6jtUsF
         DTQVnKYJrbtz8Ky2kTzrgFcfIbzEPmKDzHEjC63i2J4M7uf7A78DrLkH60lqFwVs3yne
         QcbHrJLM/d8zxcaoGLdZM2PqZq4V9Z+SbQxsOnZK9rweLgZbwD1vIgzajksmN3woUU0B
         0xAA==
X-Forwarded-Encrypted: i=1; AL+hErHPciaDgrZieTOvVXtZvFFRhA8HCZE1HX2Ac0j/3zGAlUY17nOg4/63bQU8imhPv3P3klDxuAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpL7Txhq0DtBSX01qMowKqGcX6ph6At2u6nubgB2X137TyQFVq
	rgbWKxzUPPubhtNOcCStfC1KZyS1myNzcZSRKmcw8DYW9FzvFTSMiDpCNzl9E3r3
X-Gm-Gg: AZFdTZe4/kJrIUXgTD4AZSHQEYwyOW0IORhYdOTZK3UmSEP5eBTCZa1FIM1mH7PJ7zU
	WCnUPuemvfVxILRnUDHsvpPS0buc3EyhTgeAQy9dD8tiVkxlSKTsPPMWeWeNc71DFipyJ8yocMs
	yWNH5K9G5DE6BgGiKgSCgR1un84DtzzPinjIqV9lWDFRC/PgSmGWGVZM3hQj6ShXfIY/rCG6qTn
	VFN2C08gNl92v9Tcp5j1vWB6+pQaxpBhYYUuaGEGnorGF+oG1Xvk4fXPyuiAdQCp6jHmKJtiqXq
	fdwTCpsoHQmK1CjQdvDzmTqMQuWc8Wss7sslYUTnrMbEoDUhvP4j38fcrV494uCxLCO5eyiMqTy
	LuCQ5ylovfbTx65Y9CITM5pHDdJLz2tSei6GHlTevzAk5PLPkSXJwRYI+leoLk1ZfEC0q1ZJwi5
	Wn58wS+Y/hjxPEWY0hIBkMm8igC5FTLeuCZqxEPNlLgBilbwbBp+d8ytHVDyBiFmoYg5Ir7iaqo
	lIx5dGgOy+C7u9j4KX+gSQKBjTuKEpu+CSAaXUqOlZs8bpJNazMt0bp45HdYVg9D85YrXzTpIKF
	uqpTcCtStD6/IwqTPqEpvAdp/ylRiDoY6q80ORZW8pO21GTW
X-Received: by 2002:a05:6a00:140a:b0:8df:49d8:9c9 with SMTP id d2e1a72fcca58-8ef3d340889mr836195b3a.31.1797316374550;
        Mon, 14 Dec 2026 22:32:54 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm832703b3a.42.2026.12.14.22.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:32:53 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Andrew Morton <akpm@linux-foundation.org>, Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, Muchun Song <muchun.song@linux.dev>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
In-Reply-To: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:09:32 +0530
Message-ID: <mrq8tr0b.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Andrew Morton <akpm@linux-foundation.org> writes:

> On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
> failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
> vmemmap allocation fail, and kept failing after the fsdax namespace was
> destroyed:
>
>   WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470
>
> If the PMD_SIZE allocation for a vmemmap block fails,
> radix__vmemmap_populate() falls back to base pages, starting from the
> PMD-aligned address rather than start.  That maps vmemmap pages outside
> the requested range.  A later hotplug overlapping that PMD finds PTEs
> already present and hits the WARN.  The device DAX namespace then fails to
> probe.  Skip addresses below start in the base page loop.
>
> The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
> population", which makes the left-over entries fatal.
>
> Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: Donet Tom <donettom@linux.ibm.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Nicholas Piggin <npiggin@gmail.com>
> Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
> Cc: <stable@vger.kernel.org>
>
>  arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
>  1 file changed, 9 insertions(+)
>
> --- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
> +++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
> @@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
>  	pmd_t *pmd;
>  	pte_t *pte;
>  	unsigned long pfn = page_to_pfn((struct page *)start);
> +	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
>  
>  	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
>  		return vmemmap_populate_hugepages(start, end, node, NULL);
> @@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
>  		}
>  base_mapping:
>  		/*
> +		 * Base pages below the requested range would map the
> +		 * vmemmap of other sections and would never be freed.
> +		 */
> +		if (addr < base_start) {
> +			next = base_start;
> +			continue;
> +		}

Agreed with Sashiko review comment that, if we continue from here then
this can cause a bug on older kernels like v7.3. If next time the allocation
succeeds in vmemmap_alloc_block_buf(PMD_SIZE,...), then
vmemmap_set_pmd() can hit a
bug due to:
  	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));

Instead, I think we should do the following:

 base_mapping:
+               /*
+                * Base pages below the requested range would map the
+                * vmemmap of other sections and would never be freed,
+                * so start at the requested range.
+                */
+               if (addr < base_start)
+                       addr = base_start;
+

Sorry, I missed it earlier since I was focussing on non alloc failure
path and also on upstream vmemmap_set_pmd() is removed. However Sashiko
noticed that this could hit a bug on the older kernels, where we still
have that aligned check.

> +		/*
>  		 * Not able allocate higher order memory to back memmap
>  		 * or we found a pointer to pte page. Allocate base page
>  		 * size vmemmap
> _

-ritesh
