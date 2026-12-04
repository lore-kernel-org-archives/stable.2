Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359972;
	b=UxgqliOscguYUEVaRdrCnyGb9p8opS4BB3KcR31IH1WerCoyc73T2sYoKxTsg90bk1RM
	 mw6Ke5LN1cWM8b/LzXxsLEGUDlghNMIHyvoy+w2z6xsVjEGxEKnVOogzTZ29yUYv/FuW5
	 F02HyrqXfzgzyJyI/CQkuSzIzQaplrM28VxRF/tCDIFSJJ2CVbnx2aE6eJxBr0Izyn1PB
	 D5yTKBIv6GwrMlwA2qm1JDpwfraheBB8XGFdRwGBQidTjtjZd7dfG2z1IRpXe510Tr5wI
	 u7FQFqD1VuevvzDl1OkHkctDOHxoRfBds7V2vuwm526H0vweZg0iK8h7AwceaKRihPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WfzClSi50vRSkxKBpE5g/Obwhl7P8N4CxSbZ//P6evI=;
	b=O3fQNvwfoZQH1i+xH5s+r7HIYBEAgsGkGIDkqM2HLLtm6EXZ3sSEKnwA7jceHYLnFIw2
	 CEx5AYqN+TH6fNnmG+dqNTnGTDAsJPwkV+hnldQpQ5Icvk2VdDaRZlJjFAi16vfd954VE
	 vdEZr6vKiebQPX7J0iFRU7zctmQitwDW8MK2TEma8yJRHmMSRx3vKPnEInPh+zNx4unRK
	 cP1WadwcGBVfDjOKlpdgDQ4apRBIsg588RLhygITB4iZDFv/FSgOLvSmvpAFOd3wVB6pA
	 VKV1z1x1R+xvsS7jm7QN5UKyr1GVzWqI4tyAwYUeklybq+rSsQFpMsc5JCtr/kvYL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THafdkTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5D5606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THafdkTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996F71F000CE;
	Fri,  4 Dec 2026 04:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359972;
	bh=WfzClSi50vRSkxKBpE5g/Obwhl7P8N4CxSbZ//P6evI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THafdkTL8GYv9tqYcJr3DWCyj9LN24qM5pCs7SpYxUE42rck9H/yPy/13DumifHnk
	 mybucVWPp10eNvpe1FM6k5LkwNW/E76xgXxDlYcNqmDRupIXcEvT99N7YtoPSy2VWJ
	 7nxmOb1aAi6iVAM8V/hMdmQMOKvfoIZ3aV11hqHKNbv5j2musIU/NBWsIAKK4Vjv1R
	 SM+oUYiFuZ8eXyZE/kT7exmJSRYCxMEwtDxD/pb04G4XsGWIQC5VvGIaZtQ+2pzIss
	 wLBkjlC1XGKHlkPFHiM7oaHufKZqTZ6TeLXOixMj0JPjgzSOc/n8k/GOWFBVdpGNV8
	 3j2l57w5Lm7TQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Umang Pokhriyal <umangpokhriyall@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] userfaultfd: validate the whole range before changing write protection
Date: Thu,  3 Dec 2026 23:52:49 -0500
Message-ID: <20261204045220.2676597-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120257-hazily-abdomen-f184@gregkh>
References: <2026120257-hazily-abdomen-f184@gregkh>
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

From: Umang Pokhriyal <umangpokhriyall@gmail.com>

[ Upstream commit 28ae0385b638f095109d282b927ac1a51f75c530 ]

mwriteprotect_range() checks each VMA as it walks the range.  When a later
VMA is not registered for write protection, or is a hugetlb VMA the range
is not aligned to, the call fails after the earlier VMAs were already
changed.  When unprotecting, userfaultfd_writeprotect() then skips
wake_userfault(), so threads blocked on those pages are not woken although
the pages are writable again.

An unprivileged process can trigger this with a range that spans an
unregistered VMA.  It hasn't been seen in practice; it was found while
reviewing the userfaultfd range ioctls with an LLM.

Validate the whole range first, as mrwprotect_range() already does.

Link: https://lore.kernel.org/20261104093457.152245-1-umangpokhriyall@gmail.com
Fixes: a1b92a3f1498 ("mm/userfaultfd: support WP on multiple VMAs")
Signed-off-by: Umang Pokhriyal <umangpokhriyall@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: <stable@vger.kernel.org>
[ sashal: Replaced vma_is_hugetlb() with is_vm_hugetlb_page() in the new validation loop of mwriteprotect_range(), since the former helper does not exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 7b19ea82bac23..39bbfe2f5290b 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1136,21 +1136,26 @@ static int mwriteprotect_range(struct userfaultfd_ctx *ctx, unsigned long start,
 	if (atomic_read(&ctx->mmap_changing))
 		goto out_unlock;
 
+	/*
+	 * Validate every spanned VMA before changing any of them, so an
+	 * invalid range is rejected without changing part of it.
+	 */
 	err = -ENOENT;
 	for_each_vma_range(vmi, dst_vma, end) {
-
-		if (!userfaultfd_wp(dst_vma)) {
-			err = -ENOENT;
-			break;
-		}
+		if (!userfaultfd_wp(dst_vma))
+			goto out_unlock;
 
 		if (is_vm_hugetlb_page(dst_vma)) {
-			err = -EINVAL;
 			page_mask = vma_kernel_pagesize(dst_vma) - 1;
-			if ((start & page_mask) || (len & page_mask))
-				break;
+			if ((start & page_mask) || (len & page_mask)) {
+				err = -EINVAL;
+				goto out_unlock;
+			}
 		}
+	}
 
+	vma_iter_set(&vmi, start);
+	for_each_vma_range(vmi, dst_vma, end) {
 		_start = max(dst_vma->vm_start, start);
 		_end = min(dst_vma->vm_end, end);
 
-- 
2.53.0

