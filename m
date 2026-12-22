Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945794;
	b=2AuC3MVAaT2BGqXPiWRbAa7kJosuqBeeH5mZc152F6O8JK6db/hrXM95PJCTXz18PKVs
	 HywpKhwyGTjzerkV+i3KhDqaqneQCYzHdhUcxNWKmRDT6GEr5EWf0MPTAg8GFAtp33bI3
	 GbP/+IQfNx1vnIx5MUAqXnof946LIHaWMjfolOFIjvXbK6ZTfjRgzUVAmRr3PlHx+NeWT
	 zPxqnZyiHGa5Yg5m8+2XG5nMGYitjTfdeMejFil2SzYspnPYAzD4XKxwnDSv+3U0ZmGqS
	 /JuQM+Q81BNRunsTrBuh+9sdjGxl1sN2+PK3/VTnUZBhzvgh8elLghtiBhB56xlAT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945794;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cNOkLutwrv5boP0ENWtAKbCM8UAYiqEWP7Ja3/SFxoo=;
	b=P8eLGhfxfwBKINDKyfVWBlJFHeC0K2l/TjHNhSZMScXhxqIh1lymdfJd6ihaW2zbYHOr
	 as0bj9nMZvVq150hIA+wTnBvSnxIqsAwsPsoNtHr5ofzvH2ZbZ2MlmnLJKzl9KlAVoyFT
	 cJkBGB5Jhk0yUzVTJmDjRUOMUZYl+kTB7CbLZymbdziQjeEbv+VYdTcTy/Uir1UUPa+r+
	 sTh3F2PRsM3nPB4Y6zH3F3fFhPTmCBkSkJzPU4U/CE/7KMo9InknAH0A5BNDZHXFrNs0R
	 VSFqrw1s1vWfpEjLiltyX4kEfVWc8ydJXH53MiIW1zbqilOKIf7Cuw90669HXbPCjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KBogwRQw;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FE1606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FE1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KBogwRQw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945794; x=1829481794;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=cNOkLutwrv5boP0ENWtAKbCM8UAYiqEWP7Ja3/SFxoo=;
  b=KBogwRQwTssiaZXiCkrzZqzF2TH0+KYXSgeUKmP0gldgfzZz4OL00u1a
   WO+5KVlfHi1+p996jZg+JOznMccGI/8/lyEPT5khv85SlCi+HsJVRmO8R
   QS/SrpMaKSa+e0MopXUuQjHRlvi1KUpkUXuul1ANIwvZy56jjIuj+DYAy
   ysPrtYU/2iz+bojSwsNoZjfZfjYOaSS8hMJCudL1YU1Lw6Tre+fVJ1WNq
   1l77qzcAUKCc5L5vi9M3Ii9ZyTKGfYmNXPoGiY/0Rqg5ME0pvYk5JW3mv
   S1kQQvW0ZU/msrhBb2+TZE4lt6FnDFD2V15vRmWje+hHI5qvNOzINdXoj
   A==;
X-CSE-ConnectionGUID: 1u3NFt1fR9yFjwqL/s56iw==
X-CSE-MsgGUID: Yzg/qNOVRX6Ow9b6rEQy5Q==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37752576"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:23:12 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26691]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id c23faee5-6138-48b0-b392-28ddcee0e552; Tue, 22 Dec 2026 13:23:11 +0000 (UTC)
X-Farcaster-Flow-ID: c23faee5-6138-48b0-b392-28ddcee0e552
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:11 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:10 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, "Jose A. Perez
 de Azpillaga" <azpijr@gmail.com>, Pedro Falcato <pfalcato@suse.de>, "Bjoern
 Doebel" <doebel@amazon.de>
Subject: [PATCH 6.1.y 3/7] mm/gup: limit pagecache folio refcount when grabbing references
Date: Tue, 22 Dec 2026 13:22:21 +0000
Message-ID: <20261222132225.1175764-4-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit 2d9bcd380585abc436f055fbb618b34f98882004 upstream.

Let's add __folio_ref_count_over_limit() checks in fast and slow GUP
before acquiring additional references or pins.

Keep it simple and use the check for all folio types.

Also propagate try_grab_folio() errors when grabbing additional
references in __get_user_pages() and in memfd_pin_folios(), so hitting
the limit returns -ENOMEM instead of -EFAULT and -EINVAL, respectively.

