Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740940;
	b=QFvUZ85vtEeTNYsK4SWCGHCZzdjfbNnFov6tIrmcsXepkm+EhQ7l7xGhiy0UAl2aefMR
	 o1NT7Xwk4zcLLAXourraPb38LrzZdzttKWjH1dGowADYvel8OCYRUy0LpH7s5qxqkoW/t
	 UWPHahLPxSs1tIL0AIwOmbNUiNhOUeqPwKypdQ/+ZjxjX7D/lPM2NjQVZcuPtKa9XcK2a
	 zER8nF9X1w9TkXBt2r4SHm8Q6a186qMeeM8ySpUF58bL1/56MroLFXewK+BubDQECzGI0
	 9H4iOlCVAXKHO/tHj5iGyDeLR1sjNg7PlkzmtmKI78TQ518+qITep8galrKQKYrmTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
	b=4NhQ9hh5rsVnZotPUpPLttI+eWZcag3Pw477opmd9/VPtqAAy1whYHkMj07lymdE5cY2
	 xGAeBMz/ytPrkt1VXyP1stVYf0KSyAgKbGdXb4i5+fumJuMKair6uIM3gAXpcGGZ2J3jD
	 a8BsnfIAHCK57+4GWSu67xhiK18XVAkxVNOUPRnfxAL6gQyv4oh/A85qyojn6iwaqgyHU
	 vLbYX0im4MFQN9q5cN/+cEPDdyYwG4Ps1le5RXKpnu4MsSOIrCNX0GPZItnMNUtou5FSx
	 XjQ+pQYMjDY1Yb96Udc4qZh/dMUG3KUkrDTqo02Bjx67kYdXL4PJZDBHtsRqmD7L4ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUy2qs0N;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F89D606A681
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 14:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F89D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUy2qs0N
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2707589a91.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 06:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740940; x=1797345740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
        b=kUy2qs0Nu9wtwnrW5MK7FPrSI1oL9saFdDFzQ5B3Le5eyHT4XcdW9NEcITj+LXlekf
         mO7KAxf4kSKm7b6AemUCCTZNgbmUnvIqjlzY0sSO90u1J+tImorMjBdfeM2Fl8JwEQ6Y
         uDtc7zWKiqW04gHAgHBEGLs9e91Aiq3i1+onp6b+TYSOPDJ2kBMBLHXGcobcSoUl6GJU
         azzD0IxOi0+D1Yjipj0ADhXBG6lfLSIpPTTyj/VzTbjXplE6WZkJZFUBjlPVgLmZza+R
         0patQCvrRROMZ0aAj+aZcyC5GW4X6U97iWBAKuetPgwLfaYULJ1CgWkPbUlhQ3qagyNf
         pSeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740940; x=1797345740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
        b=UDGvRliYTK5/a3T3t1tAs9PQr0De5D/bMBVQnCWvOaSOsh3A55gLxCnqUZ2GswCh5v
         /Q0KRdEI/0u1qEovKy2EGIRqoV3NmD06ycOkl2kXCGkq/Sixmndxg4xkH0WEyVkkYoAU
         ij6Gdhb9pkeXpc52vmE6foHCiKMcfQirogID3hm4jnQov+foem5lFzqtfq+6OE6zE6KI
         bYuOtM1ZaL/du9E+blt6RFv64+pGVtHt60sdEe/mZj7c9NUKLN+UDGPdEUFDfz7Yaa9o
         pVxi7sdxWdWO4yO38XfjRvIhvYx3rV2x+KFjVKlk9JJcSPePiCULaXBR/qljLDCsz8Pm
         uCQQ==
X-Forwarded-Encrypted: i=1; AL+hErEraisHqFP1ACfYraIAGWa90wweCAoyKA5dvJJYtDjG+quAx3hdk2bZpszHKMkmNBRLncCi52o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFppaire3pwdwfwhoIIibLhapQ15hrtTARnGIwe/lATVnDjReL9
	j9x+/hwjueCx+mnkpxkpcdnxaUMi7OxL8BqzV6PcxK6DLrgW9HadWZSZ
