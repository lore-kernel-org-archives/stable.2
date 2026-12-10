Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869702;
	b=yGwMZqMJjMHvLPOhs1KxkDeXhDN0ER+6ybij8I9Rxi2FesfpivP/eoMLOHYKTRTGc32b
	 cbxbnMlig1MtCe2vSId6Hk5QeDnZHvEp/y7Mva/luKAyyTv14NX9Vtil0aNIB8xgyJ66O
	 taceEo5DPoUAzxr4OE1p1S0fekktndRneejtMcBFCuZ/E5530hRw+0f5kiWdspyObMKGn
	 gs4Qyjg758fDCO5OoqGg1o9RqrJW+tcwc7giu3JhgJkogMl3V1PBLji4Y6+bYBJVzvSOD
	 uPmLeE6xagZg34X2Oh4g7HlL1yHbGPNfIIHQZELG286tvTBamFnxHjKilvZCA4FYI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
	b=QlVezK484HBXYX38515U6UXWA98teC79QAriWxCG+Evbwx2Y5YR1X04MYD0Vw9vbb0fJ
	 Rc5XRgXbAB8QfPu1e90Zz+PyJ97ce8qY42BUAouEVRoUvQnJjXf/7DGFgZsmf6IDn/eTm
	 qbUN/DpPmeEeYuophnaFqTcRYct91TKMDiMHq51quB45Vsglpfzv1pc27GmUFYE/ZzbfU
	 7lV/nfzEfEkhMxfunEJxG9LhjIiWs242bN/GPGuM9o1T5WVwsqtUYm60VJqpVEv0Hj9CM
	 BeyQ1zXkAMNIZZGCtJ+ZFO4Wby/SfknquHV0TAJY4c3JEeUD4OJFumRcs44KTJUGFFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Td2Jxe1I;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3011A606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3011A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Td2Jxe1I
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d2d380f6aso15341341cf.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869701; x=1797474501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
        b=Td2Jxe1Icc8VxduFUerjiXsMK0TqAU4zS6VKXJKz8Ipjj/gv76CB88o8ywibDwVv8J
         8oI2PcdieyOS1q5Rcq5iklkqRsjMyg0AG72efPcrbtaDaw2GSQ8pAMFZjMcs2YXn4VP0
         JDKIBjjGE+IFlGUjbNfu0sxcfwOLqmc3tQ5wJJCZXwkghH0gYKrpgJSycYrU4sHCA6gz
         9oNqNAN+/uWlFQ8Lqk8HBYJRxfR5LvZVhcdWC7fkT0q4l7eWl3U/O2lMlIVCs0NkSXvC
         YULzPjVMscSWerpneBJvd5Rc/EZ/xLLgJTVkPovdDQ7skcdpiFSFlZ57xJz1s8OEfWQF
         5yYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869701; x=1797474501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mj9dj0GhLbQW11ZZ4V4U9W+BvyhKUGCPjXmGePpi9vU=;
        b=U8MCZZYB3xFUWzNZ6yHew7zI2ZKlKTU81haWV4RRehItLCPBO7yKRdu0HY+1kUs9Kb
         48HCrUkNmD1p1XrszTIUkjbjvSr7x2u9E734N9UmIAHwKJg15JgkKtoX51pjDPuR7qnE
         sxUSw760bCBuzl0ZyH3fySKHOCimEWdUpfucocu3Itt8hlA068UbGX07dBKScaMeCFCU
         3R3iCXQ9HKwb17kADbUR3f7Iht7sWP0001wFaE4nimkUsQB9ArvcvMiusAvIi4osLTri
         TTWQgWd8buqZVOc7QEdKrfX+jLbj17sW7vkgOtT8/XnyKUQ2+9MnSDIAHl7DCdUFG3n8
         4W6A==
X-Forwarded-Encrypted: i=1; AL+hErEZ0a+++pyZSZ7FQslzGM4w1aFAeBkDeMA76HIpT5pm0/NUx3jB/QyJPew2xypcrN2UQvsYwNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qk1+yN+UNwkNaTYwoZYNFKp4WhGEXY+Ybi3PuADwdeqKjWsfF
	M3OkBOwiPvuMoPhyybbi/xQaTDfsScMpFWA7JW6mkJexZ8JLEv3I6oMQaQYsCC7Tuss=
X-Gm-Gg: AZFdTZdhe5xYgUJ9Ma1iXsHKqwNOQbKSiMNs4i6Jsmcmai76F1SEYwtCvPv+2pi8OsT
	QmRCKGu/eRMYtiu1Ue2wverUI9d/QIJni4sk0AfzYMkGQMAQvSXS2sHIhe03uzjvJyom0GsOPoZ
	kpSWs3qHCTdLxpFcX9Tx3RqVH0AfNGiO+jNTPhkh+gPhrC9fFODGuene+9ixRj8xmEZqWnLHSPh
	EnxjKsH2ZYc4emdrcE9bsroUryU/5HVmFOSguaodrhti1lgFwHgdkNfDfGpSEcn4Tq+DoPFEtTc
	D3VhezRMclnYOXelJCCgasbzV8E+QFOGx1EMfZnVjqS5eWKQjCIPbccGkA8MgtfA/7aUWce0ZGg
	YGC6IPJ6OYo5OOB9AnpczRdCzd17151qC58nog/9GsXJkJ1bdXShHN4EgwK6N4EnptPRMBckWQp
	/9fbGTMZnG45I7MM/iiRLK/0noOIw5jMDIHhBGVf8eKqp7IB+YFpEnfUqqLDOgc3H31HkYRNEIf
	3Ma2qnCvVhTye4iIHVw06grB/Y18qi1HD7MM1E/V+IUH5aX3Me+J3EaEZNjGEdrpo8XOzSDrVo9
	h89pzqL6W9WYOfRgf8Kj9WAjH+WsGvFUqt2bcEpELV1UIU5rLy2c2bQ3bO61p2DfJ5KhvTUC7ld
	tXz5knaZvzF3RInQw6VyCnwKyfOYDQA==
