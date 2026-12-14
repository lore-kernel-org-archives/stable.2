Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281633;
	b=E+tzjjLxi1U3BL0c0QCUBVS+hFqeV/dGUrqbK71uVTcnCUHj3mKG/z1JfdUd0Xjo7Z1k
	 7o34LY6RiTI7DnQRRMDQB0Ux91I+cku5Ah8TiBwodMiOD/wpDWWsygyPXGPISY8fC1GEK
	 dNaLupz0DOPpMV15ZIH4lrn/WuAdC7B336r/c2pFXvywyRvIqpf2yI068Ju4R9PNWYxLS
	 DxMGvdX04OzqNVqTS+ZXBwcaYQChR7ujiHaMCxBL2JgNqOP6d/83dxPXz5Qzieh6/AaUi
	 WWg+9r0WWF4f4HJWaAnW3zorrWcaaRwU+wjRnWdS7U885fJg09pRzIiO0kmZk5FpQNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281633;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QU2pF4KG262d9g7OUGyh2Epl1XVgnp4e0nqm1ALh2KU=;
	b=O2GCZdhZAKpVSbJ6lHsRAgDP4Xz42/7l1k+Pt8mQh0aMFY22e2sotO5FesVn5Qz7OChn
	 cLhNfOeGK4Rmx/t2+gGZZmtKQsnwcSkFoMoUH3Y3i1EnqSt7sGypm8rEaoW5CnapTQkMt
	 azxapLi9TWCVYDAFYYNubL+4mvEFLik9FVL308YOAhECa6aXQXY4+RydLoihXMnHvFy2h
	 8KlR9PqxJvcBREG0Edf2dcH5BrfkQHKP2oQboARLAEj0+Mj2eshbbAt8qxe/93Plu34p3
	 lVR135bWoUiaz9ltMDNukHY3yjMMtkk15OJsV6iyLyruQctlLtJ0ZqKeQGtpqYaoPdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE5qPI+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6CA606A68D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE5qPI+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1060B1F01564
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281633;
	bh=QU2pF4KG262d9g7OUGyh2Epl1XVgnp4e0nqm1ALh2KU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VE5qPI+KCVno9KWHZclwUmZdmFqnwyU4k6Ix5X2MFGqNxi1khe+DDIlGgoxH9kQjV
	 G7pQ3X2nUxbTQjztdvWgjCcKBUB2QPycuhm0G4C/j3boHZThvordboO73i+tfOu1Lu
	 DtG91Ly/bbe4jvXUVSmbsseC+1166lSl5Ead+pV0WriZN3N6Om71gs60Ldo16aPXTF
	 rbza1yPhqRD3LSfVNqwq27uqsQDcqIHvUXYy3ICH0MitAHcqxnBQeBQAYIL2U0Tktt
	 H0jyRNdb+MzRHY571sN7jdV05YbXw7c0xQZCgTkGR7pWzFJKKjtoMB+0fMTtp84pO/
	 CWBeOF9N3p/nw==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-943e8d35f74so6490185a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:53:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9okgfDm6V2OxuEOpIxRTIC/UNgCLuAdKsjDuf0pg5q/V2IXFuBXZ5dAyjNEF4cvVbREkRFvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dpJdCby0NAbvmCY/H8dciVUPDPWqA0R+oLcqOT+7Qo5q4oqxt
	oR4W6eRwrAa3TgKpogMJeDN7xwdQUbvvuYPhEZF/n9/w7mKF/uvxiiaRx+jMx7qzQSCuF7U8UsI
	qmPMROjkYWzgGVw59YOE/00wNsZ36dmc=
X-Received: by 2002:a05:620a:7001:b0:939:f978:c1aa with SMTP id
 af79cd13be357-94cae6e5994mr2767185a.11.1797281632471; Mon, 14 Dec 2026
 12:53:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 04:53:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yUbZOq=CvwiY7V9PuCZnD_L6VP2R35FEiw0AH2K6wG0Q@mail.gmail.com>
X-Gm-Features: Aa3M54o5yroEjujf_lcUtEI5mkD0AckHat9_4bhmfhfVaEyweY7R8CBGF-0T9lY
Message-ID: <CAGsJ_4yUbZOq=CvwiY7V9PuCZnD_L6VP2R35FEiw0AH2K6wG0Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	kernel-dev@igalia.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:17=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:
>
> On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
> SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
> to swapin a huge page would try to allocate a swap cache folio larger
> than a cluster, which is not allowed.
>
> That would trigger a WARNING like the one below and an unresolved fault
> that will loop until the process is killed.
>
> [   51.828467] ------------[ cut here ]------------
> [   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
> [   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0=
x88/0x5c0, CPU#0: swap/49
> [   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #23=
9 PREEMPTLAZY
> [   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIO=
S 1.16.3-debian-1.16.3-2 04/01/2014
> [   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
> [   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f=
9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <=
0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
> [   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
> [   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
> [   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010=
206
> [   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
> [   51.832762] Call Trace:
> [   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
> [   51.832762]  swapin_sync+0x5b/0xc0
> [   51.832762]  do_swap_page+0x223/0x12f0
> [   51.832762]  ? madvise_do_behavior+0x190/0x4f0
> [   51.832762]  ? folio_add_lru_vma+0x2d/0x70
> [   51.832762]  handle_mm_fault+0x790/0x16c0
> [   51.832762]  exc_page_fault+0x35d/0x7b0
> [   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
> [   51.832762]  ? __common_interrupt+0x44/0xd0
> [   51.832762]  ? doublefault_shim+0x160/0x160
> [   51.832762]  handle_exception+0x12f/0x12f
> [   51.832762] EIP: 0x4f2278
> [   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe f=
f ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <=
0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
> [   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
> [   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
> [   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010=
286
> [   51.836781]  ? doublefault_shim+0x160/0x160
> [   51.836781] ---[ end trace 0000000000000000 ]---
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
> [   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying P=
F
>
> As large folio swapout on such systems will be split into 0-order
> folios, and those will rarely lead to aligned contiguous slots being
> used, such mTHP swapins will rarely happen. That means that checks for
> such alignments will also waste CPU time, so just not try to attempt
> such large swapins in those systems.
>
> Running thp_swap_allocater_test shows no such large swapins happen. That
> is due to the splitting of folios leading to a reverse order swapout of
> the 0-order folios. But even with that fixed, large order swapins rarely
> happen.
>
> Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io device=
s")
> Cc: stable@vger.kernel.org
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---

Acked-by: Barry Song <baohua@kernel.org>

Thanks,
Barry
