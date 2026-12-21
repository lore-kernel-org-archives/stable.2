Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854171;
	b=acdbgEqzxXwG9FxHXbAX/PxByWx4Y9Rvoc0pU3AkHW7IaLoYWtp/x8l1Wn1CwONEjuVw
	 4eKS6jx7Mb8LWQ07vk6zGb84rjtuwTjnJlOnq0x2VOnDj8aR4oRd40WOjhF3P0OqWQxTD
	 kmayh/yillsLBVvKryb/FGwTUVGEeg6eX/xgsNA/O+xCJdWgfWcrxR1AMAyLcAZh6gr56
	 2SBOJmgKDJPVEGzy1csDRWu/i5QumyzCJdjKZ7ZTi+k0cYRtBBXBJO4lCm3DK/3OqBcby
	 VgHpNgc5oWrZoecSKQtPmQghz7nVBwtbjwwxhh//T+GZh3npHnjxWZaKua85A949pEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=h2krvFLCepAm7OFJx9qxmQhJPBaWbWw4+L5aumlamSQ=;
	b=w9N2xjiIOVoWPT+LaX0SxM8JUNtki/J3PEPuJy56zZFCFa06Hjv2eUNDextE9o5dJ2sz
	 yZKYyTSBkOG9KzNy96AMB5/jXChQiIqltbZSkkHhwgZjyuLJIUAboGk8oFy8ctrEM2kve
	 Qg39dHLwQgk8V70T/SdDl5PzdesVZZlzvY/m3MuDvlj0erDX8Rf4Vsya+1JuL+pVF/aEB
	 Nol3K6F4qy1jL45xz+lt9jQgVCARu4gBE5PmSpThsXA2/I+iZzlyso+kQHwcHsO4wLQtc
	 j+4vIIEblIUt0WAk0BeefMhl4vjHBLxosEEC9CqUeEy0v4na2P/HsWcXz+jNxG3oE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RCpq35Ya;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31587606A683;
	Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31587606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RCpq35Ya
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854171; x=1829390171;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=h2krvFLCepAm7OFJx9qxmQhJPBaWbWw4+L5aumlamSQ=;
  b=RCpq35Ya2urLUoDRvt/D4t9zeSWxgBQxEtP3j5U5ayW2m9x6yXxe2FMC
   jVUwdPgrdS4RrwVHUb+SYBcMlbZyjB5FjiZt4OYeQ3wwEtIMh5WjCr4kY
   AevISofE1VsDOIXFOWtFNIbEmr8fEc3x2aQGKrnTNN6sZY1OojtLkRVcT
   cJ3AI55pLAALEmXjc60CMIlC6DWomhHcwlo69+kHwROnBDHB9r6Mooxf8
   q5QNN5sEgqevwlQ73Dp7XfKKGPqJHSnItqsOvxCwpzXFAn27V8WqTqTPW
   GDChYX06Z4ETf8ln7nx9bxFlEhlpwfjudSre7T/ozvI+uGfEEWkIyFvkf
   Q==;
X-CSE-ConnectionGUID: Q+8XbXjLSfGCKvOdwaF7vA==
X-CSE-MsgGUID: MWqFB+96T5uNFa6B8AIi+w==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37573205"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:10 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:2636]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id f4cbcf2c-d83a-4508-8480-1b12869a7c1d; Mon, 21 Dec 2026 11:56:10 +0000 (UTC)
X-Farcaster-Flow-ID: f4cbcf2c-d83a-4508-8480-1b12869a7c1d
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:10 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:09 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "Jose A. Perez de Azpillaga"
	<azpijr@gmail.com>, Pedro Falcato <pfalcato@suse.de>, Bjoern Doebel
	<doebel@amazon.de>
Subject: [PATCH 6.6.y 4/6] mm/gup: limit pagecache folio refcount when grabbing references
Date: Mon, 21 Dec 2026 11:55:42 +0000
Message-ID: <20261221115544.3245732-5-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 2d9bcd380585abc436f055fbb618b34f98882004 ]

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

[ Backport to 6.6.y: adapted to 6.6:

  - __get_user_pages() keeps 6.6's foll_flags local naming in the
    try_grab_folio() error propagation.
  - The memfd_pin_folios() propagation hunk is dropped: the function
    does not exist in 6.6. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/mm.h | 11 +++++------
 mm/gup.c           | 28 +++++++++++++++++++---------
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 5e55c39c8e8e5..1eca81045ed20 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1456,6 +1456,9 @@ bool folio_ref_count_over_limit_slowpath(struct folio *folio,
  * to pagecache folios (!hugetlb), either before acquiring references or
  * afterwards with rollback if the operation is refused.
  *
+ * Also required when pinning folios without a dedicated pincount that use
+ * GUP_PIN_COUNTING_BIAS.
+ *
  * Checking other folios does no harm.
  *
  * This check is an approximation; we leave some headroom such that concurrent
@@ -2001,12 +2004,8 @@ static inline bool folio_maybe_dma_pinned(struct folio *folio)
 		return atomic_read(&folio->_pincount) > 0;
 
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
index 05b0a06623dac..0267be23e8bd1 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -71,10 +71,14 @@ static inline void sanity_check_pinned_pages(struct page **pages,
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
 	if (unlikely(!folio_ref_try_add(folio, refs)))
 		return NULL;
@@ -139,7 +143,13 @@ static void gup_put_folio(struct folio *folio, int refs, unsigned int flags)
 int __must_check try_grab_folio(struct folio *folio, int refs,
 				unsigned int flags)
 {
-	if (WARN_ON_ONCE(folio_ref_count(folio) <= 0))
+	const int ref_count = folio_ref_count(folio);
+
+	if (WARN_ON_ONCE(ref_count <= 0))
+		return -ENOMEM;
+
+	if ((flags & (FOLL_GET | FOLL_PIN)) &&
+	    unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return -ENOMEM;
 
 	if (unlikely(!(flags & FOLL_PCI_P2PDMA) && is_pci_p2pdma_page(&folio->page)))
@@ -1217,18 +1227,18 @@ static long __get_user_pages(struct mm_struct *mm,
 				struct folio *folio = page_folio(page);
 
 				/*
-				 * Since we already hold refcount on the
-				 * large folio, this should never fail.
+				 * Grabbing more references can fail once we
+				 * hit folio refcount limits.
 				 */
-				if (try_grab_folio(folio, page_increm - 1,
-						       foll_flags)) {
+				ret = try_grab_folio(folio, page_increm - 1,
+						       foll_flags);
+				if (ret) {
 					/*
-					 * Release the 1st page ref if the
-					 * folio is problematic, fail hard.
+					 * Release the folio reference we
+					 * already took.
 					 */
 					gup_put_folio(folio, 1,
 						      foll_flags);
-					ret = -EFAULT;
 					goto out;
 				}
 			}
-- 
2.50.1