X-Gm-Gg: AZFdTZe9NyuloKmdoomTiDAxAod8EMUnyOqGbKNZnYXq0QPrvQOUayhMr0VHvb2E9Pp
	6i5Eto2C18LoNvZHxcCOzQg9K/8f49DrVPmihiJN1KFC1umQp/YBvr9HQaYW4/kcrtrGjhkWsbM
	WRh4H3UIk3CYMLyqFDbNfccOWtgNktywbOdf+RYLQ3oYDNV/0Q3H724P29sUBOnKOlD7+92Y6/2
	8lk2uS1d9JrpwrMY5zRAIL9oSQjrDgyw9MpO616Z+AcN1iAMfNhZ4cPfmwDvui0E4xF12AyOsGn
	Z3PQUpRtdULw8m2e8gwhgKwF2C3gX+evFpWiXEMILwEVUA3n+fl39LS6Lv5xivbofBbbAVDBedM
	BowaOj68XPEotxKwi2LlODmgOpCXJxXJfGpw4GdZreOaqmP6Gsjvu+hEfXqqP3Ix/U7fMDaze4x
	Khb0lrp8/nSXdFPfjhUcTOEUJNftueBHHyDMG3Eu1fhrU29etIL+i/S8xFZrpzueNN6tup6DSMs
	60M5PQ6pLnqONBiS6U7M2I9rWCOWpXOp8X44wTa09GN9ZzPosOHX1AQcfmPYdH/5pbBKrYjned9
	LgLLB85U78tiUDDjSIBbSNKO+MoeM7bXmfT3jO+gL7+2mZALmcNpqm1sl4DL+LpjPg==
X-Received: by 2002:a17:90b:180f:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b5e0699506mr13050488a91.51.1796740939553;
        Tue, 08 Dec 2026 06:42:19 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40217sm4748835a91.9.2026.12.08.06.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:19 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org,
	David Carlier <devnexen@gmail.com>,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] hugetlbfs: unmap private CoW copies that race with truncation
Date: Tue,  8 Dec 2026 07:41:46 -0700
Message-ID: <20261208144146.611017-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When a fault in a MAP_PRIVATE hugetlb mapping finds a folio in the page
cache, it maps that folio, and write faults replace it with an anonymous
copy: hugetlb_no_page() does that right away, and hugetlb_fault() does
it for a folio that a read fault or UFFDIO_CONTINUE mapped earlier.

Truncation updates i_size, unmaps the truncated range from all VMAs, and
then removes the page cache folios under the fault mutex, unmapping them
again if they got mapped in the meantime. If a fault maps and CoWs a
page cache folio after truncation unmapped the range, but before
truncation removed the folio, nothing unmaps the anonymous copy:
truncation only unmaps the page cache folio.

Consequently, the copy stays mapped beyond EOF after ftruncate()
returned: accessing it does not raise SIGBUS, and the process keeps the
folio until it unmaps it.

