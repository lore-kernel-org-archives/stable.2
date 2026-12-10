Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893727;
	b=GS1oBQ+/luY5vaKpbWOHCpk2h7FFDfLAz5n3umk2e57fZYoClxymLvTOCBLIPPd4UeHP
	 0Ip/5PGbzj3InFEVOo+BdWDZnw6ereUvwNfVFeV+FBftxKmTsHYejd2MEj9knTuO+mNe7
	 19VGpE8Nm7qCNxrCZRa1fVcZzfJf0Al0vzm+gTGfWSCkMMoRwvzw0mqPUxUrQ2O07eH7r
	 2504//8yCS8rykNyVMHy1dFietjz1Bk/0/XqmAHut7n5HQlvyJMz0eUttulCnATD3KFQp
	 UPId0FVXWeDXChB3ZMgyUQiwY4W3lzKrnwDOja7T4SOfNrYAWCpEaY/t6h2FdmY4BIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893727;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Lj8TMdZ4iRy9SFmierNKBF96i/cQMoNF80casYo1itE=;
	b=IfX+V3apiErnu7qS9rqTYXi6+jy6SzCkfX+fijBa7WwqZUOnPMzfrVNurMsXb2x2sDbh
	 +SGXFy4dwIFEYq1ao4Jat5wfo8bOfwxawIT3f6UcNRk6NLTKIMaTzIVcXnoHbI0nIJ2CN
	 ub9W2tOM1A2+SnjKiV9eP21QyKmGk679V86vBCdi9tTidEtnRmfCRk4lrQ4LKO8aQR2ih
	 l/1SdRSMI8RoIC9k4+Ym/0/Wg3mzmKwy4E1Lm1FjIoGgsN998XMtF4+VkmwqB+PlZ3+EA
	 MoCOYxntcRBNk+c+lVjzhhosNBhH2pQL8Lj8+Ab9iQAzRPe4Vqc+YKOuGqZd+Ru304A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HbkNNFCe;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8912D606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8912D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HbkNNFCe
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 312A51476;
	Thu, 10 Dec 2026 01:08:43 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 659303F86F;
	Thu, 10 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893725; bh=LgBPyJ/nwIxrW03gdnLUkRS6YZABC1DzwevMyL3k8yg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HbkNNFCeHleyaM6Z9xAB/Ok8Qai8jwmX9bNCWahwfNZrMgtdMHG4UW+qqWNyaeiG9
	 II57cq/95RK+MmFt7ktlqNb+oLjQ1yqc5zQcalq3Wixl09wdF8pza9WzaLyPFqfa+5
	 Vq2eegoJx6nVqJli7WQ2kX4YIjJ0vgKEf1meZNGM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 10 Dec 2026 09:08:26 +0000
Subject: [PATCH v2 1/4] mm: gup: handle fault retries in __mm_populate()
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
Message-Id: <20261210-infinite_mm_populate-v2-1-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5138; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=LgBPyJ/nwIxrW03gdnLUkRS6YZABC1DzwevMyL3k8yg=;
 b=kA0DAAoBbdXD0VrFMTMByyZiAGsabBbInhBQ8fzkY4VcEgxSrZs2CsYkwAerLk2dW4II4aCpW
 IkBswQAAQoAHRYhBC2D4JLdBTO4WHWknW3Vw9FaxTEzBQJrGmwWAAoJEG3Vw9FaxTEzL6cL/iSP
 lKDfFWi3bJb4KTIqOeVYKdAdq1ZJqM86QJNC+agFRYa0iBKUoyOTAdUonjSe+W7Ix9M6v+EKNgr
 YyDPie993R3NWmyvMSDsyTc2bwhaoH+pXf3h9Ag743xnkPPU+VhIA6EtYW5zjHocGzMxV8LTiXA
 GSv15u4/Mn3lDhp4R8YIrjp3/A5EG8bXMEEM8cLLEY1/T5u0PC73u0jcNG/iIg+QjzvNK4W0o4f
 NskkExX62aSNdt75ejQ0MCcvbjtop6SQp7ECNpFDd6g63YcTG9vbDNb2QbSv+TPODEcNEnNRIua
 +e+FmXOSCIZsU8HJbtrGYGgZ8i5BdORgPT1xlBrhWy0GNCT7lzLqZbmtQ/388eyobKtiE4zJPSs
 7NWoFxsVgAm/PVvYLvE+1/qpJqErNzHYYlPUvmOjtoNSyyx2WMjMeIyJpq4gA+ZV5f7zyUloSgF
 z+Es/fQ9bfxAxtoJyritskyZ47gYMkEgXAT7tvG8mc3ZzyEYP6yybywZCoVw==
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

