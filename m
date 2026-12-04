Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386868;
	b=jTYf1rWxYlBNoR5ntAALRvn2epLwDsUhTgxwJexXTLtsBO5i9PzKav3QGFemSr87orLR
	 arKRebgwkKtNRhbPcx8Drwh18mAG6DvdoQF34+XYot3kWbmudoWsY54sC/iAEWbZ4LhL7
	 N8Auj7zPAlSN97P2dXK+RY2SHLLcT296w2hI8rOq5ckbRLZKttIehcCOAvvEfE1WD0Vb4
	 4YKrgfeQgzDjnf7BD0NSdLc/00i3d3hmGgvQQ6b3TeWOLmk5T8rczEHfn5Eb1KFFWlZWi
	 Boyux4xu3kRtsoVESTq+Y8nAuW7LvWrU2vzHCwZMsq5qcWwX0m8FGSPL3d+I/hqV78Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
	b=yJdVte+Y0Antci/SUV5l0UP75kIHxdtd/SPHJ1eg35M9/CVe8KqhOVuhQksJmvw9Ora5
	 dU34Fm8j/L6vcZLloZjAIrWc+CYeaVs73yGkSVaCnVDBxkk0T5u2Rr+o5K62Mg7lQFN7m
	 +wn2l6a1ZsXfg4C+z8AtGY1Ep+CqhLVGTa6jhXMwKcxkQS/puP9HWQ4/hYohJuVVQoS8/
	 anuid7sbwPMByrQW+KgA2YVLT0gkuyGS59wbN7NhlGPDzvaqcfFhk5UKN7ocz2zlVZZ13
	 PNo3LOMgSZBJ8lugn5oXbdg+5MA2Xh4p6zlsZAetKdWLfF4Bs1w8VXUn7tA13jaWhKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GIrAXYE6;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844E3606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GIrAXYE6
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso516616c88.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 04:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796386866; x=1796991666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
        b=GIrAXYE6nZjO4kmFQ5svwZB2fIgesh9WZarEkmrkhE0m1z7YpPzrQaNX5dstcSfKZK
         CHxJQ6NIw6jhlN0QjiE1MEY9372YJO2pL1bCPXMkI+aqggSjG6CGiC/MedpHPuyhkzDH
         uuFOkRm5ThWsDF+lrHJfhgHiLkiZo4f1dizz2zYl3aCF5f9zHpwQa9ZtlI33WPr3aN5u
         IxG4cBwgrGTXRtYIpV+909GUTofujDQnC4GB3H0TLZOnMbnMcqg49OVWl0sMuPh4KAH/
         BOH5xePppfg3B4RunUmlWbM460+kCxmxVFreZUUXTat/ocTJMcjj0U3nDsQ3AwRne2d8
         oKgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386866; x=1796991666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJfh0wTn5hHcaWJ+l39LgI/x4Rsqt+us+n458JjoNa4=;
        b=hAu8MzcoaxB6QrcY2FkAZJrd6wwaZs26ncDFk/s4T1L2qRwGzIsk7+GP3UnO3ctl/a
         VdyL3sbxM6FEdijwnkfPcgplfeAA9+zDOm+GWmGFdpMdXy4TKPfMXCpTHFWr8gLyFzz+
         UC3eTu8OlKzJdm6uiu5fYzlnE1WQ4wtgo3kM089MNePf6dQ/tbqjB+rH6/xf2yNi7cSw
         xYW/Fr5Z+uyLlaXfRpq3OJrhBe8OP1xPsFRnnRZ18K2hJN4BGFNsHYHhbpWbfRTVvkkt
         IBB8/8978+/BJzIde+n8ITZw9W1LNtXiMNheTJ5TwuP/hqHf9oZ1ad89tWzeoUc5ELpK
         68dA==
X-Forwarded-Encrypted: i=1; AL+hErFFgvL8Ixz98stRmxgKIvWi6GMb/zdssCdOFKCMLzUNGcgfc1y+Nz8RmgB5j0hEQgzehIfrqqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nLn/mz11BIyLbdrapmcPyQk8uNuMVJABy2uG4pk4SABHKdB9D
	zqgyrojR1+gcrihq+eJPa4IpbwGzcnB+mVGhB/f/deuhfhJYVMVadRDwTCezYfc0MFs=