Keep the existing invalid-refcount warnings.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-5-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ Backport to 6.1.y: based on the linux-6.12.y backport of this
  commit; the slow-GUP check lands in try_grab_page(), which here grabs
  refs directly instead of delegating to try_grab_folio(); the
  __get_user_pages() and memfd_pin_folios() error-propagation sites do
  not exist in 6.1; the nommu path also routes through try_grab_page()
  on this tree (via the FOLL_PIN backport 7b1a78d09f139 ("mm/gup:
  honour FOLL_PIN in NOMMU __get_user_pages_locked()"), already
  released in 6.1.y) and so comes under the check, matching upstream's
  coverage. follow_hugetlb_page()/follow_huge_pmd_pte()/follow_huge_pud()
  wrapped try_grab_*() failure in WARN_ON_ONCE() on the assumption that
  it only happens on refcount overflow; the new limit makes that
  reachable from userspace, so the WARNs are dropped and their comments
  updated, keeping the error paths. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/mm.h | 11 +++++------
 mm/gup.c           | 11 ++++++++++-
 mm/hugetlb.c       | 12 ++++++------
 3 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 9f843fda6a664..8cbce3091b464 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1145,6 +1145,9 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
  * to pagecache folios (!hugetlb), either before acquiring references or
  * afterwards with rollback if the operation is refused.
  *
+ * Also required when pinning folios without a dedicated pincount that use
+ * GUP_PIN_COUNTING_BIAS.
+ *
  * Checking other folios does no harm.
  *
  * This check is an approximation; we leave some headroom such that concurrent
@@ -1651,12 +1654,8 @@ static inline bool folio_maybe_dma_pinned(struct folio *folio)
 		return atomic_read(folio_pincount_ptr(folio)) > 0;
 
 	/*
-	 * folio_ref_count() is signed. If that refcount overflows, then
-	 * folio_ref_count() returns a negative value, and callers will avoid
-	 * further incrementing the refcount.
-	 *
-	 * Here, for that overflow case, use the sign bit to count a little
-	 * bit higher via unsigned math, and thus still get an accurate result.
+	 * Use unsigned math so even an unexpected negative refcount is
+	 * treated as possibly pinned.
 	 */
 	return ((unsigned int)folio_ref_count(folio)) >=
 		GUP_PIN_COUNTING_BIAS;
diff --git a/mm/gup.c b/mm/gup.c
index f209cfcb62add..dcab22dff3414 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -70,10 +70,14 @@ static inline void sanity_check_pinned_pages(struct page **pages,
 static inline struct folio *try_get_folio(struct page *page, int refs)
 {
 	struct folio *folio;
+	int ref_count;
 
 retry:
 	folio = page_folio(page);
-	if (WARN_ON_ONCE(folio_ref_count(folio) < 0))
+	ref_count = folio_ref_count(folio);
+	if (WARN_ON_ONCE(ref_count < 0))
+		return NULL;
+	if (unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return NULL;
 	if (unlikely(!folio_ref_try_add_rcu(folio, refs)))
 		return NULL;
@@ -224,6 +228,11 @@ bool __must_check try_grab_page(struct page *page, unsigned int flags)
 	if (WARN_ON_ONCE(folio_ref_count(folio) <= 0))
 		return false;
 
+	/* Refuse additional folio references or pins once we hit the limit. */
+	if ((flags & (FOLL_GET | FOLL_PIN)) &&
+	    unlikely(folio_ref_count_over_limit(folio)))
+		return false;
+
 	if (flags & FOLL_GET)
 		folio_ref_inc(folio);
 	else if (flags & FOLL_PIN) {
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 82184f16f2931..c54521b556a11 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6768,10 +6768,10 @@ long follow_hugetlb_page(struct mm_struct *mm, struct vm_area_struct *vma,
 			 * pages must also be present. The ptl prevents the
 			 * head page and tail pages from being rearranged in
 			 * any way. So this page must be available at this
-			 * point, unless the page refcount overflowed:
+			 * point, unless the folio refcount limit was
+			 * reached:
 			 */
-			if (WARN_ON_ONCE(!try_grab_folio(pages[i], refs,
-							 flags))) {
+			if (!try_grab_folio(pages[i], refs, flags)) {
 				spin_unlock(ptl);
 				remainder = 0;
 				err = -ENOMEM;
@@ -7522,9 +7522,9 @@ follow_huge_pmd_pte(struct vm_area_struct *vma, unsigned long address, int flags
 		 * huge pmd (head) page is present in the page tables. The ptl
 		 * prevents the head page and tail pages from being rearranged
 		 * in any way. So this page must be available at this point,
-		 * unless the page refcount overflowed:
+		 * unless the page refcount limit was reached:
 		 */
-		if (WARN_ON_ONCE(!try_grab_page(page, flags))) {
+		if (!try_grab_page(page, flags)) {
 			page = NULL;
 			goto out;
 		}
@@ -7562,7 +7562,7 @@ follow_huge_pud(struct mm_struct *mm, unsigned long address,
 	pte = huge_ptep_get((pte_t *)pud);
 	if (pte_present(pte)) {
 		page = pud_page(*pud) + ((address & ~PUD_MASK) >> PAGE_SHIFT);
-		if (WARN_ON_ONCE(!try_grab_page(page, flags))) {
+		if (!try_grab_page(page, flags)) {
 			page = NULL;
 			goto out;
 		}
-- 
2.50.1