When populating a file mapping whose reads repeatedly fail,
__mm_populate() can retry the same page indefinitely.

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

To address this, track whether __get_user_pages() dropped mmap_lock.
After reacquiring the lock and looking up the VMA again, retry a single
page with FOLL_TRIED.

Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")
Cc: stable@vger.kernel.org
Signed-off-by: Harrison Crosse <harrison@crosse.dev>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 42 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf7..077d2b7e71fc6 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1886,11 +1886,12 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 }
 
 /**
- * populate_vma_page_range() -  populate a range of pages in the vma.
+ * __populate_vma_page_range() -  populate a range of pages in the vma.
  * @vma:   target vma
  * @start: start address
  * @end:   end address
  * @locked: whether the mmap_lock is still held
+ * @retry: whether retry or not
  *
  * This takes care of mlocking the pages too if VM_LOCKED is set.
  *
@@ -1905,8 +1906,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
  * If @locked is non-NULL, it must held for read only and may be
  * released.  If it's released, *@locked will be set to 0.
  */
-long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked)
+static long __populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked, bool retry)
 {
 	struct mm_struct *mm = vma->vm_mm;
 	unsigned long nr_pages = (end - start) / PAGE_SIZE;
@@ -1916,6 +1917,7 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 
 	VM_WARN_ON_ONCE(!PAGE_ALIGNED(start));
 	VM_WARN_ON_ONCE(!PAGE_ALIGNED(end));
+	VM_WARN_ON_ONCE(retry && (end - start) != PAGE_SIZE);
 	VM_WARN_ON_ONCE_VMA(start < vma->vm_start, vma);
 	VM_WARN_ON_ONCE_VMA(end   > vma->vm_end, vma);
 	mmap_assert_locked(mm);
@@ -1952,6 +1954,9 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	if (locked)
 		gup_flags |= FOLL_UNLOCKABLE;
 
+	if (locked && retry)
+		gup_flags |= FOLL_TRIED;
+
 	/*
 	 * We made sure addr is within a VMA, so the following will
 	 * not result in a stack expansion that recurses back here.
@@ -1962,6 +1967,12 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	return ret;
 }
 
+long populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked)
+{
+	return __populate_vma_page_range(vma, start, end, locked, false);
+}
+
 /*
  * faultin_page_range() - populate (prefault) page tables inside the
  *			  given range readable/writable
@@ -2028,10 +2039,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 	struct vm_area_struct *vma = NULL;
 	int locked = 0;
 	long ret = 0;
+	bool retry = false;
 
 	end = start + len;
 
 	for (nstart = start; nstart < end; nstart = nend) {
+		unsigned long populate_end;
 		/*
 		 * We want to fault in pages for [nstart; end) address range.
 		 * Find first corresponding VMA.
@@ -2050,16 +2063,31 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * range with the first VMA. Also, skip undesirable VMA types.
 		 */
 		nend = min(end, vma->vm_end);
-		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT))
+		if (vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT)) {
+			retry = false;
 			continue;
-		if (nstart < vma->vm_start)
+		}
+		if (nstart < vma->vm_start) {
 			nstart = vma->vm_start;
+			retry = false;
+		}
 		/*
-		 * Now fault in a range of pages. populate_vma_page_range()
+		 * Now fault in a range of pages. __populate_vma_page_range()
 		 * double checks the vma flags, so that it won't mlock pages
 		 * if the vma was already munlocked.
+		 *
+		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
+		 * the faulting page with FOLL_TRIED, so the fault handler
+		 * reports errors instead of making us retry forever.
+		 *
+		 * The VMA may have changed while mmap_lock was dropped.
+		 * This is acceptable since this function looks it up again
+		 * and populates the mappings currently covering the
+		 * requested range, rather than preserving the original VMA.
 		 */
-		ret = populate_vma_page_range(vma, nstart, nend, &locked);
+		populate_end = (retry) ? nstart + PAGE_SIZE : nend;
+		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, retry);
+		retry = !locked;
 		if (ret < 0) {
 			if (ignore_errors) {
 				ret = 0;

-- 
2.43.0

