Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567272;
	b=UTaOswBVvWYEUU8IoXJMN0Sh/r0aVxwHjXFFqxlwQzyVReVMJBSKIgekQWBFrK3GSgOn
	 L42xlBhisKgx2d6+Ynv8CPzVBzHoYv9xAbGb0inuWdxcAVqgvEL49kHRpHyhN9nL0uc6g
	 0iElydipleDM83Ds3n1krj6np6VnkgK4geH+Jp6miXweZmTtj5a6Us5Mks6HsL7Mak+au
	 +qUyiWvi0lRZ8RUx1c9e7gm69j+TBGCaf799ybwLwNixw6/bEat1dYbedhO6Zc8zbei4m
	 oXpiMiRCd2GQ1F68Bnmfb5yAdS/pS1ddd7LbIWwnzaNN0oQi2VLsTveNdcX6c4yNWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
	b=E1Zplxz/LHMU70b6sHwExL8ME2pgKbHWItN5LEDOc4cjw2pR+LyB1ug9IVVRcLBgTYE2
	 Kyg1DXa9BPhWGU1bT4pQpic5TeJt0I9YLMQ4IjzNWoToIttsIWTiB1Y38E9lHuf4Dlo3x
	 ukiRpQDiZwfwnF+A7frZPGTp88wpSBL6ffeytqi6b0PCyD7aiLxjVYvHIZjUZkRUuOiEF
	 EyyWumm5bCSyyi2QARiELtsw2GQAHi8qCDc/G3JSSmUmZKUCjzW6xaAFUXJFX6T/Z6qUu
	 Icy0BIXLD8ZbwFhEkchOUW2BNdgIKfwXViV4kcHDXM9EzA96QV7mQWHeq6sXpYHvRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRDRn3aY;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49A606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E49A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRDRn3aY
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7656669f6so37345835ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567271; x=1799172071; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
        b=VRDRn3aYshAhwC/Y5czRuszjluiOoKNSP9F/tUbWoKe4sILsPYdeYBTqdVVx5BVPaP
         E5tiha844NM828v0kqw8i4Tiyy3jIaCWtI8ixWwBDUWi/Ko4L7AQdGy1OSA8awFSFXFz
         HKSrSCevPNvaplXg83fiochm5NMWN3KoeSemesxlN3/vqWxkAmhE72oqMjK5+mqoCsf9
         gQ/04wdomJstYk4Yj7pNSrO136cqlbNiUTIZgcRSLvUPypj0PCdN9zcSIilgkwAQGULL
         +gaBMqUfbwFu1yYtAAvP1UkyXoCRRfoqrPipKQOTGznlOINsIRSdnW2iHDbhw/nVpLcq
         Z2Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567271; x=1799172071;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
        b=f0aFzX22HnadK1chVYNQMFslMSZLzuXVeny90eDBWRvCOD9m3Dd2Ix80v0VbtHoINK
         w0byFMEXYexZCukKqJi5JabqLnbkuO+DHpsrXs/sTvf0h7WmQDmSMFfuaBV1l/SUHaoQ
         EUmwwZxjNXIAgaGPxK7LRxoHEf2u8usOlf70wNWxK1Ll8Gpr6G+XabjLPbKCCFb0t4/D
         X2sg2XxWrRkQyNEXaDyYKxXEJ83e7USyX0OD0BNUJSXda0NpnH1XdNVSMcxu3u4hk3TB
         /GSYmbmR2bfKrSF4Cz3fOQryTPnCNdSuFk8uWuc4DWpNtCBORNpnuPPVxS1ym/RTfH7H
         EVPw==
X-Forwarded-Encrypted: i=1; AL+hErGeqfarRunWACVqaxpfu5p+LhMqIRcBx+mE6AO/fvhq5+ixsGHGuTHSVapjhct7QOABPExurk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt/eC9ayYvHValKMJKIhLSDRVcov56HFfAXD0tXKzpgcKOToXs
	uV0XM+NbaajGFFc1mVXUY4YXYOriUs1qhjZhZN9VZbRh3tVrKSumrdPV
X-Gm-Gg: AZFdTZdKz3oqIBW/0olifu36/YERvfKmEDFo3l4wvhukJZT4Zx3F3G68gBlU7vpmvml
	UTzrs1z6Y0bJ1VHgWqTCt3Hu26QRvjQQzUqtzDCBWz68MK0/6f42j3Vc0mnxFd3rwsEV27g8wcX
	oGRtLMoNogZyX0d/Jn/BQcTdzbY3R++7ESXpWMioJ1WUWQrHMdSrEs2HIc17kmMbxQPN8PmKNy9
	f53/8eNHURufuEikHwNaZF0tLhPicVJCLox76m+3hysRzm6InWOO3Py1HSjrHu9cwgbHqfXS+g4
	Nc8zzTJjgLbSX19XcWH9UUNCMHfOd1CtqMxmP0pocRlSwc5R/QXGqenf0Vhvkz2BwylfEUjcc56
	nF/+S5z9TlJ38U1wLXlnnqM/ebvq0V+PGkPdLS1zK5fUuOkZS3pLhtHvnPp5tBrTPYbbpD8pxPM
	hac3ei3MkMeny8gt+KYLsLY1zicmPljJNuN6mlZISMvpAxoGw9fNMGmpYsuEWk8rTgAruPQmUtO
	7LiNafJ9bSBXpomsI8M+p1Qxpe2KYDyO9/4ET3x+Yhsl9Yss797QdXCcdI9pHGZwz+Y0tSD00Uh
	ntMAk6oG+JERQyHoMMf7G3GWPR2pO3HgeWl11W5UvLqOJ/3jSdwgvNfKOw==
