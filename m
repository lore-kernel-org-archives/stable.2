Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391762;
	b=Yycv8hvQ5DvqzHONXaxv/pfrJmpM/y2mdE0z1vxAldyHrfzxZhXM3wGoB4qq6nt1G9ez
	 1SCqkTrMvfBPM+WRfWCtV5uCn4yNmnwRLpKAJs1sSgCcs2Z2cl+h6hLoufqzNnkdOSzzZ
	 0AOwYopCXPpfUayWRrwRkJc1nd0GX83IWUVBOk8ZwkDPRbRuhtNUenP/2eyUilDXX18UX
	 X5KEfoiq6Wre+P/UxbXL2oSWb6oaZ9QTPsz5K0LrdC5Zb49ATeghauKp8XTKcVp7obTrV
	 tflSaSspc/L7MHOTXLyjQyjFExk7+D8tkpyU5fVPoYlXbky9aGc/WS0c3zAYy3a3FZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ApnpoUe0UfO711bVRdCWYhhlepnIsEW14qGFRVPjFzM=;
	b=DL1RtlGQw+ehw3RiMe6m6C8a0nuMLSwPy9wg9n9XwScVecimZQppXFY1r6CC8E5C6+ii
	 /yp9F/B8sKmsJi6Ap7AokZVz4G3chh9wF6FGqpV96bKR5+2qLoOhTaPADG0enthnfHwPt
	 hDipetC+YV32mmTK1BRapTxxRMVOP6JYZZ6KQO0FX6Vl8YCtzG5mjqPKQCJZpb07Dxdsm
	 XwN2M4xonqve/qZDehQQESU2ZPvnZVbJaVaD0oFa7Y5ab1p8Hgtjn7GIooHD3wF2epYGu
	 D7PJz84UVY8hIwz69EolIP/nx5OK0EQCSpuneAGR63RtZsbxblLVQXJRLWNl/BesYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKClrOec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E44606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKClrOec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C7C1F000CE;
	Fri,  4 Dec 2026 13:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391761;
	bh=ApnpoUe0UfO711bVRdCWYhhlepnIsEW14qGFRVPjFzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BKClrOec4jM/4uJ4UX3nCioowRP7KzRR9R5yJcHULnTl6FEPaOw6kHNxd1oGM4rSV
	 RewQ0hbDKiHmM6ajQy3XGcxm2oTRzKiVxVJH3u4hMQvGPkhAARDSYiO/9zY8wW00Pf
	 qA8OPCYgOUgFz2y8fJdeM300DcyD7DBcjdKe7N2RoArjaW3pKkMj5TEv0Kvq6dHX+u
	 uBCQQ4tlJiYl7wORZumwPm2+d4Ak2VjDIKXxQxaN+M3hl9T48smz945LnDf2kAO7QJ
	 t27rLyU6brkTzk/XV+1fAoR4WC5wobbE5Abm7OL0k3vUMmGAN9kB0ez48mB46IDE1H
	 gXvNFnkJs6MOg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Donggeun Yoo <donggeunyoo.kernel@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] userfaultfd: clear the inherited uffd bit in move_swap_pte()
Date: Fri,  4 Dec 2026 08:42:38 -0500
Message-ID: <20261204134215.3167843-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120333-busload-coliseum-52e6@gregkh>
References: <2026120333-busload-coliseum-52e6@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>

[ Upstream commit 50abb4245e1ecdd679aef504543bdbc055dc9247 ]

UFFDIO_MOVE on a swapped-out page installs the source PTE at the
destination unchanged, so a uffd bit set on a write-protected or
RWP-protected source lands in a destination VMA that was never
registered for either.  Nothing clears it there, and userspace sees:

 - /proc/<pid>/pagemap reports the page as uffd-tracked (bit 57), both
   while it is swapped out and after it is faulted back in.
 - MADV_COLLAPSE fails with EINVAL on a range containing it, because the
   collapse scan bails on a swap entry with the uffd bit set.
 - With CONFIG_PAGE_TABLE_CHECK, faulting the page in warns.
   do_swap_page() carries the bit into the present PTE and, since the
   destination isn't WP-registered, also makes it writable:

   WARNING: mm/page_table_check.c:202 at __page_table_check_ptes_set+0x185/0x1e0
   Call Trace:
    set_ptes+0x67/0xc0
    do_swap_page+0x990/0xfe0
    __handle_mm_fault+0x7d0/0xeb0
    handle_mm_fault+0x9c/0x250
    do_user_addr_fault+0x207/0x650
    exc_page_fault+0x65/0x150
    asm_exc_page_fault+0x26/0x30

Reaching it takes UFFDIO_MOVE out of a WP- or RWP-protected area into
one that isn't, on a page that is swapped out at the time.  It hasn't
been seen in practice.

A resident page doesn't carry the bit, because move_present_ptes() builds
the destination PTE from dst_vma->vm_page_prot.  Clear it on the moved
swap entry as well, then re-arm it if the destination is RWP-registered.

The WP case has been there since v6.8, where UFFDIO_MOVE was added.

Link: https://lore.kernel.org/20261003103030.63380-1-donggeunyoo.kernel@gmail.com
Link: https://lore.kernel.org/20261003103030.63380-2-donggeunyoo.kernel@gmail.com
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Assisted-by: LLM
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/userfaultfd.c |    1 +
 1 file changed, 1 insertion(+)

[ sashal: Replaced pte_swp_clear_uffd() with the older pte_swp_clear_uffd_wp() and added the line after the existing CONFIG_MEM_SOFT_DIRTY block, since the RWP re-arm code and pgtable_supports_soft_dirty() are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 3e84c6fc3ec5a..989e814c818da 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1189,6 +1189,7 @@ static int move_swap_pte(struct mm_struct *mm, struct vm_area_struct *dst_vma,
 #ifdef CONFIG_MEM_SOFT_DIRTY
 	orig_src_pte = pte_swp_mksoft_dirty(orig_src_pte);
 #endif
+	orig_src_pte = pte_swp_clear_uffd_wp(orig_src_pte);
 	set_pte_at(mm, dst_addr, dst_pte, orig_src_pte);
 	double_pt_unlock(dst_ptl, src_ptl);
 
-- 
2.53.0

