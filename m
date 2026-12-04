Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359938;
	b=C523e9Nd9B1Ws+MZOFkeQDiNOE2YrpRGvDy7XmDrRg6P5o3KCI85zL3wvVg9TAzrv5sM
	 gM2oAjDC1E/F94PJ/mYNIF1UAZ14e6yZtTNOt123jmoY4lImw6oc6AmiUyWqHAOE5yFgt
	 4dDMmdhLZD5W35QimU7lrrKtW2I7NHKeB2cOKo9pKPFhbfXv8LBR45LA7cbqfNIbZAdQc
	 i+TuTbTq9QoRa5As0P6R1kz2IV/KSiRoK9FwkfiEpqjLKVj+05bHoxaT6UZ9wD+j8cU6k
	 WbhyVEt9nonW4TS8qFAUcmf+LMp3JC8ASGjlln8Jq51vJRiXQNlZWscH3T375QTxkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=llE2yvaXuuKwIaCLetNMPICrzpdZBoEF5WeDwFCKk3k=;
	b=NAFgfxEVz6JlAQDrTiaDlRettJg7++l0FQaB2BCyUWMGHXeXpjw2KJ15wgVqdlLyg6J3
	 xezrZ3eJ81YVzYMqVR2MI9t2NxDk/co8lvJZU2wqaw3DxGr5xCnGsNOze1ZiVTDfDKhC9
	 4xPUIoy/9mi01hkLAtgmRs1Rrd03uUjMNB/rxmK6J9voPMmdhx+uOJDc2ewlgOVUSStKB
	 ZJz6r5sRaI0SmLZHJHO1EsPQPPXsZ8r9Rv/GQtlNEsn6/3mU1jwZdTODhDoGQQnZzSnns
	 U7RGQI8EnrNSd2YA+BOeW0jRNr5hq9IH5+ZZGFfOPWeagPHT6Y9NNYsmaQOHcBgjPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6P0GpiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B61606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6P0GpiV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5481F000C2;
	Fri,  4 Dec 2026 04:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359937;
	bh=llE2yvaXuuKwIaCLetNMPICrzpdZBoEF5WeDwFCKk3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6P0GpiVuR/XHHRfclQSEODAiEqnGWqz8mYjqOmvNHYdKIK9TKFc26ymcp5/e8XnK
	 BPSYiblWx0mY6ufpeKEZPI6mKkutrEE4u2PgKBfrgSdjUEerfLwEKv7em/qzN+YPsO
	 FC5wQ5CwQ6W/fVhPlIxjZjVzLvrxlXF14Rbk0v6j7dJrtE4qRwRj0po6ec4kOrn0Uv
	 0EJZEuw3jfN0kHmN6MM8tjGTwOMXU3A8C06XvHWIBae7LDgiAWHborHiImjVlSwUSw
	 IJmZYETfikXCOBZnzvh1RlKGCavlV+yk0QZdPhX0Ige+/xM+rCBtZW0AL0LLbs4MWO
	 JJ5Pj5n0a/wPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Peter Xu <peterx@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] userfaultfd: clear uffd state in child PTEs if uffd is released during fork
Date: Thu,  3 Dec 2026 23:52:15 -0500
Message-ID: <20261204045152.2675223-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120248-disparity-emphases-d460@gregkh>
References: <2026120248-disparity-emphases-d460@gregkh>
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

[ Upstream commit 111894c595a078d8481db34f3355e8531990668e ]

With UFFD_FEATURE_EVENT_FORK the userfaultfd context is duplicated for the
child process, the child VMAs are registered with the new context, and
uffd protection state from the parent PTEs is copied into the child.

If the parent's userfaultfd is released before the fork event is read,
userfaultfd_release_new() resets the VMA flags but keeps uffd state in the
child PTEs.

This leaves the child's VMAs in an inconsistent state: they are not
registered with userfaultfd but their mappings carry uffd protection
state.

If the child registers the range with userfaultfd again, the stale state
turns into protection the child never asked for.

When a write fault makes such a PTE writable without copying the page, the
uffd bit remains set and page_table_check_pte_flags() warns about it.

Split resolving of the uffd PTE state out of userfaultfd_clear_vma() and
call it from userfaultfd_release_new() before resetting the VMA.

Link: https://lore.kernel.org/20261031-uffd-prot-bits-fork-event-v2-1-c448e57df417@kernel.org
Fixes: f369b07c8614 ("mm/uffd: reset write protection when unregister with wp-mode")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Tested-by: Tal Zussman <tz2294@columbia.edu>
Cc: Peter Xu <peterx@redhat.com>
Cc: <stable@vger.kernel.org>
[ sashal: Replaced the RWP-based PTE reset in the new helper with this tree's WP-only uffd_wp_range() reset, since RWP helpers and flags don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 58157b60874e8..475465c4304df 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1989,6 +1989,18 @@ void userfaultfd_reset_ctx(struct vm_area_struct *vma)
 	userfaultfd_set_ctx(vma, NULL, 0);
 }
 
+/*
+ * Clear uffd state from a WP range. Call this before dropping the
+ * registration, as it needs the VMA flags to know what to resolve.
+ */
+static void userfaultfd_clear_ptes(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end)
+{
+	/* Reset ptes for the whole vma range if wr-protected */
+	if (userfaultfd_wp(vma))
+		uffd_wp_range(vma, start, end - start, false);
+}
+
 struct vm_area_struct *userfaultfd_clear_vma(struct vma_iterator *vmi,
 					     struct vm_area_struct *prev,
 					     struct vm_area_struct *vma,
@@ -2005,9 +2017,7 @@ struct vm_area_struct *userfaultfd_clear_vma(struct vma_iterator *vmi,
 	if (start == vma->vm_start && end == vma->vm_end)
 		give_up_on_oom = true;
 
-	/* Reset ptes for the whole vma range if wr-protected */
-	if (userfaultfd_wp(vma))
-		uffd_wp_range(vma, start, end - start, false);
+	userfaultfd_clear_ptes(vma, start, end);
 
 	ret = vma_modify_flags_uffd(vmi, prev, vma, start, end,
 				    vma->vm_flags & ~__VM_UFFD_FLAGS,
@@ -2106,8 +2116,10 @@ void userfaultfd_release_new(struct userfaultfd_ctx *ctx)
 	/* the various vma->vm_userfaultfd_ctx still points to it */
 	mmap_write_lock(mm);
 	for_each_vma(vmi, vma) {
-		if (vma->vm_userfaultfd_ctx.ctx == ctx)
+		if (vma->vm_userfaultfd_ctx.ctx == ctx) {
+			userfaultfd_clear_ptes(vma, vma->vm_start, vma->vm_end);
 			userfaultfd_reset_ctx(vma);
+		}
 	}
 	mmap_write_unlock(mm);
 }
-- 
2.53.0

