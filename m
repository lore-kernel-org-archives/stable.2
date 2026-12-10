Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907974;
	b=cignlIlv20yvcQIERSGAHwW2hVN1Qr1MeCaN977zxd+W47QSI24/MoigVFOLeodatdt6
	 NMs2HqSrlkCDRduSKXDaosJatuU1GOhmpWuNl7SJX2+azd/YhETAT/PjDwwDqMKAI0BrJ
	 JzaXZNzYYq3R2/eJ71U9aQBdPENRTbp/anfFkx0o0w585mqtqa7meEXFgXgqUJUG0WqtF
	 JLY+EBffbXKNftw8ksGOw3Pri69DPTR12LiJPjZRjqupu7kEvpZqAs+e1+n/qpGKyAKnT
	 8+8fGbSsVFlJJutVA8aWC3OAMd5swDoglzg2HSO8VZ1FOm6Z24oxPs5BuTIMqDJBOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
	b=q99phOGSt3km5KaIX/2YLVESSq2B/HjclMeXgTek2Mj6rPGbRxcOAGEsoIscHQuHwDpV
	 f+veR22XwGrgUXCekZBSCP7Ke/d8tMjvBxGbB5FqCsasW5ChIZIaO2+sd1gFbq9CxMLIC
	 FnC/eHV1S6HVh+TNiENdqDlzl/TPXXwZ8k4epOyk9Jq2NPcZw2Lvv89gI6LNYJgi9iN4C
	 RoPiuAMfrSz7ZYKq4XSIAp7f/1rnyxmWSxTQ8fELNWgveVkZGr7dcI24jtiK5WowBL6fj
	 89stLlWPSUDO7oyqpb6wMW+nRTEF0NT7hhdeiyLDd5n5xfAo4X4Ud8coBwUKueKxb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA4EH2g4;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3335C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3335C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA4EH2g4
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so1456827a91.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907973; x=1797512773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
        b=WA4EH2g4Uqwg+qHbsRYsjGyF6cWuTWk19RXJo5tEsgMKdMOdnA2ISCpdPUgFKwAXL6
         a8BITO5ArWLdtcPtj1dTOeI/wvYDvMhbamEETTpKcQLlhslzYo+GwLzBuwqt5Pfxq251
         /l/4NLtZFzvWffXep/WYNO3LMxKD7ajZ/lLj7ZXxNSmY3NUkh8gMMUajRVHgQUyvi0L7
         y/5XM0i5fcEAjktykPwxL0QCr/2kHYGa3Z4yJut/yrXtPeX0lBE6yYzxPOlZRQCombii
         0l+J0TGfUlyID5XYtgSUpw/xpEDyiFQVS2wwf2QHmYnf1Tg0p6GwiXuzuZRxKcxGnA5W
         pHHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907973; x=1797512773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
        b=qLrO5lTgTM4eBJzMA8vjQLffpUBEUXjllUKUU3Dc5084bvLoEFHvbGV7+3cp6lVOcw
         MLxFo24d8SMCcyqUziDs1kxR9b+pz6PvABM31BpZpOsaTQtm33PEGLaksSCKWbRCjFGO
         v/OSzYtr5eiwxhpzx/nOQBhT//6yTHI7+RNgX6EwZ5cxTAaPeeqd8ggDNKXVJDrfQTzw
         41oIKVRaoHGPeZD9Mdy9hxMSPFyCU+bFGxGbMmbeVOXlkgPA2d+Y9GU86M6B5ltChGNL
         aVHY/Gxpr4EmUfrkedHcfax55iO8toWtVIMAvwvZD9YKY9aBqEUm3LqmleZGEZ/wL1Wy
         x17w==
X-Forwarded-Encrypted: i=1; AL+hErFPXeNX76bpcQ5ltE2cJQL6DEmILTkRvOu4FF0PpOsGCJRQWn0ygNrCqnKMYaMTyMYfXvwynlU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3CcdyIg/tz9sdDd3wvur7FDu0zp/TRRStssSE0aCaMRP7YV+j
	Fy9km1p8aKb+FYlOezAfyHVvrmn1DmLTEAirdPJDD60XAyRG8uUAwQFc