X-Received: by 2002:a05:622a:98e:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e7da42f28mr65237381cf.19.1796869700950;
        Wed, 09 Dec 2026 18:28:20 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:20 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 5/8] sched/numa: separate VMA placement from scan continuation
Date: Wed,  9 Dec 2026 21:28:02 -0500
Message-ID: <20261210022805.3519876-6-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

vma_is_accessed() returns true both when a VMA needs placement
(east-west) sampling and when a VMA is already mid-scan across
multiple scan windows.

Callers cannot distinguish placement eligibility from scan progress.

Rename the helper to vma_needs_placement_scan() and handle continuation
state in task_numa_work(). Record whether an in-progress VMA scan is
promotion-only so a scan resumed in a later scan window finishes with
the policy it started with. The zeroed initial state places no
restriction, so a resumed scan that finds freshly allocated NUMAB state
falls back to the default policy.

This separation allows PID-inactive VMAs to be scanned for promotion
without treating scan continuation as evidence of placement eligibility.
It is a prerequisite for the following fix and must accompany it when
backported.

NUMA hint faults always target the faulting CPU's node, which is
top-tier by definition (any node with a CPU is top-tier), so a low-tier
folio can only be promoted, never migrated between slow tiers.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  6 ++++++
 kernel/sched/fair.c      | 40 ++++++++++++++++++++++++----------------
 2 files changed, 30 insertions(+), 16 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 0062294120d7..b825645cfe75 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -792,6 +792,12 @@ struct vma_numab_state {
 	 * A VMA is not eligible for scanning if prev_scan_seq == numa_scan_seq
 	 */
 	int prev_scan_seq;
+
+	/*
+	 * The in-progress scan of this VMA is promotion-only.
+	 * Resumed scans finish with the policy they started with.
+	 */
+	bool promo_only;
 };
 
 #ifdef __HAVE_PFNMAP_TRACKING
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 45c1e5990420..7cd8a667f194 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4234,8 +4234,9 @@ static void reset_ptenuma_scan(struct task_struct *p)
 	p->mm->numa_scan_offset = 0;
 }
 
-static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
+static bool vma_needs_placement_scan(struct vm_area_struct *vma)
 {
+	struct mm_struct *mm = vma->vm_mm;
 	unsigned long pids;
 	/*
 	 * Allow unconditional access first two times, so that all the (pages)
@@ -4250,15 +4251,6 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 	if (test_bit(hash_32(current->pid, ilog2(BITS_PER_LONG)), &pids))
 		return true;
 
-	/*
-	 * Complete a scan that has already started regardless of PID access, or
-	 * some VMAs may never be scanned in multi-threaded applications:
-	 */
-	if (mm->numa_scan_offset > vma->vm_start) {
-		trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
-		return true;
-	}
-
 	/*
 	 * This vma has not been accessed for a while, and if the number
 	 * the threads in the same process is low, which means no other
@@ -4282,6 +4274,7 @@ static void task_numa_work(struct callback_head *work)
 	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
 	const bool tiering = numab_mode & NUMA_BALANCING_MEMORY_TIERING;
 	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
+	bool pid_scan_allowed, placement_due, scan_started;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
@@ -4468,15 +4461,29 @@ static void task_numa_work(struct callback_head *work)
 		}
 
 		/*
-		 * Do not scan the VMA if task has not accessed it, unless no other
-		 * VMA candidate exists.
+		 * Do not scan the VMA if a task has not accessed it, unless no other
+		 * VMA candidate exists. If a scan is already in-progress, finish it,
+		 * but track continuation separately from starting a new one.
 		 */
-		if (!vma_pids_forced && !vma_is_accessed(mm, vma)) {
-			vma_pids_skipped = true;
-			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
-			continue;
+		placement_due = vma_needs_placement_scan(vma);
+		scan_started = mm->numa_scan_offset > vma->vm_start;
+		pid_scan_allowed = vma_pids_forced || placement_due;
+
+		if (!pid_scan_allowed) {
+			if (scan_started) {
+				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
+			} else {
+				vma_pids_skipped = true;
+				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
+				continue;
+			}
 		}
 
+		/* Keep scan policy stable while processing a VMA in chunks. */
+		if (scan_started && vma->numab_state->promo_only)
+			placement_scan = false;
+
+		vma->numab_state->promo_only = !placement_scan;
 		cp_flags = MM_CP_PROT_NUMA;
 		if (!placement_scan)
 			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
@@ -4513,6 +4520,7 @@ static void task_numa_work(struct callback_head *work)
 
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		vma->numab_state->promo_only = false;
 
 		/*
 		 * Only force scan within one VMA at a time, to limit the
-- 
2.56.1