X-Received: by 2002:a17:902:f790:b0:2f7:6f9a:34fc with SMTP id d9443c01a7336-2f7723f22b1mr173195915ad.69.1798567270791;
        Tue, 29 Dec 2026 10:01:10 -0800 (PST)
Received: from [192.168.0.160] ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm22965400b3a.49.2026.12.29.10.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:10 -0800 (PST)
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
Date: Tue, 29 Dec 2026 10:00:41 -0800
Subject: [PATCH] mm/hmm: preserve range walk progress across mmap lock
 drops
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
Message-Id: <20261229-hmm-resume-walk-v1-1-affdf780d8cf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEj1M2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3YzcXN2i1OLS3FTd8sScbN3UlLQ0Q2PLJFNjI2MloK6CotS0zAq
 widGxtbUAGVcXw2EAAAA=
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 David Melikidze <mezigore@gmail.com>, stable@vger.kernel.org, 
 Stanislav Kinsburskii <skinsburskii@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567269; l=7677;
 i=skinsburskii@gmail.com; s=20260722; h=from:subject:message-id;
 bh=mJnFcCqNUr/kWbjvUi0uivkMemmMLYo5MTLiX33sMTg=;
 b=rSDPJ4tvfHPAo1Ns4k6cierQXZrFvz7EYwOBHH0eNNURwBswYEfrchq2QjKi5EpKpGlEjwA/Q
 sCmvfGafOLZAfQySDqqWi/kkykwrub7jrzoEEs1iJbBiCFSDZn76fa0
X-Developer-Key: i=skinsburskii@gmail.com; a=ed25519;
 pk=bDpriHBYgeTdkIDweZDCemxsU93neJBOCn3YLIuJpnE=

Faulting a large, previously untouched shared shmem mapping through Xe
userptr causes quadratic page table walking. A reported 172 MiB mapping
takes about five seconds to import, whereas prefaulting the same range
reduces the import time to about two milliseconds.

A shared write fault can drop mmap_lock in fault_dirty_shared_page()
after installing the PTE. hmm_range_fault_unlocked_timeout() then retries
hmm_range_fault_locked(), which initializes its walk cursor to the start
of the range on every call. Each such fault causes HMM to walk all the
previously collected PFNs again.

Keep the walk state across retries. Resume at the first uncollected PFN
as long as the notifier sequence is unchanged. If the sequence changes,
restart from the beginning so that previously collected PFNs are never
reused under a new sequence. The caller still validates the sequence
under its update lock before consuming the PFNs.

A modified test_hmm ioctl requests write access to an entire shared
memfd mapping in one call to hmm_range_fault_unlocked_timeout().
The first call faults in the pages (fresh). The second walks the same
mapping with the pages present (warm). Times in milliseconds:

             Fresh              Warm
  MiB     Before     After    Before    After
   16     39.971     3.477     0.024    0.023
   32    145.195     5.863     0.034    0.044
   64    410.411    12.071     0.058    0.087
  128   1648.053    23.640     0.110    0.161

Doubling the fresh mapping from 64 to 128 MiB now doubles the fault
time instead of quadrupling it.

Codex assisted in preparing the fix and commit message from the report.

Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
Reported-by: David Melikidze <mezigore@gmail.com>
Closes: https://lore.kernel.org/r/20261229142605.32508-1-mezigore@gmail.com
Closes: https://github.com/droogie/bbhost/issues/242
Cc: stable@vger.kernel.org # 7.3+
Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
---
 Documentation/mm/hmm.rst |  7 ++++---
 mm/hmm.c                 | 43 ++++++++++++++++++++++++++++---------------
 2 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/Documentation/mm/hmm.rst b/Documentation/mm/hmm.rst
index fc1b8dc19825..089859825a03 100644
--- a/Documentation/mm/hmm.rst
+++ b/Documentation/mm/hmm.rst
@@ -173,9 +173,10 @@ for VMAs whose fault handlers may release the mmap lock, for example regions
 managed by ``userfaultfd``.
 
 If the mmap lock is dropped or the range is invalidated, the function refreshes
