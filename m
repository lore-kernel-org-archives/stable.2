Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358308;
	b=Ok2CzPVvdbj/qvCdNwy4XD0PztWIeDAcIGzMA6Y81A2Q7Lk6QQiVyb6H7QwJ12J/MMUI
	 JbhMUb/lTIQs/3YZuNi8I/Zz0KizXG5SLspcx45MikDOGayfcUMDrdoPORcxWip8P3wRJ
	 OWCcsN7xai8axEmGCRKiSpWwiVDGe9z9Q/OCZA6toINnL6s7+8ugkHKb09W3Ee0eb6Qco
	 SPa6vPTU/mO2um6o+ohyENTP4fwCiNxK8yetopv7YUlO/9AwCiLJH/Ql7gM16gpj5yzdE
	 eyiZFB33rA9pZjIMWQdevE7vFyHyRCCwwf3tdSo3+Zn/s9W2IVoc9zminMCtteIwNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L1RX8sKKf/6PAzXgZcnqt4ogwRm5XgndO9GTlgBFbw4=;
	b=eRuNG6XsyDNRoqRoLn9tBLE1PzR6tXTf1QGykaYlYz9pf/SeCl7mfZ/mc4ajhLk1aT2u
	 wtLVPUdTiPVE3W6PPYg1FJ/ZzpKqBEvc+hxAmSMFRKFZRqvtWFwZQJTFUp0O+q/dTlBOn
	 MU3eubtb5Zxjd1zM3DbOJ3mIenAoulgsda097j5yjkqoK1xt244xQsua5sn9npj5E2Hvw
	 nxCEL0MKk82O2s2+Bc5a0+FHyvyoec/gjgPFlkaSqui+cKKtUJ4Ie7YzXgxcjMSVlSOeg
	 gakX0KhrPw4vbcIZdsGuLN9Nzk21N4it6qvtOSCEIxV5ULsz1lWmFAiqLXNPxV4OMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSNQlJoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81BF606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSNQlJoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92401F000C2;
	Fri,  4 Dec 2026 04:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358308;
	bh=L1RX8sKKf/6PAzXgZcnqt4ogwRm5XgndO9GTlgBFbw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSNQlJoVPO9SJ7J30UonUvJ7Qwok4i9wjwIsmSUkTIlppA1E7GHcQHZl8uTWQK6uW
	 2tkQ9zF7Qd2+WF0rIrQfpITc8B9uGHQwIMP8kMZ50J+kVzFhiYW1BeleQ7eme2WY0T
	 R4OzvgpeWJiRXOS7iXABUEofYYNUbZbY5ZddPYSdTDEjeRrhbJRi0XFpbSWkHF894g
	 dg4PlsdAR6I+ulIJzdK6GuYut5uyKQMck1eqsIrL/+XzyNPN2ilMhUP2jCeLPHVIEj
	 +gUaz1PrSgTkNCZlINUmjaY6LZM6KxVdg0Tpo+wu/4MHOkksnUxyG/OqBNsS/XT34r
	 AxX685/hrM4+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Noah Weinberger <NoahWeinberger2003@proton.me>,
	Tal Zussman <tz2294@columbia.edu>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Peter Xu <peterx@redhat.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/vma: undo userfaultfd unmap preparation when unmapping fails
Date: Thu,  3 Dec 2026 23:25:05 -0500
Message-ID: <20261204041638.2548588-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120245-filled-kindness-151c@gregkh>
References: <2026120245-filled-kindness-151c@gregkh>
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

From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>

[ Upstream commit f987d9f38a46216d45326b7a61c619c574b45837 ]

vms_gather_munmap_vmas() collects VMAs to unmap and calls
userfaultfd_unmap_prep() for each of these VMAs. This takes a reference
to the userfaultfd context, raises ctx->mmap_changing and queues an
UFFD_EVENT_UNMAP on the caller's list.

If gathering fails half way, e.g. because one of the VMAs is sealed, or
the operation fails after the VMAs were gathered, the original mappings
stay intact but the queued events remain on the list.

