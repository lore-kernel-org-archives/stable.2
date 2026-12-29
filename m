Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798505471;
	b=dvcYO+gbD4Da4u5rhto1ZKlDgkhB2NdNir1zlR5kYw8NcP3sTGB4ST5t3uNxPxswDQGE
	 FSdRJTjydCmiDLU4C1b4QRiS7s+uAb4oHkbsWXl7OB7OqBKyWSwZPZbH9t6iPdg7o8u4e
	 w3ax3RJu6D4UalKMRVE4jifgKSWTWaZYZyPjB7fqdn7/NN5HC6PbuQZCkQBtvtmeMyGiv
	 zL72B8TF1S+8xBU2o5DVpHQZKz+IAyd/0wjmeOzEWLdgSquIMezvbxKeApwLOHDubXnn/
	 x1uFRc60jUViz3MJCu2olbfwbTaZHKmBDVlSngRz8ViWxPFsBAvbeyVKO70QCAJQtsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
	b=Dn1pU7sUKVbpM0yZpIe1L0hSnPYgOF5ZFRppTIB0Eju8AouTEcqn/2LSj6webJIuZbUy
	 fKpbft2cPc8GE+T6ohnNSakvuTB7+YWEc41YK3W/HcGb0Y3DohIfVnOGLONAx4Z9OY9y2
	 aWjUBONz6f3MpnZBOXRbdSXDClO2IhDmtRGfWs6lviyMaYNpwsSDdpljA/JpGy/27FmQR
	 zxaIfQgFspkBvjpHunAgEVvO6ijgDGk+sDM/DVV1Ni2UiVJgdUf6NoLGBdSgzuu1sVgeS
	 XTQOKP7YpOgYxY99X+/HCS/xlaETtj5eOnP+RDe71O9Xf3nLK7tH60H41aIyb1kbSkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHu7qrEd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40703606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40703606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RHu7qrEd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f16b711e33so904116f8f.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:51:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505470; cv=none;
        d=google.com; s=arc-20260327;
        b=J/L5BoJ0j0gMYGH/9MoeO4AowQZjbsSFGmMvYrhF+1xJ5+sR+gwmMtUtlp52Rd2SHi
         V/x/AFGGzYHqxaKf4F7nd9Nl6RZW83FEwuLGYaLJLVAILwRAffEwfYp75pZ8vdl2501/
         g9l0H8UoPC9wYYHp17mlo2ss44GvnvhzQkCB5+bV7E8F9aMFhZxgEYJSEqQOQ1iHwnt1
         /a/EAhuG6MkcR6G3ONdHF6/4lbjTWUxbOeHhN5zSKmSN0r7NDlm+Vhr73MAjAAW99tMZ
         fm2SIId2uKumRmbNOsUlns+pu9W4oarf4rP/APjyddQgMJzbHEvPoaUtgPFEuJYYVUMO
         miVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
        fh=pY1Okl/HQyNVgE46yKYoPeTEuRsle8pLr6MCAML3G2c=;
        b=Q6AjuOc9FccLD2SNl5vmo8yRkfHKotXdcdzu0njnyGUmOHJuLMDwnwIIpFuKyZnq/9
         9yZqhyAbFdutnNdopwW2DfVYajT1s5NXxoTOQTnchj3WYEFABX59/Yqt6mc8QmCF/CTP
         QuIN7bR/Rri98mG63+Yys15HfZ8V0MLhcFj6keYZ125YVIDI7cE2CIb3RRNNf8E1FHxR
         hoE30vPpazUiST0TiSZ49WCy4bt1Y6SjqTGMDosmSkf1KMp3e42bJrY4xy0x9xPQ5/do
         52RjyoR1jZpmqyn/D6P4Jb1opcARq3Bm45+4TmXBq0VvLNLvuwWb04Ysbxm11vh0tL35
         +d1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798505470; x=1799110270; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
        b=RHu7qrEdG5W3d6uEL0TwLYz+X5cs6Juv13McHZorxjxau/Cs7nKXcW+xfQQNQnWxwE
         ngWohZwxmSf/4KE4xlm83oijYel0/Cu3G/lQeBX4tSZ1JyH3CXSI0TqsKnhOZtWg9GN8
         5sJp2iKDz/LH2740K/ZpBfMktrAbKglML26VRXm/WuwslOQkX/sUwswjzDDDcxJF6V1v
         6kDpgc/pg2p+6yPgora9JovwtxrzmdmIsi8aHUpQKg9gRMeBWFybeLOzQsF8Q3ZlkGDs
         tRf3MD1bXSSv9zC22O5IKBvRJAC0nqoeG+ZS/O3DtTxLLBV0Xm1IDVH7hAf3n8m3VF24
         uUdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505470; x=1799110270;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
        b=zGVoLKQrA0bPUIUZA8CW+8XUi7hXjoXLUvsoe0vGWjCV93iAhjFIpjpC9oBBX1V4PF
         pqk866zR4WRqdq+G2ojddOzC3oxiRj5CstRFXH4r9thxuxyjBrlj5zU3PZdv0LamXTys
         BMoXNtMe3RXNmgmdAVcIagsBVV69VxJOLFN2+in2vtodwA1yygxHHaypS/ytpMuBxolx
         bW1+ti7IMPPgdXPiVOiuOcaYBmtNqLWZhXG5v0ajxBCrVjI35EWwxbxOFyzKsVkX7VQ3
         V1s4V5KAQK0TxduScH/4+JoZEW+hx33tTiEyOCbv1bFcAmlFKmnRtUKWICQmAboHRd4X
         GIaA==
