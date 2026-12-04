Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390368;
	b=zHqIhgPhf2m4iTEIjGJYlhaavexb7rFud/lJ+eEOMmD2hKxpbd94zUQMumvM6ZkxWsCK
	 +CqwDfp0IeCyCAfpSaz5y6klz/5U6Sp6f44ox6Ud3taoYX+uZmRs+3LGFfyCgaWmpsybN
	 mUdQQ8DzvlgQT4oheU6IhpYdTRKl+JFJjK9aoToJk9Lon2eBgBUsGYPRnXTdCf7VvLRZg
	 1zaNiSauCTCk8558BohROgLYtHYE2pMRY2MprWam3mVORzwtg8wCt12a2ShPWN+7Fchy6
	 /8unkgyXcFwHK//h7KhCePfFs/nY84ahZpIdzahZKTfWewqdPA3i8OhY39I4khXwJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390368;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=WziirEfr0yiy5L1h9KYJSO1TYieoX36/mQO7qmwA+I0=;
	b=MlX+2dVCWuC40gPM9NKq8mZtA1NGzopBbdJbLUiMrDU3H+WAXtYU9Cw3YjcCasBaIxB1
	 zigPge/SkbJgiPeEUtgeU4GS4+ybmBAwJXwMModqQDM9ggO8vTk1Yd9e3QfckX9kXu1PC
	 tJCv1LBm4j25TZdA9GhPlkadf5a8jRdeYKBr8hPf+aGV+8c/6XDdgS+lz3UY+cLuEtJTX
	 ueo+noqECUgqfA66NqU4gLeMPFFltFUhF3jjXFsgUJ7sxNAShj5WkcuTJ3jF4Cxj/qlkQ
	 JXmsNqOZ5AV5kkBARGdpcghLBDtf+rpU4wO9IKBObyxitF3n311pQA28d4KS+BNHkcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=HY9QAS1i;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498CF606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=HY9QAS1i
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 2026120413191854056ce75200020788
        for <stable@vger.kernel.org>;
        Fri, 04 Dec 2026 14:19:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=WziirEfr0yiy5L1h9KYJSO1TYieoX36/mQO7qmwA+I0=;
 b=HY9QAS1iYJcaFyG+SzUoZSnXQEVhxaM18aaBh4uKH9Yz77FmGLGKQrLa+fPffz5fzNJvyT
 3ooV7H2M3k4vkho6P6e9LC5CBZrCVMN88GU0CVAHieoiTLSDOJg4TXCOqrp74UtrYp+s3Bcp
 KHRGZl+IMfdgH6lp1XPxPWeK8CoN0E7RZq+HhQXLrNdvy20ZZnodvXWsmhfU+RzSmGbCatpu
 c2g0scIj6DrUvTpr9Rmkr2JbiqaIQGNG+q7QVd2tTrxf2VzMeb8ruA5aTl7Mg9qRpPGWnaI4
 xjz9Nrn0jN7lhcXRHFVBJlqdeQovbGBKSYfZCmUE4rVKOlqJF5HNoEGg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Li Zhe <lizhe.67@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [PATCH 6.1.y] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Fri,  4 Dec 2026 14:19:06 +0100
Message-ID: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

This is a stable-only fix for a 6.1.y build failure, mainline is not
affected.

When backporting upstream commit 92daa8652f88 ("mm/hugetlb: fix mremap
deadlock when PMD sharing is possible") to 6.1.y as 02e932981359, the
MMU notifier calls were moved into the __unmap_hugepage_range() wrapper.
The wrapper's local 'mm' is only passed to mmu_notifier_range_init(),
which without CONFIG_MMU_NOTIFIER is a macro discarding all arguments
except range, start and end. This breaks -Werror builds:

  mm/hugetlb.c: In function '__unmap_hugepage_range':
  mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
         struct mm_struct *mm = vma->vm_mm;
                           ^~

Turn the !CONFIG_MMU_NOTIFIER mmu_notifier_range_init() and
mmu_notifier_range_init_owner() into static inline functions with the
same prototypes as in the CONFIG_MMU_NOTIFIER=y case, so that all
arguments are consumed and type-checked. No change in generated code.

Fixes: 02e932981359 ("mm/hugetlb: fix mremap deadlock when PMD sharing is possible")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

Upstream 92daa8652f88 has no such variable, so there is nothing to
backport; the same conversion has been proposed for mainline as a
cleanup [1]. As mainline builds are not affected, it will carry neither
Fixes: nor Cc: stable there [2], and it would not apply to 6.1.y anyway,
because 6.1.y still has the vma argument removed upstream by commit
7d4a8be0c4b2 ("mm/mmu_notifier: remove unused
mmu_notifier_range_update_to_read_only export").

Build-tested on top of v6.1.193 with x86_64 defconfig,
CONFIG_MMU_NOTIFIER=n and -Werror, compiling all callers of
mmu_notifier_range_init{,_owner}(); the disassembly of these objects is
identical to v6.1.193. Build-tested for aarch64 as well.

[1] https://lore.kernel.org/all/20261203154538.1660381-1-alexander.sverdlin@siemens.com/
[2] https://lore.kernel.org/all/e088d36a-c052-4c8b-8070-8e7d938c3e79@kernel.org/

 include/linux/mmu_notifier.h | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index e4ca5dd63bdd0..5e939b293b359 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -667,11 +667,21 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,vma,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, vma, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct vm_area_struct *vma, struct mm_struct *mm,
+		unsigned long start, unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+		enum mmu_notifier_event event, unsigned int flags,
+		struct vm_area_struct *vma, struct mm_struct *mm,
+		unsigned long start, unsigned long end, void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1