Depending on the caller they are either delivered although nothing was
unmapped (munmap(), mremap(), mmap(MAP_FIXED)), or silently dropped
(brk()). In the latter case the userfaultfd context and the mm_struct it
pins are leaked and mmap_changing is never lowered, so UFFDIO_COPY,
UFFDIO_ZEROPAGE and all other ioctls that check mmap_changing fail with
-EAGAIN forever.

With mseal() this is trivially triggered by an unprivileged process.

Collect the events in do_vmi_align_munmap() on a local list and splice
it to the caller's list only when the unmap completes, because mremap()
may already have events for earlier unmaps on that list.

Drop the pending events with a new userfaultfd_unmap_abort() helper when
do_vmi_align_munmap() or __mmap_setup() fail.

Link: https://lore.kernel.org/20261101-uffd-unmap-abort-v1-1-1588d7a7c61a@kernel.org
Fixes: 65ac132027a8 ("userfaultfd: fix regression in userfaultfd_unmap_prep()")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Noah Weinberger <NoahWeinberger2003@proton.me>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Tested-by: Tal Zussman <tz2294@columbia.edu>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Peter Xu <peterx@redhat.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: <stable@vger.kernel.org>
[ sashal: Moved userfaultfd_unmap_abort() into fs/userfaultfd.c and its test stub into vma_internal.h, and kept the older may_expand_vm(map->vm_flags) form in __mmap_setup(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/userfaultfd.c                 | 19 +++++++++++++++++++
 include/linux/userfaultfd_k.h    |  5 +++++
 mm/vma.c                         | 28 +++++++++++++++++++++++-----
 tools/testing/vma/vma_internal.h |  4 ++++
 4 files changed, 51 insertions(+), 5 deletions(-)

diff --git a/fs/userfaultfd.c b/fs/userfaultfd.c
index 1b33c92bae9e2..c957c166ff729 100644
--- a/fs/userfaultfd.c
+++ b/fs/userfaultfd.c
@@ -863,6 +863,25 @@ void userfaultfd_unmap_complete(struct mm_struct *mm, struct list_head *uf)
 	}
 }
 