X-Forwarded-Encrypted: i=1; AL+hErGlxzuJR2j0/KHVNIazs+i23RmZNV1Iew+NbmgWyPdqyYocZRIFAoaAvy3N2cfzGZXNLL9gVj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBdQfzJLpNmdRQq9dyhwnnZDh0O/TxCGQmHoOm4wjIJD9XIOdY
	ICVF64fN74GceVjFJ4Ef6Gly12n13P9QRe3XXpvjuyzf1MUUhNefPxyUwYVhLEcMaz1okpfRngq
	ALoH7ee/EeagBRSNY/3wCnFxqfO4BULg=
X-Gm-Gg: AZFdTZfF5juqcfj7+k9MRYtujMfVhz7V+pB8F6ev2BCxBI/eXxlwFlwkGdctPGrQmir
	WTBlGvKe/RX1MDgx+lEsD9NOSLBKOeQ9At3WGjWbDGIEJEsKA7sDNfj04nwfmsr0iFabLVyI3sm
	X0hnSzy91aIAlNY3DtFaiZ6tvi1yVVMIS1JcGowfUZagJ5AJu8bftdaIFx6mimx8IK+9JeimueU
	JtkO6CAyPZTh53E4hpYL+WNLRuwSrS2LYKd1grCHrwcm1066ixRs1gwplgb2HjJhJlPTZe+jaFW
	ysa+l5EYAfiN/6kAGPLpHKTj8F581Na1VgqeDGdJCoSu56dXYHYUOOly9QrB789+y3zhDC+xYLe
	7uFA2w32WNsqQZs9pOqwqg9XJMzErPTa8n1ebAFNBUA10LolabGyAAnWJYeK5wSSUHpx1JJADzl
	bL+7rrHqRriSo9Sc2a7dru/SSsQwvz9u6SDuXLcg==
X-Received: by 2002:a5d:64c3:0:b0:4f1:62d3:5d0c with SMTP id
 ffacd0b85a97d-4f162d38a29mr11229441f8f.1.1798505469461; Mon, 28 Dec 2026
 16:51:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com> <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
In-Reply-To: <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 01:50:58 +0100
X-Gm-Features: Aa3M54r2eNf-zH3M5GjUISw0KMmKaWgKgXmz6wztaMCodvmy89Px92bq-Jb-Myc
Message-ID: <CADpv5=39s-6Uz1pFEpCNmpnfg_+JQxs5-V7EyfGi2Fpwu_Uekw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
	David Airlie <airlied@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On 28/12/2026 09:43, Tvrtko Ursulin wrote:
> Can you a include the call traces of the two threads hitting the
> race?

Here is the KASAN report, trimmed. I'll add it to v2 as well.
amdgpu_cs_parser_bos() and amdgpu_cs_submit() are inlined into
amdgpu_cs_ioctl() in this build.

  BUG: KASAN: slab-use-after-free in hmm_vma_walk_pmd+0x17f0/0x1e80
  Read of size 8 at addr ffff88810ac69090 by task cs_bolist_race/160
  Call Trace:
   hmm_vma_walk_pmd
   walk_pgd_range
   __walk_page_range
   walk_page_range_mm_unsafe
   hmm_range_fault_locked
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]
   drm_ioctl_kernel
   drm_ioctl

  Allocated by task 160:
   __kvmalloc_node_noprof
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

  Freed by task 161:
   kfree
   amdgpu_hmm_range_free [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

Task 160 is in amdgpu_cs_parser_bos() and still filling its range. Task
161 is in amdgpu_cs_submit() and frees what it finds in e->range, but
task 160 has already put its own range there.

The NULL pointer dereference is in the loop that compares the pages,
after another thread has set e->range to NULL.

> Which fields would that be? You mean moving the local state from a
> shared object into each submit? That would be better in principle I
> think but without doing it I don't know how backportable it would be.

Yes, that's what I meant. The fields are range and user_invalidated.
Only range has to move into the parser, user_invalidated can become a
local variable once the comparison is done under the lock.

Each submit writes bo_va as well, but only with the root PD locked, so
bo_va can stay in the list.

> I assume the userptr checks cannot be moved a bit lower, until the dma
> reservation has locked all the objects due locking ordering issues?

Getting the pages can't move, because amdgpu_ttm_tt_get_user_pages()
takes the mmap_lock and that has to be taken before the dma-resv lock.
dma_resv_lockdep() has the same order.

Comparing the pages takes no locks, so the comparison can move down into
the second userptr loop, where all the BOs are already locked.

> The problem which I think predated a300c90f0090 was what it one
> userptr is on two bo lists. Then the userpage_invalidated check under
> the bo_list_mutex but *before* the dma-resv lock is/was also racy.

You're right. It's a separate, older bug, and the mutex doesn't help
because each list has its own. I could reproduce it with three
submissions of the same userptr BO:

- A gets the pages and sees that they differ from ttm->pages. The
  process replaces the pages before A has the dma-resv lock.
- B gets the new pages, stores them in ttm->pages and submits.
- C gets the new pages too, compares them with ttm->pages before taking
  the lock and sees no difference.

Then A gets the lock and writes its old pages to ttm->pages. C gets the
lock after A, still thinks that nothing changed, and its job runs with
the old pages. amdgpu_cs_submit() doesn't catch this because the range
of C is valid.

In my test the job of C read pages which the process had already freed.
I can send the test off-list.

> Maybe in the light of this it would make sense trying a proper/full
> fix to see how it would end up looking.

Yes, v2 does that in two patches, without the mutex. 1/2 keeps the range
of each submit in the parser, 2/2 compares the pages under the dma-resv
lock. Trees which still have the mutex should only need 2/2, but I
haven't tried to backport it. I'll send v2 soon.
