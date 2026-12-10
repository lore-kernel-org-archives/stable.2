Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869699;
	b=E6axmgpEtGnw4EJ2T0SFvjQqX7cfsX2rCuiQFgYb2jDNyWcA8BIJsIu4W1kwnTAvF3rd
	 v+O2uRAOJqhIBFdcdMP5hzEd90N9C9vu8Z6RCK4/ONUGTXiTW2AK83rheegTUjxSfFPtJ
	 FaK5JAg+LEUsZi6gH3Kn1CYFYLFlPztwj+RM1MXk6orne9OMF2EsCZ4F4rnhnHeSBiaWy
	 X3TOCdddv7dK5WH5x9JLtCN2+IvvLouLvOC0uV2wT5VEP0VcMHoZ5SbJvyLA8YZh+X2uj
	 rDF5WKMBfFB8QmDTVaz7J0FzTXjRWRx40aDe0qRlAzy8bQrVKRRmQDHBSzRIt5KlmLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
	b=pWtEgep4WE1N8VXYQzsLI+lVQ9AnsUZxarQ4h03cWbyZ8sx73zS7vUBIeil3ihOjeMmh
	 Bj2YEitK3/o332kpW20bkuLml8pWE8OqBsC+Yt+ct2szStnDjxcSV6qLBTudb/0Y54T6F
	 gZWFZGF9B48Vqc7mHNIC/DhPQYz78OuOnXSWEKr740Bmcza0sObymVU3MptZhnICYn0aX
	 /aYtsCA1m8uFy6eocX6qdkep1lA4Ub/G6YcF4bc+QaalvYfM+r0o/NIWKichmyxN6ZtyI
	 w/huVN5Pl1Y0TPDPDZ8k/mOgb+jirknqalPsIYZtZmn/UWqOjhoXgE932zVOnM/BAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vCvuJc4b;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D31606A696
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D31606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=vCvuJc4b
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923b32790c6so16251336d6.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869698; x=1797474498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=vCvuJc4b+J+3Vzmtn446/Y7UZG84JnsSEjj9cT2vREF8GxeGczqjb+sx3CQyD+iP1V
         WxdamRxiSuFkoM0LK/hbnQ/rkue7phQ3ZDGMr2hGWg6mU3hTYTpxxQCJN+46UA/EaTqJ
         hAVJMYulqn5f6Zqd66DCSKHp3YPkFhVcbs5x23m5yk3GSUr83ysNW3mr2dhcRfTsFBr9
         YZiVaHTJUZPHYjKT2sQen3gKL5LcdNHV0Zs2mVhIhUj8AMhChRvNGjaDi+GW/9VU4MpP
         cWdqjWps5WJtlop0A/A9XKu01mI+8p2blg60FKYeo0Z/ER3GFomBXJBxu3nyX1Joscv6
         AtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869698; x=1797474498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A8cXUPbUklAOb5piWolhBBSZCzsieZOw3THmISCtsnI=;
        b=LGdXjzy2KL8JrnOJT18r7b7XPCVEw0kXO7Z3hYjI8XMjX6TfZI1JCe6WvBZo0XMJ0D
         dnClzJwOMQ4DXnjd7+k3W+OxoHDVvrOjhSZKVYZ9RzezJYK/4oenCtiDr5z0OI8J3MRU
         gC/OCAOH1icvdfhewBA0UVQHz/VV+QAKRdKrzBVZkuCZNR+HSSI1JMJ8pRjt82KsjZ29
         EtpuXE72pyy97muV9LUrke1/O2BMLNd/zkKeLftuXWH0kuT2+uG7oBz3a8ZnTBLDSUNU
         Vd4HvN6f0osNq/KXb3EvRkl+ZIcl1NmMdVtJlJQUCrN3Y48AjhZmCeDBmHth2QGcq2QG
         O2Ig==
X-Forwarded-Encrypted: i=1; AL+hErEs2H99X1Mz/GVW3b5XJtIAMk8S2q2wMVtJBt7iCw5q+b+RUImksy6zASlzYFlxx+mjlD8DSHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5zhz9nHclg/iEEhxwHHqQHxGnsO1lWfL+uYAhBUuqq0X8HwAx
	djwHWyqcRCI11EPgqFSEhU6/aDTnwsUwzDohp4luXpS3w0Ywpe1wuYOWTRh6yudgM1U=