+void userfaultfd_unmap_abort(struct list_head *uf)
+{
+	struct userfaultfd_unmap_ctx *unmap_ctx, *n;
+
+	if (!uf)
+		return;
+
+	list_for_each_entry_safe(unmap_ctx, n, uf, list) {
+		struct userfaultfd_ctx *ctx = unmap_ctx->ctx;
+
+		atomic_dec(&ctx->mmap_changing);
+		VM_WARN_ON_ONCE(atomic_read(&ctx->mmap_changing) < 0);
+		userfaultfd_ctx_put(ctx);
+
+		list_del(&unmap_ctx->list);
+		kfree(unmap_ctx);
+	}
+}
+
 static int userfaultfd_release(struct inode *inode, struct file *file)
 {
 	struct userfaultfd_ctx *ctx = file->private_data;
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 0e7a7050ac735..574f2cab8bb25 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -271,6 +271,7 @@ extern int userfaultfd_unmap_prep(struct vm_area_struct *vma,
 		unsigned long start, unsigned long end, struct list_head *uf);
 extern void userfaultfd_unmap_complete(struct mm_struct *mm,
 				       struct list_head *uf);
+void userfaultfd_unmap_abort(struct list_head *uf);
 extern bool userfaultfd_wp_unpopulated(struct vm_area_struct *vma);
 extern bool userfaultfd_wp_async(struct vm_area_struct *vma);
 
@@ -397,6 +398,10 @@ static inline void userfaultfd_unmap_complete(struct mm_struct *mm,
 {
 }
 
+static inline void userfaultfd_unmap_abort(struct list_head *uf)
+{
+}
+
 static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
 {
 	return false;
diff --git a/mm/vma.c b/mm/vma.c
index d4146631eb3fe..759a963c7b12b 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -1592,9 +1592,18 @@ int do_vmi_align_munmap(struct vma_iterator *vmi, struct vm_area_struct *vma,
 	mt_init_flags(&mt_detach, vmi->mas.tree->ma_flags & MT_FLAGS_LOCK_MASK);
 	mt_on_stack(mt_detach);
 	struct vma_munmap_struct vms;
+	struct list_head *uf_unmaps;
+	LIST_HEAD(uf_new_unmaps);
 	int error;
 
-	init_vma_munmap(&vms, vmi, vma, start, end, uf, unlock);
+	/*
+	 * @uf may already hold events of earlier successful unmaps, e.g. in
+	 * mremap().
+	 * Collect new events on a separate list so they can be dropped if this
+	 * unmap fails, and splice them into @uf on success.
+	 */
+	uf_unmaps = uf ? &uf_new_unmaps : NULL;
+	init_vma_munmap(&vms, vmi, vma, start, end, uf_unmaps, unlock);
 	error = vms_gather_munmap_vmas(&vms, &mas_detach);
 	if (error)
 		goto gather_failed;
@@ -1604,12 +1613,15 @@ int do_vmi_align_munmap(struct vma_iterator *vmi, struct vm_area_struct *vma,
 		goto clear_tree_failed;
 
 	/* Point of no return */
+	if (uf)
+		list_splice_tail(&uf_new_unmaps, uf);
 	vms_complete_munmap_vmas(&vms, &mas_detach);
 	return 0;
 
 clear_tree_failed:
 	reattach_vmas(&mas_detach);
 gather_failed:
+	userfaultfd_unmap_abort(&uf_new_unmaps);
 	validate_mm(mm);
 	return error;
 }
@@ -2473,7 +2485,7 @@ static int __mmap_setup(struct mmap_state *map, struct list_head *uf)
 		if (error) {
 			/* On error VMAs will already have been reattached. */
 			vms->nr_pages = 0;
-			return error;
+			goto abort_unmaps;
 		}
 
 		map->next = vms->next;
@@ -2483,8 +2495,10 @@ static int __mmap_setup(struct mmap_state *map, struct list_head *uf)
 	}
 
 	/* Check against address space limit. */
-	if (!may_expand_vm(map->mm, map->vm_flags, map->pglen - vms->nr_pages))
-		return -ENOMEM;
+	if (!may_expand_vm(map->mm, map->vm_flags, map->pglen - vms->nr_pages)) {
+		error = -ENOMEM;
+		goto abort_unmaps;
+	}
 
 	/* Private writable mapping: check memory availability. */
 	if (accountable_mapping(map->file, map->vm_flags)) {
@@ -2494,7 +2508,7 @@ static int __mmap_setup(struct mmap_state *map, struct list_head *uf)
 		if (uncharged) {
 			error = security_vm_enough_memory_mm(map->mm, uncharged);
 			if (error)
-				return error;
+				goto abort_unmaps;
 		}
 
 		/* Our new mapping owns the entire charge now. */
@@ -2512,6 +2526,10 @@ static int __mmap_setup(struct mmap_state *map, struct list_head *uf)
 	vms_clean_up_area(vms, &map->mas_detach);
 
 	return 0;
+
+abort_unmaps:
+	userfaultfd_unmap_abort(uf);
+	return error;
 }
 
 
diff --git a/tools/testing/vma/vma_internal.h b/tools/testing/vma/vma_internal.h
index 02e6c32d16bb1..69ca9f02ca513 100644
--- a/tools/testing/vma/vma_internal.h
+++ b/tools/testing/vma/vma_internal.h
@@ -1274,6 +1274,10 @@ static inline void userfaultfd_unmap_complete(struct mm_struct *mm,
 {
 }
 
+static inline void userfaultfd_unmap_abort(struct list_head *uf)
+{
+}
+
 # define ACCESS_PRIVATE(p, member) ((p)->member)
 
 static inline bool mm_flags_test(int flag, const struct mm_struct *mm)
-- 
2.53.0

