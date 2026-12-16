Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438416;
	b=aPZktWeKIWPwc9BTzllqO76utzi6rcbb1CByBYTTGnmIVBBAc7vA/KiJifkIq4vk/I0I
	 Z9jexF3l0QOZfu56Jg2WhDICzMlisbHtBawg9QYu37kApOlW/uo7CPuK5tg1lIYiwwV+5
	 dAlo1qL8ZqdqVkqW/n5tf33LRQ3eannKFELoK5byZnPBL9Dg39YpGEm70xDQdbdO8gx/N
	 0QBx1VXyoaLmYbgMIuLHt7zFrL+pbbB7qVd7l+OX1lhAGXuGw43RgaqYUdiGqQMRWX0Ou
	 F+PbDUCzAB404tmeclqnye3dmyOufELp6cuzMhNWYLFuSNXKKR/I5Ju4bxQrHxHTdAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438416;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3dqAIUKbjV44MJeMF91MI9pxUiAC9CF5hLBfvYWRay0=;
	b=UWorFqSfr+/pYqy1bToCpv/pJfMers0ra9MhEgQ3u+Ogxv25Dfa6HXS++50USiY0BNCy
	 DFvvEtLJMum79+Qz0AXlj+amgumOO5Yhc5HMo0o8Z2V2irlMgkUn1i1kOfMXPx/kzg9kY
	 /CJ8gfOaB1NldiTQgUNTemGEAWaN2pwtmZvp58Kh+Dd2f6SrXPFAp6CTuLQb+mNG6ENni
	 mwiOwDGpBjnf63Ss5Vy764ddwaHDbWDS40JYR/7VzgSrNmxQVtM1IDC23zhCL5nbMj+5s
	 IxMx945LLlBGqK4nwom/xPPXfNBCvDUb8q0VXYOvbVtN6N5rFr1C6BgxUHlzdeM7w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0MtbIQ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F39606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0MtbIQ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEDF1F01567;
	Wed, 16 Dec 2026 16:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438415;
	bh=3dqAIUKbjV44MJeMF91MI9pxUiAC9CF5hLBfvYWRay0=;
	h=From:Date:Subject:To:Cc;
	b=T0MtbIQ8PmXtj3YzxtwGvXcjdfLVhCqbpRWw3TZOKtGIap998B0s3fnKVfV8gWzpY
	 i+ulLmR7R4AQksL2NTTEAzv9DfrToF9qesMjiqkdvgct1KYaBwlA6zeEZRzyuA78bB
	 VsxWqIXayDb3TA29m4WpS51xQj5R0OK+DmFUUlybqPnK2467g9SukGbPV25W8Wh4f2
	 87/CeRGKqxsNvSpmx5PkNGiheuqRGWHOzCf2133GLscL81yD1HF/8YBAH7HgYAzmG+
	 22Jwcg+3vBi+eF/q2WQ2YkVghesDt2xR650bnjG6WDLH5yfHDyZ/HXrFj94CGHejFe
	 kfl51tjRwq86Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 16:26:43 +0000
Subject: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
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
Message-Id: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MTQqAIBAG0KsM37qBtB/Iq0QLybFmUYlSBNHdg
 94B3oMiWaXA0YMslxY9djgyFWFe/b4Ia4Aj2Nr2xpqeo94czsTb5hOn5YiRZ9v5oW5N17QBFSF
 liXr/6Ti97wcd/Sc6ZAAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1370; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Q5YGhRAPbMHGRAx9VFUj2XHNaEWZz7WQxjhqnAEFRN0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVdp9cnfmz+px4vtLn6Uuai0w1Kpt2KbX3rBTrEspkO
 ZBlrWXZUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgImEGDIyPJD9snjPtS/SJ/tF
 JK71by08aKXr8+/ozavasvfUv2cZ6TAyzNfQXv87vEz8SojR317GLXFh3opmnxkWae//p/bt31R
 jLgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
child, leaving it unfaulted, but retains the parent's page offsets.

If the parent VMA was faulted in and then mremap()'d, this violates the
invariant that an unfaulted anonymous VMA has page offset equal to
vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
should the child VMA subsequently be split.

Reset the page offsets when clearing the anon rmap.

Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/mmap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..0471c8d41b71 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			 * don't copy pages for the current vma.
 			 */
 			tmp->anon_vma = NULL;
+			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
+			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
 		} else if (anon_vma_fork(tmp, mpnt))
 			goto fail_nomem_anon_vma_fork;
 

---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261216-fix-dup-mmap-pgoff-c25a9041534d

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