-``range->notifier_seq`` and restarts the walk internally. ``-EINTR`` is returned
-if mmap lock acquisition is interrupted or a fatal signal is pending during
-retry handling.
+``range->notifier_seq`` and resumes the walk internally, restarting from the
+beginning of the range if the notifier sequence has changed. ``-EINTR`` is
+returned if mmap lock acquisition is interrupted or a fatal signal is pending
+during retry handling.
 
 The timeout is specified in jiffies; passing ``0`` means retry indefinitely. The
 timeout exists to preserve caller policy for repeated mmu-notifier invalidation
diff --git a/mm/hmm.c b/mm/hmm.c
index 4d4d176253d7..d0ab315e634f 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -698,13 +698,9 @@ static int hmm_do_fault(struct mm_struct *mm,
 	return -EBUSY;
 }
 
-static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
+static int hmm_range_fault_locked(struct hmm_vma_walk *hmm_vma_walk)
 {
-	struct hmm_vma_walk hmm_vma_walk = {
-		.range = range,
-		.locked = locked,
-		.last = range->start,
-	};
+	struct hmm_range *range = hmm_vma_walk->range;
 	struct mm_struct *mm = range->notifier->mm;
 	int ret;
 
@@ -715,8 +711,8 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		if (mmu_interval_check_retry(range->notifier,
 					     range->notifier_seq))
 			return -EBUSY;
-		ret = walk_page_range(mm, hmm_vma_walk.last, range->end,
-				      &hmm_walk_ops, &hmm_vma_walk);
+		ret = walk_page_range(mm, hmm_vma_walk->last, range->end,
+				      &hmm_walk_ops, hmm_vma_walk);
 		/*
 		 * When HMM_FAULT_PENDING is returned a walk callback
 		 * recorded a range that needs handle_mm_fault();
@@ -726,7 +722,7 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * now-present entries.
 		 */
 		if (ret == HMM_FAULT_PENDING) {
-			ret = hmm_do_fault(mm, &hmm_vma_walk);
+			ret = hmm_do_fault(mm, hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
 				if (fatal_signal_pending(current))
 					return -EINTR;
@@ -735,7 +731,7 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		}
 		/*
 		 * When -EBUSY is returned the loop restarts with
-		 * hmm_vma_walk.last set to an address that has not been stored
+		 * hmm_vma_walk->last set to an address that has not been stored
 		 * in pfns. All entries < last in the pfn array are set to their
 		 * output, and all >= are still at their input values.
 		 */
@@ -769,7 +765,12 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  */
 int hmm_range_fault(struct hmm_range *range)
 {
-	return hmm_range_fault_locked(range, NULL);
+	struct hmm_vma_walk hmm_vma_walk = {
+		.range = range,
+		.last = range->start,
+	};
+
+	return hmm_range_fault_locked(&hmm_vma_walk);
 }
 EXPORT_SYMBOL(hmm_range_fault);
 
@@ -782,7 +783,8 @@ EXPORT_SYMBOL(hmm_range_fault);
  * The caller must not hold the mmap lock. The function takes the mmap read
  * lock internally and allows handle_mm_fault() to drop it during faults. If
  * the mmap lock is dropped or the range is invalidated, the function refreshes
- * range->notifier_seq and restarts the walk internally.
+ * range->notifier_seq and resumes the walk internally, restarting from the
+ * beginning of the range if the notifier sequence has changed.
  *
  * Passing 0 for @timeout retries indefinitely. A non-zero @timeout is a caller
  * policy limit for repeated mmu-notifier invalidation retries. HMM does not
@@ -799,9 +801,17 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 	struct mm_struct *mm = range->notifier->mm;
 	unsigned long deadline = 0;
 	bool locked = false;
+	struct hmm_vma_walk hmm_vma_walk = {
+		.range = range,
+		.locked = &locked,
+		.last = range->start,
+	};
 	int ret;
 
+	range->notifier_seq = 0;
 	do {
+		unsigned long seq;
+
 		/*
 		 * If the previous fault dropped mmap_lock, then the fault
 		 * handler made progress. Restart the retry timeout in that
@@ -811,8 +821,11 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 		if (timeout && !locked)
 			deadline = jiffies + timeout;
 
-		range->notifier_seq =
-			mmu_interval_read_begin(range->notifier);
+		seq = mmu_interval_read_begin(range->notifier);
+		/* Retain collected PFNs only within the same notifier sequence. */
+		if (seq != range->notifier_seq)
+			hmm_vma_walk.last = range->start;
+		range->notifier_seq = seq;
 
 		ret = mmap_read_lock_killable(mm);
 		if (ret)
@@ -824,7 +837,7 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 		}
 
 		locked = true;
-		ret = hmm_range_fault_locked(range, &locked);
+		ret = hmm_range_fault_locked(&hmm_vma_walk);
 		if (locked) {
 			mmap_read_unlock(mm);
 			/* Only act on an expired deadline after an invalidation collision */

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261229-hmm-resume-walk-edff139b5323

Best regards,
-- 
Stanislav Kinsburskii <skinsburskii@gmail.com>

