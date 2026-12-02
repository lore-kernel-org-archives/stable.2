Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213782;
	b=nFK0PSXURM40mWHJQC/CgocATbgLS8RI7NSeDFUJ3NnMSDX3cjtsokowsBe+q2a5/q3K
	 51r2FM+OdShqNMtlwHY2F4lGRxMMFVuyIhsEwhyZYwG0d/Fn4seEXCVEn3Z0H/e6wimQH
	 jihRjSfWL9W3HVYtKnw4YatE9wEI8kOUcNPRwOoHgIVX/gV8cUkvoml21EGIaqBpsD/59
	 TBnXbhpOgZAuvSxmWCiGCz8RyoXmqw8W74UGarJ+IsLsW+51rUF6aw34JT1Ecsatg6PW4
	 rCOWq6+72+83UCtMBg2jPtlyqZzsk2K8Fx50x4dZFzqBf9iW1HqOYFJzBqnBZyfeb4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=XhDLLIu1M15RUOXegr2IxRDkDb7dSKkg69HxpYeu2GQ=;
	b=WcGiWtd+UEXTh9yYBWC1y0PAK8iXeqh6kZoMOk9oTNS4ZixQyS8mxJRpIZHEu6DgG9A2
	 /0u9BRfyKUDqGDu+uKu2lxctMn0hn9G/uJgHnc07YVQrC6VpHHoO3sNdKGBzB4ZzJnY2a
	 EDzDSOB20lAPdx9Rkr3jUzN2v8QRzkmgO8xVqboXs4zO5wRW/SmZGANOcpoPpY40vPtBR
	 R+2rUKCAVR458JFgYRJt4+c2jeN1tkDhEwmVZVZyCC1lXHaNNg6bNc4//UABBUR2ZZ0Ic
	 4Wnyj66MqtTC4EfdDOpxsGipVu42f6YcCGRwKgT2dV46cFZzA7tlNK5J8iGf5Pacr+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=hV1cb3vs;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB811606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB811606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=hV1cb3vs
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612021216087799cdc58100020769
        for <stable@vger.kernel.org>;
        Wed, 02 Dec 2026 13:16:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=XhDLLIu1M15RUOXegr2IxRDkDb7dSKkg69HxpYeu2GQ=;
 b=hV1cb3vst/oT4hse+OxOBDagsZUpqgAe3c3zNaA2y2nwb5VeJB9osXIIFxu0qlF1AbN/Hd
 rFHWy3/gon3TtvEtd89oEZu3rY0BjDTn0mmok+MJy+nu63oubJQs5suggZKtWt2cw+L8pMnT
 UkpHkd6AImixr5zTBmk0Ce893C/Vl8ckWUg6pqk3BfW6pMNrM+5cETa5KBFpSm8BQtH1YsUd
 p/W7DjnH7yhwS55MVfblwRJFPHbcJzWFANN+LUSYWPt5Jh5YZJs5CMwd5dLm234IDXoE/gy0
 Hv7JtQd8AOcxrHYG2PWJOVjKCf5aSfUA05MhiaV5F93wqYhaXWPoNbbw==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-mm@kvack.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Wed,  2 Dec 2026 13:15:59 +0100
Message-ID: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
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

Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
mmu_notifier_range_init_owner() are macros which discard all arguments
except range, start and end. A local variable which is only passed to
them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
builds.

Callers must not care whether these are macros. Turn them into static
inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
case, so that all arguments are consumed and type-checked. No change in
generated code.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---

On 6.1.y, the backport of commit 92daa8652f88 ("mm/hugetlb: fix mremap
deadlock when PMD sharing is possible") left such a variable in
__unmap_hugepage_range(), breaking -Werror builds. Mainline and newer
stable trees are not affected.

Build failure on v6.1.193 with CONFIG_MMU_NOTIFIER=n:

  mm/hugetlb.c: In function '__unmap_hugepage_range':
  mm/hugetlb.c:5509:27: error: unused variable 'mm' [-Werror=unused-variable]
         struct mm_struct *mm = vma->vm_mm;
                           ^~

6.1.y still has the vma argument removed by commit 7d4a8be0c4b2
("mm/mmu_notifier: remove unused mmu_notifier_range_update_to_read_only
export"), so this will need an adapted backport.

 include/linux/mmu_notifier.h | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/include/linux/mmu_notifier.h b/include/linux/mmu_notifier.h
index 5db78e5761c5c..e5c57af2bc181 100644
--- a/include/linux/mmu_notifier.h
+++ b/include/linux/mmu_notifier.h
@@ -570,11 +570,24 @@ static inline void _mmu_notifier_range_init(struct mmu_notifier_range *range,
 	range->end = end;
 }
 
-#define mmu_notifier_range_init(range,event,flags,mm,start,end)  \
-	_mmu_notifier_range_init(range, start, end)
-#define mmu_notifier_range_init_owner(range, event, flags, mm, start, \
-					end, owner) \
-	_mmu_notifier_range_init(range, start, end)
+static inline void mmu_notifier_range_init(struct mmu_notifier_range *range,
+					   enum mmu_notifier_event event,
+					   unsigned int flags,
+					   struct mm_struct *mm,
+					   unsigned long start,
+					   unsigned long end)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
+
+static inline void
+mmu_notifier_range_init_owner(struct mmu_notifier_range *range,
+			      enum mmu_notifier_event event, unsigned int flags,
+			      struct mm_struct *mm, unsigned long start,
+			      unsigned long end, void *owner)
+{
+	_mmu_notifier_range_init(range, start, end);
+}
 
 static inline bool
 mmu_notifier_range_blockable(const struct mmu_notifier_range *range)
-- 
2.56.1

