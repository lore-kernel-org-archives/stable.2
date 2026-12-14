Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252583;
	b=ErxtGsDWreLBx1tEFA6ovetGOGJR6LYvDlirc9awoIyJkqRu2DWwQJkI70Wo9F8SGXC5
	 6J+sv8aWDZ8OHyL1WZaNlsMrzdwxFORDHMm7+oDW9HuzMKAWE+Tsu0M7HfZLNaoXuyXl6
	 Sfz0/lQ4xzBMO2B70sEcXTLSw3q8e4QtOiHcy5oaeCB/kg/NRCxMkIhZNwMMhYiuqsmmC
	 dyZ8JYfqQWVVwiEFp+1D0s1sUuVzOUBxJxaEQRJ4f34FXpJQKnDMUCVbbonSo0Cj9Ppw+
	 HzG39tWC/HMAjVGi1ufU6YbpSOZh9WZ6XjaqxME9jJu2cUlqHMyhAoJm8bPI5+nyPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
	b=WYGwSCPU2YgDeCf/pmytI3aWWNpmjZzQcDFqyKcy8kyv5U/uzw0pXrqLhmfkvH9bEeFo
	 8gVyUvn7uzbJPn66WH7IvWyj9pgu6lDolC4qpPu1wtWLMkMjsdkbUsb+nZ5qji2C0S5Mi
	 rRIAX+UGY6S0z9odndu9BpVyI+O3fuo4JqAEKoIJZczZbfx4HxlpkqcK0XG5aSKwG9gbB
	 pXGRkpikCAl7XDk9RaUPWBrCjMdDGl/WV9rkMe4VLgBuNngWVTd+TPhbNsaPX7M8Sn+0+
	 V+qo/V4QPBgxu7e+zJys4ZxXPAZfBkeZx+OE5VIf+FRSsseBjwcBp+NPmDW90jRKYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ag16djSK;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A78A606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A78A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ag16djSK
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2025456b3a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252582; x=1797857382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
        b=ag16djSKj2/ykczWs4XxHhJnlX04NRix3LGtPv/Zd0Ih9kC18iCxuHKmyuS2byoPMB
         hS8FsUZfv3Mx4NzUHgedaWmLNkUaGFie2MYv6vkyV3eKwXdnryOcW8WckoyFvjDWjyY4
         bIQbq2b2lISoj/0056QYu+UIpYA/qhXyv4YS6YUEar3ww7Fcjyl8I4j4bEgjy3iA7puY
         GFD84NLnEH9RI3P0JQxS57cw+9cpP5OoRjwU4eX13QM0Y1f2YMM3N79QF9J0bGpkQdz9
         JK0apf/ObviUKAk79Y65UtYPFKUNgvDoooKF3Vd7aqn+xj9bWB15LlH8Uhjwq9uYEkxC
         Vumw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252582; x=1797857382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
        b=jzpydRcVBcoCrhQh19NHVSVcI6D8z6S57/yAl97bYzulOK6Wbe3dz/mESb9hJjgcxw
         mAsJ7yRSxCVWZtlHrBX5oRmr4bUFSUYAP6UsJUMbhks/C2f83wkp/U3PHXgeBJxYQuO+
         AzqpqcDqtrBXGu68CS1LYZ1qLi0/EsrQjFwoM8pRVhsyCH7uxx88Vb1eFivS26LLRgaH
         R4MBkdbiZYwXCG9oWjEo5OZz02npr236HrCFpXT9t859UB/bXWQLrwwLEb9oxlUYKDpt
         ny9wychSPBetjRd5foLI0ca6Rk5saYq8kScYv+WdEfd7nlnlvkBtHe3Zv3QqnSkJYOQM
         q0BQ==
X-Forwarded-Encrypted: i=1; AL+hErGBrzA/VQydB8Xte1fPwBPRfRdkcW4c7rmS43wibUptZBOxiB5MuD4VIwJzzcyr8jfbzAJMFNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDLl5B5PJDMxk3ByuZ6T02IgPj10OMeJGOhLDjFI/mdprwqc+l
	/yb7oXlBTs+0HrHNUsWxEVmGX8w3AI3zuN5QIZmSldj9gCKl9G4TxLOqTi4Nx1mo