X-Gm-Gg: AZFdTZfIF2jYhv0/sqnVRU16d979oKnmUMkRUn3wfrre+fGJnV+n2lNMK74Zo4j8n+U
	Yy0r0Lp0voi23hpmE6jQfT+yEUhVwtYmT0N5UY+9NHUG1kqIAcVidBIwF5XDO3gL97fieByB+6E
	V6VAhsdXZ6QgJ4KQkE5JTsOBBsnpMd0U5XVGuwQDlmn7GQhLroeDQv8Qp+tY7uBGomTMRr59MD+
	D2pOWCNBXLEFf/jyqiZwESEjuksm19OFSxQBN1MbAL84P/uiJ3qSRbovpr2yDLMhMp8/bqWnAf3
	64L8UeoFyuxxcBnLQIqUjsSMKY86b8pnPlH1xorJK0Zum9avm64ttwfiXrFBIOvqPozFUU/0tvP
	xbOcCChaVMzs70tu/E8wlFEgNlcF6TGA3dHsAMxyMkpwP4XQhL+wIJ1KkPJKTvIlacxZiJSL19z
	jB7JGByPp4iuDtN6rk1JhhfIplQvXccPRE43DW/97yI8txpopiOJldwNd8VL+/xJ4PbFEYNsw80
	OTiFJ5LYiUb0+NjprPezMmfoYoxMiCg5n363XdQbKgrTvWpI0W8lolzjIR5g2Fp8t8D7VUczWX9
	iYyOopBQPy528kGuMY++4bP3XvhlI7MxZcWlXuHs+DQtCNj/zzHUvNmk6J0blTsAmoisu9+Rz3w
	=
X-Received: by 2002:a17:90a:d64b:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b86f5037ebmr5568715a91.41.1796907973337;
        Thu, 10 Dec 2026 05:06:13 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm4024901a91.7.2026.12.10.05.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:06:12 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Thu, 10 Dec 2026 21:06:07 +0800
Message-ID: <20261210130607.149402-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210115704.148916-1-wujianyue000@gmail.com>
References: <20261210115704.148916-1-wujianyue000@gmail.com>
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

When the reservation owner cannot allocate a HugeTLB CoW folio, it
unmaps that folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED
on those VMAs so later faults fail with SIGBUS instead of silently
replacing their data.

A VMA split copies vm_private_data before it takes the file rmap lock.
If the owner unmaps a folio in that interval, it marks only the source
VMA. The new VMA can cover the unmapped address without the flag.

The same problem occurs when mremap() copies a VMA. The owner can unmap
the source after the VMA copy but before the page-table move. The move
then skips the empty source PTE and leaves the destination without the
flag.

Both races can cause silent data loss in userspace: the affected
address remains in a VMA without HPAGE_RESV_UNMAPPED, so a later fault
supplies a zeroed folio instead of failing with SIGBUS.

Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
move_hugetlb_page_tables(). Both helpers hold the file rmap write lock,
which also protects unmap_ref_private(). Copy the flag before completing
the split or moving the PTEs. If the owner unmaps the folio later, it can
find the destination mapping.

With a widened race, both VMA split and mremap reproduced the bug:
after the owner's failed CoW allocation, the copied VMA lost
HPAGE_RESV_UNMAPPED and a later fault returned zeroes. With the
patch, the same interleavings retained the flag and the fault
delivered SIGBUS. Successful-CoW controls preserved the original data
on both kernels.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Cc: <stable@vger.kernel.org>
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
v2->v3:
- add Cc: <stable@vger.kernel.org> and collect Acked-by from Muchun Song
- Link to v2: https://lore.kernel.org/r/20261210115704.148916-1-wujianyue000@gmail.com

v1->v2:
- incorporate Andrew Morton's commit message additions and vma_test()
  conversion
- drop "Based on akpm/mm-unstable" from the commit body and update the
  comments to explain why the flag copy is needed (Muchun Song)
- Link to v1: https://lore.kernel.org/r/20261209004300.110088-1-wujianyue000@gmail.com

Based on akpm/mm-unstable.

 mm/hugetlb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 8f8d141221cc..0c9e6a255ae4 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4978,6 +4978,14 @@ void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
 	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/*
+	 * The reservation owner can unmap a folio after vm_area_dup(),
+	 * leaving the new VMA without the flag that makes faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
+
 	/* Shared PMDs require a hugetlb VMA lock. */
 	if (!__vma_shareable_lock(vma))
 		return;
@@ -5360,6 +5368,14 @@ unsigned long move_hugetlb_page_tables(struct vm_area_struct *vma,
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move, leaving the destination VMA without the flag that makes
+	 * faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {

base-commit: 9a61d561d80eec95728169967f5f4531755f1e41
-- 
2.43.0

