Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593129;
	b=VeVLQO55uId4VDQHFClZ6lqfJ8Kb1aAwTv4w1fUlmL6xao/SOBuEG+u4Mr1bBpJu5vhr
	 B/kv0qyAZ3SZrzobGGAxMZVqVLyk4bzJ1yzThgwcAHF9BI/GqdSXdaeW2olYPGDfIA0M5
	 4yAPiCtrhO69CGbqHqhuwFJTrQ8vC1BXLw2VzW5T4JNGSSSoZwpeOk+U/AoqeEz/kj2l2
	 zYBrCEbWpDXHpus4LcYP51AxsfPGp/X8v5GcszHk10/sjOoQi8q/tdwVkmTKlAw0DtZog
	 C8CBhFNznOfxaPS50VPlWMj9MxNherk9BpvtXnH8/20lhtf1B3kScTCamuEMgyhNdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593129;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wDOgMWZTdZl1oIeTPOiFFV75HX05QK0QwSAyvMf38cU=;
	b=zGaQ+Igxc1toLk8Zd3I4mgUe+DMoIL3WvCwyoHP7bQM10az4qTJ9y+iPWrSNhD3sCjte
	 45WyXXuLUgTIIw+I1EVP3W5wikkhNGBLlfohoMxxvJ3jzKsRzbz2WcQk1a9QiObauyUFY
	 HtozCVTMuzCV39wzZl7JDP8kgdTMk1VKMbu8vAWgQKc5uU4V2qAD0/0d/5ElMh7q4fuLK
	 PSol45z36e/BOSGQO9ro6XOMGfrYB8uyi0DfbmnIzkNA20Ig+dRqxf/xuqy736BrJ1Ljz
	 +5c1EjuGT/AtK5SuAidJ96qL1w/ZLBItmUUqKFDGh663i1m1XNZ915LyW96AaQGtagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnYH91e4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D6C606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnYH91e4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55ABA1F000D9;
	Fri, 18 Dec 2026 11:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593129;
	bh=wDOgMWZTdZl1oIeTPOiFFV75HX05QK0QwSAyvMf38cU=;
	h=From:Date:Subject:To:Cc;
	b=VnYH91e4R0tLwNmh3aXtzw1Tu41QSZvPnmV/IS4HOFijnXbckhunInSRICFvZUS5U
	 aA8hdq6DQZRxG6/XBD22ynq7c2RxQcdmCkXAIqZ8QxHEHBEazNMHK3vyV+/klmxDbw
	 EUlHNmH3HYQjXU9BVyleykqvzuO0c3TsuOkAtuyfDihtt0nvdHWIAVDPL9QZdPwiZP
	 Nv3McVDpoWqIFZ6DK1DCNAwDfp+YnUVzmLb4ix98rhZwNexU8DurPcYtAlndWxfEXp
	 IiYFh1PALCoebrPQu0RfKoc9Lp43g0FltJbMTGMDrvqdfdvYNPfDQ6E7THeNvbWGUx
	 n09l3HLMd5/ug==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Fri, 18 Dec 2026 11:25:24 +0000
Subject: [PATCH v2] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fix-dup-mmap-pgoff-v2-1-1f9e0e4284a8@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6CMBBA0as0s2YMUwpGVtzDsGjoFCYKbVolG
 MLdjRzA7V+8v0PmJJyhVTskXiVLWKBVulAwTHYZGcVBq0CXuiFNDXrZ0L0jzrONGMfgPQ66trf
 SUF0ZB4WCmNjLdqL3vlAwSX6F9DkfK/3qX24lJKzcdSBjLVWm7B6cFn5eQhqhP47jC+Payiq1A
 AAA
X-Change-ID: 20261216-fix-dup-mmap-pgoff-c25a9041534d
To: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, ljs@kernel.org, Manas <manas@hacktron.ai>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5074; i=ljs@kernel.org;
 h=from:subject:message-id; bh=tRZzA1c3U90qpk7cUZrCYh7/GYDFcPXVomn+EicUGhc=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJVJdTEjsUv2P3obL65i+K5r9NmzWXVOyl4kndt4DLvH
 R7zudlKO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCREgtGhtM3zBdfUc4L5HZ9
 smJSQGbD+as3Q263LlovtUnxoely8UpGhsusf/hcdm7qzJzEvbR0rVXvCofsSYIrzpuJbpHXjuH
 LYwMA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
child, leaving it unfaulted, but retains the parent's page offsets.

If the parent VMA was faulted in and then mremap()'d, this violates the
invariant that an unfaulted anonymous VMA has page offset equal to
vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
should the child VMA subsequently be split.

Reset the page offsets when clearing the anon rmap.

Since this operation is repeated in a number of places, introduce
vma_reset_anon_pgoff() to abstract it.