X-Gm-Gg: AZFdTZd/RGgohosAoOV0fD79wRaLYB7eM9th6CLHGyuVYvSkCjIGncMk2aXG8IAOWrE
	ywqoRqOPm1dGgCl9620Z+UxEMYazhkn42bYvSURE3Atfc//5NC+6lLWcDUqlxdYbIMfxkqkWIC4
	CSq+G8Z0GC2xOS2Mhn5vJkNzbp5GbliPYVGoRmNP3vlgOYHvBawAewDW+ycrXiKSWf7KpcyajDs
	GF9nsuF2BxDsWzSNVCvIcgA2ORQTjnzv8uuhbbd/nnYJ+1P546mdw0DMj2FKxeOzX2bYwMK3A4v
	U1gg++x/fwKAjAoIuiY1GMcbwlhDcEJqY0k6YTH2Mf2IfzN8m3Alib1ARfi4u95teWBtqzqLC52
	czaES2JoIJS1KR/XITcOAv9449BgmPH2xBJRTtF65zjyrX0Gp/NTPGzmc8TQL0/iReaLJ2r+Wei
	sv1uJB9USZEKJ+HDsCfmW4DT8LaiJVRAQJh4s3lWylSGd/RmaLhAQSG2qiAoa4u//u7F1nqUNWU
	5+4Rg10DR/Wc0A63ezOTF56NUjgaeq4luOgXq7AgxGhFQe0EgoHwpIbHXUIBZN5/aT8a2lGIPEQ
	sIs3nILIq6D9R9KBZpZzuxDE3cndJekBNSpfqdjFqTa8/1c+ryVS1akpuKFtIoMWruk=
X-Received: by 2002:a05:7022:b1e1:10b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5d706822bmr1672578c88.1.1796386866245;
        Fri, 04 Dec 2026 04:21:06 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm7111979c88.2.2026.12.04.04.21.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:21:05 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Joao Martins <joao.m.martins@oracle.com>,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
Date: Fri,  4 Dec 2026 20:20:56 +0800
Message-ID: <20261204122056.85384-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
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

folio_clear_hugetlb_hwpoison() skips moving HWPoison state from the head
to raw tail pages while HPG_vmemmap_optimized is set.  Batched restore
clears that flag after updating each folio's page tables, but defers the
TLB flush until the entire batch has been processed.

A free folio can be selected for the batch before memory failure marks it
HWPoison.  If hwpoison_filter() later rejects the event after restore has
cleared HPG_vmemmap_optimized but before the final TLB flush, the cleanup
path can write a raw tail page through a stale shared mapping:

CPU 0                         CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    hugetlb_update_hwpoison()
                              hugetlb_vmemmap_restore_folios()
                                __hugetlb_vmemmap_restore_folio()
                                  /* Restore without a TLB flush. */
                                  folio_clear_hugetlb_vmemmap_optimized()
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_test_hugetlb_vmemmap_optimized() -> false
      folio_free_raw_hwp(..., true)
        /* May use a stale shared TLB mapping. */
        SetPageHWPoison(raw tail) <-- writes to shared tail page
                                flush_tlb_all()

The raw-tail write can fault on a read-only shared mapping or corrupt
metadata shared by other HugeTLB folios.

Serialize HWPoison cleanup against vmemmap restore with
vmemmap_remap_rwsem.  Hold the read side across both single-folio and
batched restore through the final TLB flush, and take the write side while
checking the optimized state and moving HWPoison to raw tail pages.  The
state can then become clear only after stale shared translations are gone.

Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
Cc: stable@vger.kernel.org
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/hugetlb_vmemmap.c | 8 +++++++-
 mm/memory-failure.c  | 2 ++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..66bfd46de289 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -382,6 +382,9 @@ static int vmemmap_optimize_folio(const struct folio *folio,
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
+ * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
+ * the lock must remain held until the final TLB flush.
+ *
  * Return: %0 on success, negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
@@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	rwsem_assert_held(&vmemmap_remap_rwsem);
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
 
-	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
 }
 
@@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long fl
  */
 int hugetlb_vmemmap_restore_folio(struct folio *folio)
 {
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	return __hugetlb_vmemmap_restore_folio(folio, 0);
 }
 
@@ -458,6 +463,7 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	long ret = 0;
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..32d13d216543 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2023,6 +2023,8 @@ static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 
 void folio_clear_hugetlb_hwpoison(struct folio *folio)
 {
+	guard(vmemmap_remap)();
+
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
 	if (folio_test_hugetlb_vmemmap_optimized(folio))

base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0