X-Gm-Gg: AZFdTZc/mme0CDEveKwSAWLeGIVeBXl4MMW9KgBHyAEBR0szyZMmwbO6yQg0mzL4E8C
	H0NLZpegF61HKwrcvdg3hQvlmzA/Ut0HEtpTIdSeJdNsRmsHRD2OZJdQvmmC3QEvzj8MpE5nzLS
	PievH69D8yS1BVIgrix9a2sZLoC4+d8QdHZI15qEfH2CQoER5imy63foUIfBhpFXF0XTDcvCmRb
	Jd4+58Q9JoyadCDPdmB/dG3IkWiS914UUW9PBWUUWDs+XUd619c7CUu+/vwMCQ+bFU2V1OjoLby
	SBi3hjoX+d7MlnhDxOa23uqb357ImpoLACKP5cgnDlmNPBABSDLZqQpn0eueTG7SIBBanjKqj8I
	ux+JsOwo4ciW3SP4c3Sklluq+GjCCB44PcrG6HNvnJPJri54fFhVouyELhXraqJFl6XWubaSfFC
	6f1j0sG8XByx27IRaL3OuW/2kH5eanE6rxaFPqvYretdqvb/IwMQFKui/q6I3zLSyahYFrjBRM8
	iOuMz3C3Ps1mNtE0F3LD8jgj6XMawMJ4vq1YQi5mY7cqYoV324zyHv+h8krDjqmao6d3HdkoVa/
	vBjlTYLMtcELajSYVn2ssLtz0lVdDzrev3Sfwv3uJpDnIdpeSga55SWIFYT7KFA78LaXE6Yu/1l
	YdGZKZ1DspDCkJjOnHceT
X-Received: by 2002:a05:6a00:2d29:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e9eb49846emr4579793b3a.46.1797252582422;
        Mon, 14 Dec 2026 04:49:42 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3540255b3a.47.2026.12.14.04.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:49:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork
Date: Mon, 14 Dec 2026 20:49:38 +0800
Message-ID: <20261214124938.10926-1-wujianyue000@gmail.com>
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

When a reservation owner fails to allocate a HugeTLB CoW folio, it
unmaps that folio from other private VMAs and sets HPAGE_RESV_UNMAPPED
on them so later faults fail with SIGBUS.

A concurrent fork() in a non-owner process can cause silent data loss
in userspace: the child VMA is left without HPAGE_RESV_UNMAPPED, so
instead of receiving SIGBUS on a page unmapped after an earlier write,
the child silently faults in a zeroed or page-cache folio and continues
running with lost data.

Fork copies HPAGE_RESV_UNMAPPED when it duplicates the VMA, before it
links the child VMA into the file rmap tree and copies the PTEs. If the
owner unmaps the folio in that interval, it cannot mark the child VMA
while it is absent from the rmap tree or its PTE is still empty. Fork
then skips the cleared source PTE and leaves the child VMA without the
flag.

Propagate HPAGE_RESV_UNMAPPED under the file rmap write lock after
copying the page tables and releasing the PTE locks. Because
unmap_ref_private() takes the same lock, an unmap either sets the
source flag before the check or observes the child mapping afterward.

Tests with widened race windows reproduced the bug in both fork
windows: without the patch the child read zeroed data instead of
receiving SIGBUS, and with the patch the fault delivered SIGBUS.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-8d49b487-32a2-4224-a715-3a64aecb3fdb
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
Tested on akpm/mm-unstable (06d5d02207fc) with and without the patch.
Both versions built and booted. The hugetlb-mmap, hugetlb-shm,
hugetlb-madvise and hugetlb-mremap selftests passed on both versions.
The mm/cow results were unchanged, including the existing HugeTLB
vmsplice XFAILs. The basic HugeTLB CoW after fork tests passed.

The widened race tests instrument fork with a 500 ms delay in the two
windows. Without the patch, the child read zeroed data in both windows
(10/10 race cases). With the patch, the child received SIGBUS in both
windows (10/10 race cases). The intact-data controls always read the
original value (10/10), so data loss appeared only in the race cases.

 mm/hugetlb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..2bbba957b10c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5312,6 +5312,21 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 		hugetlb_vma_unlock_read(src_vma);
 	}
 
+	if (!ret && !vma_test(src_vma, VMA_MAYSHARE_BIT)) {
+		struct address_space *mapping = src_vma->vm_file->f_mapping;
+
+		/*
+		 * The reservation owner can unmap a source folio after
+		 * hugetlb_dup_vma_private() and before the child PTE is
+		 * installed, leaving the child VMA without the flag that
+		 * makes faults fail.
+		 */
+		i_mmap_lock_write(mapping);
+		if (is_vma_resv_set(src_vma, HPAGE_RESV_UNMAPPED))
+			set_vma_resv_flags(dst_vma, HPAGE_RESV_UNMAPPED);
+		i_mmap_unlock_write(mapping);
+	}
+
 	return ret;
 }
 

base-commit: 06d5d02207fc94884d7412056f4ae1e685d0d886
-- 
2.43.0

