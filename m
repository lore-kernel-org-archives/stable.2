Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515821;
	b=DQ9riNgzaIKijAyAhEK6T/lYPOKA3Ig/dD5ZBLGNIfTrSsWuvREmdGijQ5ddCgTdshnI
	 dgj4OoztXjqDlpsPCyoWcHNBqe12CaAFQy5dT/bPA2u1dpO1jHAhLWFyP72p8c3sMkIOp
	 pogWHtXeF4kR860Bc3rBWq2MUpyl2IQ3IQZfMQPbsPZAkDryBKKc6l06gJoN/yBKT4gyU
	 cR3gihmdmM5vPOTKp9OAMd3hkq/wOQpRWbBvd4l4Vzud5RrdJpuHP10RHl15u4QPaQU9O
	 yH7GjRMS4eEOul1Rcg0wGCoqVD0ikeqLJ+KBZAXnvoFmBJEQc7jY1xKiubHrv9kD0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515821;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GB9UcLD8NB3LEuRfNEfclZBOyr2qDqppPdPmJKwJobM=;
	b=DFKWDaKUvH2rQsnnQYstNZ2J68oyuHhCyG9sFAE3Zt7OcTn82U/KSbB+sFCVBtRfgryb
	 W65nPRceWvvOe+xIdk7y4US0kCJ1+1Q6oqeks3B1Syzr3zttb2wKr9baob3qhM54D1Xhm
	 a5F2ilLUCGdRxxASlG2S03mUl4dwU9GHXeJUTzUdw4Y7H6w4pvyrMr15/dtPKXk25EFKL
	 8plkVrtdtFamrVtHdKkwATtPf1/Hj6pslgCo3NpDZbQgKJoV7u/zvn5BoD6yXm+mKrlwq
	 P5O6IWdgxhu0cp6EqFOUs5Es7FyLJNDHvNz6+7ksVqvtYrg1p3DfumeQEE4T5J/sw3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=j3SM5UPx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3597606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=j3SM5UPx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 485271476;
	Thu, 17 Dec 2026 05:56:57 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8D8903F632;
	Thu, 17 Dec 2026 05:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515820; bh=ByvVK+i/ZZ5b7jMy+9f66r9NPT3rllv9CIxdnz92aMs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=j3SM5UPx+tBQyd0+YB69cDPelbt0hjVGdNLZdgLayaG/RDbzdlvGTT/Lbn2NCc0O5
	 v6ruFqmqV9wM3s9u3YlS2/ElkK/OjcPbe2iGVFmah552F0o7owT5gDkKgphDB+txf2
	 roBd9C57j5cDVTxCJDnwFEYRAC+YvLbONVctpNp0=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 17 Dec 2026 13:56:42 +0000
Subject: [PATCH v3 1/5] mm: gup: handle fault retries in __mm_populate()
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
Message-Id: <20261217-infinite_mm_populate-v3-1-240e400d76e4@arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
In-Reply-To: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4868; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=ByvVK+i/ZZ5b7jMy+9f66r9NPT3rllv9CIxdnz92aMs=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+ok0SLr6AJX198nXWz/hjabQ0z+gGFjdKZTt
 7osEtFFWqyJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqJAAKCRBt1cPRWsUx
 M658C/97Acgsb5JrSWiWqQVFmzZdK2i6GgPoIvS7LV+9UxmNS13TpLkDQ9MbtkeYmmfQ8xoBe97
 HMKy7YeHa4Z+UUkcoW4W7mBIttypLu+2E3TH2uFCZ0rk73xbDBx7fGQSOjN4t5NJLrRxGP897jr
 BiMvpPeeKsMRFC3NF4kGE9V4lqqjiyvVkqdpKtzXYzSM4t/wzKxJk2QyY9gDm0oesgnvb9OuSN0
 UQjb1fdNvR9lX9PhqaxcnJPA6Zf4em1yZO5cwtWGgaqxFG6oaEgfscnj3/Dryrmqnxpkunq3YPy
 T7SEna8ddHRME5p/Rrohv0lXV+RkVpT8XADeaUAHIq7iNba5u6oPfkpbM0K0a2Nc287NSt1XbGG
 8sDESMDs4TCc/KRWA3cPqlGCX5VwoOfZ3Dx5l3cN1Wx136RBko7GGssWHmIKxHa1fa5VAYaOJqb
 vbz9hYrwPRPD6PMQgTcTDbS+KvE9Du6RsmbIukQleT6KJWmVI+sSPs8t4NwSMVHyS2F3I=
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
 mm/gup.c | 38 +++++++++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 00e61a5aebcf7..035fc97c6a5bd 100644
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
@@ -2028,10 +2039,13 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 	struct vm_area_struct *vma = NULL;
 	int locked = 0;
 	long ret = 0;
+	bool retry = false;
 
 	end = start + len;
 
 	for (nstart = start; nstart < end; nstart = nend) {
+		unsigned long populate_end;
+
 		/*
 		 * We want to fault in pages for [nstart; end) address range.
 		 * Find first corresponding VMA.
@@ -2050,16 +2064,26 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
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
+		 * After VM_FAULT_RETRY, fault the page again with FOLL_TRIED
+		 * so errors get reported. If the VMA changed meanwhile, we
+		 * populate whatever maps the range now.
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