Before commit fa27759af4a6 ("hugetlb: clean up code checking for
fault/truncation races"), hugetlb_no_page() and UFFDIO_CONTINUE
rechecked EOF under the PTL, so a page cache folio could not get mapped,
and consequently not get CoWed, after truncation unmapped the range.

Fix it like truncate_pagecache() does: unmap the range again after
removing the page cache folios. Mapping and CoWing a page cache folio
happens under the fault mutex, which remove_inode_hugepages() holds
while unmapping the folio and removing it from the page cache. So once
remove_inode_hugepages() returned, any such copy is already mapped and
no new ones can be created, so unmapping the range again unmaps them.
hugetlb_vmdelete_list() does not skip private VMAs, as it does not have
to take their VMA lock.

Faults are not affected; only truncation walks the mappings twice.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-389d5e1c-e977-41c0-81d7-9e67d87447ed
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---
Based on mm-unstable. The second unmap relies on hugetlb_vmdelete_list()
not skipping private VMAs, which "hugetlbfs: don't skip private VMAs
when unmapping on truncation" [1] (Cc: stable) from David's
hugetlb_fixes_2 v2 series fixed: before it, a concurrent fault in a
private VMA could make the second unmap skip that VMA on kernels since
v6.6. The patch applies to mainline and mm-hotfixes-unstable as well.

David Carlier pointed out the hugetlb_no_page() case in reply to v2
22/35 [2] and suggested taking the invalidate lock before
filemap_lock_hugetlb_folio() for private mappings, like 22/35 does for
new anonymous folios. That alone does not cover CoW from
hugetlb_fault() of a folio that a read fault or UFFDIO_CONTINUE mapped.
Rechecking EOF under the invalidate lock in hugetlb_wp() covers all
paths, but makes CoW of page cache folios that exist beyond EOF without
racing with truncation (fallocate() with FALLOC_FL_KEEP_SIZE) raise
SIGBUS, and adds the invalidate lock to every such CoW. The second unmap
keeps faults unchanged, like truncate_pagecache() does.

Hole punching has the same race, but there the copy does not end up
beyond EOF, and truncate_pagecache_range() deliberately keeps CoWed
private pages for other filesystems, so this patch leaves
hugetlbfs_punch_hole() alone.

Reproducer (unprivileged; needs a few free 2 MiB hugetlb folios): one
thread faults on a MAP_PRIVATE mapping of a MFD_HUGETLB memfd whose
folio was instantiated using fallocate(), while another thread calls
ftruncate(fd, 0). Once both are done, mincore() reports the page as
present and reading it does not raise SIGBUS. Variants: a write fault
(CoW from hugetlb_no_page()), a read fault followed by a write fault,
and a write fault resolved with UFFDIO_CONTINUE by a userfaultfd minor
fault handler (both CoW from hugetlb_fault()).

Tested on x86_64 (virtme-ng, 4-8 vCPUs, KASAN, lockdep, DEBUG_VM):
- Reproducer on mm-unstable: the first two variants hit within the
  first few iterations, the UFFDIO_CONTINUE variant dozens of times per
  minute (with a longer delay before truncating). With this patch: no
  hits in 680k, 1.09M and 1.18M iterations, respectively. A non-racing
  control (fault, then truncate) passes on both.
- mm selftests (hugetlb, cow, gup_test, userfaultfd categories, with
  CONFIG_GUP_TEST) and memfd hugetlbfs/shmem tests: same results with
  and without this patch, no failures (some subtests skip in this
  setup, e.g., those needing swap); no lockdep/KASAN reports.
- Folios beyond EOF allocated with fallocate(FALLOC_FL_KEEP_SIZE) can
  still be read and written (CoW) through a MAP_PRIVATE mapping.

This patch was prepared with the help of an AI coding assistant.

[1] https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org
[2] https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org
---
 fs/hugetlbfs/inode.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 90e5c304e542..082f0ad30855 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -638,6 +638,17 @@ static void hugetlb_vmtruncate(struct inode *inode, loff_t offset)
 		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
 	i_mmap_unlock_write(mapping);
 	remove_inode_hugepages(inode, offset, LLONG_MAX);
+
+	/*
+	 * Until remove_inode_hugepages() removed a page cache folio, a fault
+	 * in a private mapping could have mapped it again and replaced it by
+	 * an anonymous copy (CoW). Unmap the range again to remove such
+	 * copies, which remove_inode_hugepages() does not know about.
+	 */
+	i_mmap_lock_write(mapping);
+	if (mapping_mapped(mapping))
+		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
+	i_mmap_unlock_write(mapping);
 }
 
 static void hugetlbfs_zero_partial_page(struct hstate *h,
-- 
2.43.0