Note that in each case, if the VMA is file-backed, the page offset must
remain the same. Only pure anonymous VMAs have their page offset reset. The
anonymous page offset, however, is updated each time.

MAP_PRIVATE file-backed mappings also retain their page offset, as this
indexes the file whilst the anonymous page offset indexes into CoW'd pages.

Despite my best efforts there are still 'special' VMAs - that is VDSO,
VVAR, etc. - these have no file, but are not anonymous, and thus correctly
retain their page offset.

Add a check asserting that no VMA undergoing reset has an anonymous reverse
mapping - as resetting a VMA which has folios pointing to it would be
incorrect.

Since MAP_PRIVATE-/dev/zero is now fully anonymous there is no need for a
separate vma->vm_file check.

Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org  # 7.3.x needs !vma->vm_file check in vma_reset_anon_pgoff()
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags (thanks!) - however dropped Gregory's Tested-by due to
  fix-up.
* Only update vma->vm_pgoff if anonymous as per Gregory, Sashiko.
* Abstract VMA page offset reset in vma_reset_anon_pgoff() as per David.
* Add vma_has_anon_rmap() check.

v1:
https://lore.kernel.org/r/20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org
---
 mm/mmap.c   |  1 +
 mm/mremap.c |  6 +-----
 mm/vma.c    |  6 +-----
 mm/vma.h    | 15 +++++++++++++++
 4 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..a474eb76858b 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1772,6 +1772,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			 * don't copy pages for the current vma.
 			 */
 			tmp->anon_vma = NULL;
+			vma_reset_anon_pgoff(tmp);
 		} else if (anon_vma_fork(tmp, mpnt))
 			goto fail_nomem_anon_vma_fork;
 
diff --git a/mm/mremap.c b/mm/mremap.c
index 70b7264aa6bf..932d8e3fc054 100644
--- a/mm/mremap.c
+++ b/mm/mremap.c
@@ -1377,17 +1377,13 @@ static void dontunmap_complete(struct vma_remap_struct *vrm,
 	 * page table has been moved.
 	 */
 	if (start == old_start && end == old_end) {
-		const pgoff_t pgoff_unfaulted = vma->vm_start >> PAGE_SHIFT;
-
 		unlink_anon_vmas(vma);
 		/*
 		 * The VMA is now unfaulted and it is an invariant that
 		 * unfaulted anonymous VMAs have page offset equal to
 		 * vma->vm_start >> PAGE_SHIFT.
 		 */
-		vma_set_anon_pgoff(vma, pgoff_unfaulted);
-		if (vma_is_anonymous(vma) && !vma->vm_file)
-			vma_set_pgoff(vma, pgoff_unfaulted);
+		vma_reset_anon_pgoff(vma);
 	}
 }
 
diff --git a/mm/vma.c b/mm/vma.c
index c82e9306b11a..06d0c84e0b79 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3665,11 +3665,7 @@ int insert_vm_struct(struct mm_struct *mm, struct vm_area_struct *vma)
 	 * using the existing file pgoff checks and manipulations.
 	 * Similarly in do_mmap and in do_brk_flags.
 	 */
-	if (vma_is_anonymous(vma)) {
-		WARN_ON_ONCE(vma_has_anon_rmap(vma));
-		vma_set_pgoff(vma, vma->vm_start >> PAGE_SHIFT);
-	}
-	vma_set_anon_pgoff(vma, vma->vm_start >> PAGE_SHIFT);
+	vma_reset_anon_pgoff(vma);
 
 	if (vma_link(mm, vma)) {
 		if (vma_test(vma, VMA_ACCOUNT_BIT))
diff --git a/mm/vma.h b/mm/vma.h
index 3fc3b47a954b..c68e2b691a6c 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -348,6 +348,21 @@ static inline void vma_sub_pgoff(struct vm_area_struct *vma, pgoff_t delta)
 	vma_set_anon_pgoff(vma, vma_start_anon_pgoff(vma) - delta);
 }
 
+/**
+ * vma_reset_anon_pgoff() - Reset the anonymous page offset of a VMA to its page
+ * offset within the address space.
+ * @vma: The VMA to reset.
+ */
+static inline void vma_reset_anon_pgoff(struct vm_area_struct *vma)
+{
+	const pgoff_t anon_pgoff = vma->vm_start >> PAGE_SHIFT;
+
+	VM_WARN_ON_ONCE(vma_has_anon_rmap(vma));
+	if (vma_is_anonymous(vma))
+		vma_set_pgoff(vma, anon_pgoff);
+	vma_set_anon_pgoff(vma, anon_pgoff);
+}
+
 #define VMG_STATE(name, mm_, vmi_, start_, end_, vma_flags_, pgoff_, anon_pgoff_) \
 	struct vma_merge_struct name = {					  \
 		.mm = mm_,							  \

---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261216-fix-dup-mmap-pgoff-c25a9041534d

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

