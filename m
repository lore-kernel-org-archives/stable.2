Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729731;
	b=w0NV4O2kS0phVXwQCGDrPS8By0/Q4XR0ucqe5UtQsOO7sqsKhl22VffL1U70my4jENIh
	 QkOTEiI+KKbVYECbcRQn+YxGS/b3PLbpP8GAjmXIhPwxli7EpSdVdoE0OYwTqPDXg2wT4
	 8qOhi/VbrYLPQvNTyebujMIhmlrwzcgXICapewhh7diUE6haRA5+DjvC3t4ENJpsqqiNq
	 MKNCoGy9+CRB5xvEcdWMRZdzkg7btLkMODkxTDEuB15Vah1Xx5Y/OU/+SOVy3c8V4EaLa
	 qhYRdWT0gABRp9H64ngPzouPory15vjemVKzBRPan8CUuRsmDqK7VrnzTjU7oAS2Rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hwxSwdkNg48/nlAu+8EJ3wWxQh7zX3kRTGGHCPBTOMU=;
	b=2XXfLYvB+3BW/ZBcnuXdfTaSUvTYdsM52z7ihFdjZPR1GJ8DTgBQA+8N5DppP1tmIZVJ
	 wsrCXmovCWi8QRAS03q37sYLMLII1SD19XJH6AzofYL+rVd6m6ixvueWDY1cx9YszvoNd
	 T7FvNgqcbCK+De6NtTKpktWCnVzyeM4Ii2ZkwwH2Ziv60gKmWf7uj0Mjjle9LaTAZWnYn
	 ra7keTK4dRynAlI1vPJTJHSArBw/7PX1vjDo9TiOfnqe0qHqlIIbFayFjjwlwryuKLmeq
	 atSwrWLmKIxiEZV2OMGTvM8M32r0QVqowcshs9UzjyIC+emBc/RqgTbiIlDmY8WzPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHDb+eBy;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AE7606A32D;
	Tue,  8 Dec 2026 11:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RHDb+eBy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=hw
	xSwdkNg48/nlAu+8EJ3wWxQh7zX3kRTGGHCPBTOMU=; b=RHDb+eByORhEKZgJQp
	g5yTqVp7hHT3qToVldn0GZKcL5b7P6bmZZiCXj49FmLNDq1Jyuo/AH2HPaMyPUh9
	domGPIarTJcocTuVpmJ42c/GjxGUH9ODuBTTrbryKhrRR7EHWIEiH32DABhDRn7+
	oroCc2UCJm2oiQ9nTXIQRySEs=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnRyRY6xdrXqU+NQ--.56502S2;
	Tue, 08 Dec 2026 19:34:49 +0800 (CST)
From: simplemessager@163.com
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/hugetlb: restore -ENOMEM on UFFDIO_COPY allocation failure
Date: Tue,  8 Dec 2026 19:34:19 +0800
Message-ID: <20261208113446.10842-1-simplemessager@163.com>
X-Mailer: git-send-email 2.47.2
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
X-CM-TRANSID:_____wBnRyRY6xdrXqU+NQ--.56502S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF4DXr13tw47try3JFyxKrg_yoW8tw4UpF
	Z5Cas5Krs8tr92kw1DJ34Iqas5Ka4xCFWDWryvvr12vw13Kw1UKr1Igw1Sqa1kZFZxX3yF
	vrWYvFZ09r1UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNmRbUUUUU=
X-CM-SenderInfo: hvlp1z5hph22hdjh2qqrwthudrp/xtbCzRmxSWsX61mCYAAA3A

From: Mingyu Li <limy83@chinatelecom.cn>

Commit 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on
less hugetlb memory") accidentally included a diagnostic hunk in
hugetlb_mfill_atomic_pte(). The hunk uses hugetlb_walk() to classify an
alloc_hugetlb_folio() failure as -EEXIST when it returns a non-NULL PTE
pointer.

mfill_atomic_hugetlb() calls huge_pte_alloc() before invoking
hugetlb_mfill_atomic_pte(), so the destination PMD slot already exists.
On x86 and arm64, huge_pte_offset() returns a pointer for an empty PMD
slot as well. Consequently, the diagnostic hunk reports -EEXIST for
folio allocation failures while the destination PTE remains empty,
instead of returning the allocation failure as -ENOMEM. Userspace
userfaultfd handlers can then misinterpret an out-of-memory condition
as an already populated page.

Remove the accidentally merged hunk so that allocation failures return
-ENOMEM again. Keep the uffd-stress hugepage reservation change intact;
it is the actual test-side fix for the racy allocations.

Reproduced on arm64 under QEMU with an empty hugepage pool: UFFDIO_COPY
returned -EEXIST with the destination PTE not present before this
change, and -ENOMEM with the PTE still empty after it.
uffd-stress hugetlb-private 128 32 passes before and after the change.

The analysis, reproducer, patch, and testing in this commit were
assisted by an AI coding assistant.

Fixes: 060b6c72ce94 ("selftests/mm/uffd-stress: make test operate on less hugetlb memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-7c419b15-b76f-4716-a7e2-14621e77e469
Cc: stable@vger.kernel.org
Signed-off-by: Mingyu Li <limy83@chinatelecom.cn>
---
 mm/hugetlb.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index bf1d0474034e..e374650a28e1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6462,11 +6462,6 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 
 		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
 		if (IS_ERR(folio)) {
-			pte_t *actual_pte = hugetlb_walk(dst_vma, dst_addr, PMD_SIZE);
-			if (actual_pte) {
-				ret = -EEXIST;
-				goto out;
-			}
 			ret = -ENOMEM;
 			goto out;
 		}
-- 
2.47.2