X-Gm-Gg: AZFdTZe30zrYgjAJyXVdRBzNoKpt2KpuWmD09pUJhhRlTENtxqVuGYOvvo6Q0SWGbgT
	J2MrXX4sL7z4fplgmrRXSNWpcIc6UGulXRAx3n0gy8Kh9dInEaqsns2JJqRs723fdXbsFvQT7rG
	auUHgj2tHibwlkr4Qd4q/psCUBBp0D/wymtFGwdkuKGzaNItafbgu1WgU9nqBQwtiVnfnRED5s2
	s3JZ6JOIufTG500H9/yiTVpeJy9F8OR8+UAdI0XwQ8UqivrgaED0rpupFi7/Hd6S9tOOpYt3tdH
	dwIoC2zTDMpJaxblxSybhP1piCC7EjhRLYxIAbYZdcKkpyvbUla7NrcVVJlUqk21Wyc8hMPOFJt
	g6ZWPOIzjACIsU63ngSrQ9RsXa2CCYkAvpSBksDuNTofkHZZR/H4o7n1UsPXPJYYn8wOaAqNjXB
	mKpkgwZD3f9SluRxY/Tmwh9r3S2b6UsWfCeogKVL8xWLndY0TFrP/6o90aAa20sZKkc8Jg+iwrM
	RkaBeJQFaFaJTT1RGdozJ3/Z0c6NCVaED/4pPf5VeaXR+ty1i260iDMkXzfdBJpj6xUTh4FH/qy
	x2VbmKXOc7hcu0sIEA4AirC2hHkuDk/W3pvbiG7HmpH99wLto3xjiFaDU+0jAS4lxBdufJpgJjT
	FEHDguyBGz7e6km1rlvIlYcAlXUEI
X-Received: by 2002:a05:6214:4115:b0:921:d850:34cf with SMTP id 6a1803df08f44-923c36c849bmr72167506d6.44.1796869697497;
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:17 -0800 (PST)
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
Subject: [PATCH v6 3/8] sched/numa: scan read-only file mappings in tiering mode
Date: Wed,  9 Dec 2026 21:28:00 -0500
Message-ID: <20261210022805.3519876-4-gourry@gourry.net>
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

Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
shared libraries") excludes file-backed read-only VMAs from NUMA
hint faulting to prevent east-west placement bouncing.

This filter hides hot file folios on slow memory from promotion.

Scan those VMAs when tiering is enabled, but make their scans promotion
only to retain the existing restriction. Keep the historical VMA
predicate unchanged for backport-ability.

Decide the walk type for each VMA from the balancing-mode snapshot
taken in task_numa_work(). A VMA gets a placement scan only when normal
balancing is enabled and it is not a read-only file mapping. Otherwise
the walk is promotion-only, and without tiering the VMA is skipped as
before.

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..18b77a31c1be 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4280,22 +4280,21 @@ static bool vma_is_accessed(struct mm_struct *mm, struct vm_area_struct *vma)
 static void task_numa_work(struct callback_head *work)
 {
 	const unsigned int numab_mode = READ_ONCE(sysctl_numa_balancing_mode);
+	const bool tiering = numab_mode & NUMA_BALANCING_MEMORY_TIERING;
 	const bool balancing = numab_mode & NUMA_BALANCING_NORMAL;
 	unsigned long migrate, next_scan, now = jiffies;
 	struct task_struct *p = current;
 	struct mm_struct *mm = p->mm;
 	u64 runtime = p->se.sum_exec_runtime;
 	struct vm_area_struct *vma;
-	unsigned long cp_flags = MM_CP_PROT_NUMA;
+	unsigned long cp_flags;
 	unsigned long start, end;
 	unsigned long nr_pte_updates = 0;
 	long pages, virtpages;
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-
-	if (!balancing)
-		cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+	bool placement_scan;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4383,13 +4382,22 @@ static void task_numa_work(struct callback_head *work)
 		}
 
 		/*
-		 * Shared library pages mapped by multiple processes are not
-		 * migrated as it is expected they are cache replicated. Avoid
-		 * hinting faults in read-only file-backed mappings or the vDSO
-		 * as migrating the pages will be of marginal benefit.
+		 * Shared library pages mapped by multiple processes are limited
+		 * to south->north migrations as it is expected they are cache
+		 * replicated. The benefit of east-west migration in this case
+		 * is at best marginal and may be harmful due to TLB/cache
+		 * invalidation.
+		 *
+		 * Allow promotion as a cold page incurring many cache-misses
+		 * under cache pressure can drive considerable bandwidth.
 		 */
-		if (!vma->vm_mm ||
-		    (vma->vm_file && (vma->vm_flags & (VM_READ|VM_WRITE)) == (VM_READ))) {
+		placement_scan = balancing;
+		if (placement_scan && vma->vm_file) {
+			if ((vma->vm_flags & (VM_READ | VM_WRITE)) == VM_READ)
+				placement_scan = false;
+		}
+
+		if (!vma->vm_mm || (!placement_scan && !tiering)) {
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SHARED_RO);
 			continue;
 		}
@@ -4469,6 +4477,10 @@ static void task_numa_work(struct callback_head *work)
 			continue;
 		}
 
+		cp_flags = MM_CP_PROT_NUMA;
+		if (!placement_scan)
+			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
+
 		do {
 			start = max(start, vma->vm_start);
 			end = ALIGN(start + (pages << PAGE_SHIFT), HPAGE_SIZE);
-- 
2.56.1

