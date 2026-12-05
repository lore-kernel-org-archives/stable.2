Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434380;
	b=CfGLV+BlK7Rw3I8MdunZhRcV954bFdHeGEf0Gmg0GAayFGcxgDicBSCGA5G2ajUa4U8N
	 G7NlguYp61dLkIHsUW/ESWYi6CMuOb3xppSze53Wufed6LRYsOVYzPpeWJ63R4W6phhDP
	 EQLLdlzUpbWCcLkmKxaql9b1GQZeP5CLVNxCiotOBg0mXUu1HJaLMnPueFuFIwY3jZX9C
	 2vLIOK9bbkuY3IQjzwcjmnOvpLkW8ac5zjh9HtnjZ23R4CmxIM1NMBrRFc/5c154bUOie
	 Ns5PnvtedCVZKFuqWD2O0QXx+VPst2qzMXmHE/qJgsDBgi1NS53igIetFHgoXYOC7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
	b=fX8YkVV4r4/XxUHO215PzVCfptWUTCUnpI19J88XXvA4hFFVBDmkBucNYgnipv6muEpK
	 yrR2fb229WfyqYCKUAmIMMA7zOkcRvOTZRHCOhq+DbSPM6FODyqq9s4Mw5wWvPMthYIOM
	 jxF1jP37lY64xOQc0jeUubI93l/nYklt0OQ6XdazP/ngfjy1Yaah4ubt7mI4BYntJW5vQ
	 F8S7bxJVT2chbBCifmc8DjhhrBcFoxhdiV76u0qle9x8zpsiA9Yt+0qdMvF1R3pDUN9dN
	 erVZFj8nOUFmXMezahtRvp4iFmMaR0QkqkwjT7NnTJsH8pnCbsWV5Hik3bD2xjOaH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IbHOrLVq;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE9B606A690
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE9B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IbHOrLVq
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded3aee68bso870406a12.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796434378; x=1797039178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
        b=IbHOrLVq+hyMkRsvqHaZonofJI8QaNsPAomZYLcXYZEbHraAL6FQC0Dxz6FWmmc7lJ
         nUuzsA+1bHW16GCbewD0w0XvneM6ve24RmpFEy3XC+83i4V4Pr7wl1srahshUF4/oxES
         ITK0I5ThzQh9F/MDPwR9I+XJrjeYKIMHlEj76bnDUl2SESEM8Nq5DKNNOzoD/0YmGPrf
         D+6qY6VP0NBDFJWMwcLteWAr5l1qCzQ6fur+L2zRTokWdFsfL80plwEZx9ykHqlHQB5Q
         aXzkC7LtNfk6Tz8EfLnvH4XAU6xfT3oTm8IcXDUzkN9otLDrMtLdGjEClRmkvgLQtcVJ
         FcXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434378; x=1797039178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LslYeC3nes6m79LFJOBAqjsPYCOtwy4S8jOWBpSjX/c=;
        b=lHxXQXBUbFKL/BrU5LpAk6SRZsZ+oUIvThTV82uDMxf4iLgdDhsPpS+Cj7ij2cNjGk
         +Zbu2itBXQ9yWrWgPMWWAQ3wm9X21TPgRqWxPuc1rdYOj/VFZPdJ9EfxSO13vLGVmd6d
         8eazvK9FzGQBJa3uS0n6RUXmRXiYMjVgszfi3wYKhzQUmY2bFDWUyxCRE/KDdMUGCfL8
         HoU+JRaXFdSCwW749qQe9la32r63iXrFgqM9EXOjtabrSYVX24fp8IEVJndY2r5pDKUA
         QUQOAYhh2K0OQDIQPPKLFaFKFWb8JN4IMRh+AOMidhC3jGgIZCAZ7WeHLfRrFFqOjh8g
         dK1Q==
X-Forwarded-Encrypted: i=1; AL+hErE7ZHTSuB8MPgwecCZPT0KWSKgtdHmTJUP6qDGmvghWTkUHixT7TJ5N24W33/wYSdkMFmaLDO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt77KZnjAA1CqLjtHRHkqoIh+E+ot2jCVttMZr0DWVs+JTB3e5
	7b2e3kcN33q+KlmzlNgSvDIN2m8UHvigrF++bljsVFpRYSfYd145VbPJ9KwvrqP3QBs=
X-Gm-Gg: AZFdTZd43v0+XNWivgTnV/wRbSY/tX2ARr1BurwU9vyNINf+gTtNXPjA2rEv24GC4rE
	qiohYbKWPtvETVNb2G8p6BRFd22rEVFl9HMDfuEwZT1sGj15aCtMgloHwzTGDtcbzVS7j3UC6ug
	GgeZ87ryF2Rew72UEu3qhcOjCSar4SAd6MN5ZenTR6ik4+ZNB8n7BDtBurm7EAv+4LygxtTYazK
	NSThP2FYyUWF9D+F89KgwzBRRKxkKwfTLx66Yww/qneB0y/Bbp80xtJy4hwQaxrZyvHPfK1zmno
	1ynM2a8sRSwWWOYoURt5V0AOdVqkyMJw47Bkwx0MqCHUzy1G7KyT+CHsuDkNU3v0oVI+IDQk7Hs
	J5armAdjRPQVOzzvFkUENEtIYB5sbBGqI/fqRnyMWiifxpHgmz6gEoZ4U9RP56p/JbvFHE9hMx3
	EDDz8tVpW4GvUuULrxBISlODX2uQyfZGBILLJeJ71W+kzjkT5tCgjALBHf98Y3jn7j+DBycYPb+
	GSG6znpAAuaJDwXNDK8Dacty8zjgvCamrAXUsb4LfCfoxysdbJw53ExUZx2ColfX+9eZme9kWEn
	SiWJtvvCFw2UkMto7tvJF1Yt+A04mMOKPJj7g9MLlyZOrEY3psw=
X-Received: by 2002:a17:90a:d64d:b0:3a6:e159:a229 with SMTP id 98e67ed59e1d1-3b5cbd1e2a9mr4965301a91.49.1796434377736;
        Fri, 04 Dec 2026 17:32:57 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db3470sm2542642b3a.33.2026.12.04.17.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:32:56 -0800 (PST)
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
Subject: [PATCH v2] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
Date: Sat,  5 Dec 2026 09:32:46 +0800
Message-ID: <20261205013246.18791-1-songmuchun@bytedance.com>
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
v2:
- Take vmemmap_remap_rwsem for write in try_memory_failure_hugetlb()
  instead of folio_clear_hugetlb_hwpoison() to avoid sleeping in atomic
  context and recursive locking on the free path (reported by sashiko-bot)
- Skip taking vmemmap_remap_rwsem in hugetlb_vmemmap_restore_folios()
  when the folio list is empty (suggested by sashiko-bot)

v1: https://lore.kernel.org/20261204122056.85384-1-songmuchun@bytedance.com/
---
 mm/hugetlb_vmemmap.c | 11 ++++++++++-
 mm/memory-failure.c  |  3 ++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 336b1405cd6a..18b9ad149347 100644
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
 
@@ -458,6 +463,10 @@ long hugetlb_vmemmap_restore_folios(struct list_head *folio_list,
 	long ret = 0;
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	if (list_empty(folio_list))
+		return 0;
+
+	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..4f313881e65c 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2138,7 +2138,8 @@ static int try_memory_failure_hugetlb(unsigned long pfn, int flags)
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		scoped_guard(vmemmap_remap)
+			folio_clear_hugetlb_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);

base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0

