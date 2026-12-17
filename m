Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546698;
	b=yp0AqsRFmUwMac4zX8o5jn0UEKTaeXUcdVttOL3QbeSEOnQ1W489C66g/L/2UgYlFQIf
	 f9QnwY8o9vTS0ATUYttfzVpYkETtHjEL+NkX2kiKwwALpJ2rTw/W2b+NhpUQHa2EbDPwz
	 DcO0fbzLS4SJzdJIl10fu8GC6WgVEQLFjXAru2Vz6Fpaamw6/knzBZzLHiG6PF/lsusnZ
	 TB/jPBRoCihUssOxmvXRDgXiSh+IBBtXiAw9eKULsmsjwLsAOCEOHQ/kSiLud6CS/Ghzy
	 clhFA5o+iBp9U+0lre0CCQWSdeB5MDt75srtl1TO7tcIt4ErtFAsDPaIVVNQDzFUQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
	b=JgIEUqEIQpDQXZon8CSC4vzCUDAd/GUDY+aeLnkOQsnSOQQOXkw4vWsfhJsQORh7iSlR
	 C+HvgelSGL6ruyurAxD4H57gZ6CeE3dXhLVKmfLdz7NhRLBt9cGRwrXUTphE+QYkCgE+b
	 EpIV0r03Zwi9Z/ksIQGRUQaio5ExQlXZOnkEd29WwdCnBg/Pce0uSeAINIlyd33it/mZI
	 R0Fiz0kPv70jEJQxoDWM3fLydBRY8RXsQP2oQBjPdpQXwyNneiP+g11cyNRftzGuc2GtY
	 GLQGjRark4WlMnA35R2tHDZ32i33c1EMnjdalIkDMUQcDUmA8o85eN9+P+MvzR7ektg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=aP+F+SOR;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FC2606A696
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FC2606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=aP+F+SOR
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91c847584b8so575136d6.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546697; x=1798151497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=aP+F+SORa+kL9f5Il3fnPu7S8kfM5pjdLBhqSHcXTSh2lSKNPbcre/xIZ6Nvi/vfCP
         thDWlvdZBvzxnoFGKCykiZkpEFec+zJUAzXHjVt4P43V5ZVD/dWRcFHAFPLihAv+Qc61
         Eb3aYdZGXt1zwNZSlq+Yk1Pqj7M9PpY5MYXR2Yt+AuTOTg8ryAMg0k2JWU8mn6lmpjs5
         3RRcYyEEiKVOOqzIwighh7NTuX4GX5ZPbk6N6HsAym873DIKtUMKdO+9i5JbC8DNMwVB
         N7Sg7cIF5I0t4LjoTCwFS7UXZ7ypB9PBbkM0EWD45lHVtt7r+yiZ6NLI9YIoLsksJiSG
         HM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546697; x=1798151497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbTk6zG0owFV/ky/HuVKI3vkZIjXPFmj6ftI5f13Qno=;
        b=g2Yvy5/jh41vkWmJ1MH396yzrIYnDsyznTWBbPI67/pYGR4OUQ+A+ewtyrR+DSZivi
         IUxOdodyPkakMZzDX8yWgvmiyE5s0Re2eGoNzjxBMOf4XOdlN7qo/Pg2J3MNXWw67Rv7
         aQrWPHvWlUGODGLtezu0mrwASxG0dnoLQTr22cvGPqdwB+LdBIQ9TEF7k3M96kNNhHN8
         7rSgbyVDjIWU+St2yaQfTWoNiZgjLCdGnIElupWSrNA5YOuI23PbZsf9iu7r/WDOepy0
         7K6XiFrZ2n8t5hsfNuRA1cFTRh0RUoHJgDWaGCkYj0VhOw/OFR+9qqVOXy8R9ET5wfjC
         4F3w==
X-Forwarded-Encrypted: i=1; AL+hErFlhj9YrCbyRRmz6PYB7W/YqfxgPJNrnK8xZShq1j4NxNb+qXfuFne2HJ02NPRU1+U5tKVHZSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1rp1w49fDVUUm0LgrjKxmzoLHGwOLAZulktiK1qTcVT8WBFHw
	j87ZgOCUEo/Vm5Rae7gMI84UGzT0QAUeNPRZDbWWtXJWj95OB0+JQTx9+Jo+PpDIusQ=
X-Gm-Gg: AZFdTZcxJIanUEJj0uo3SjdKdjHcCbpB5pm/q2KqbaXo8+0d+jIFaAcQQ1uXg+MaWgF
	14tq71awLd9fTHxDDt2kl7dJv3PRUhsU1jiVsNgXXuydTTxLx6nkjShWjgQ2HsDX1ItHpCSPKKy
	PKO8pYEOBf1I1dWt/pdfmCUH6BhGb44su1++9iETlVRk6kvo7UBzhgUAoszl4YMmVBxOl9v8OVe
	qoDiLvyyun8wHnLuy/AofZLyIW7rg4mSjr/H1ifAA0LfebasZwudmbd8mjcpiiJDLsAI5zz9FHl
	YxhrbVoyZ1GgAp7pLqv7xaFKpnskmqSpoFiXszXayTyN6I4HoNIuB4A7q7zM3qDseegEfsdUVX2
	iIvs1//W9iD7hD2qOTnQmjC/OI+UkUGMplc8spMEn5kolrWGGZOMOBnHSN7PekiLJjMf+Tgcy4u
	s4WhLa6/0y7BNDxtmbwfwROP9xK7EdiH1mu0+iLuAH8F8zmPVOcIWyVoCzW/vAi+GdG+jvwUway
	YWRA0/IlIRbC/dnKTs8LQgiohjHf2oQY+7rNHkXKKSFFnzMPNtEtvwVEvZKLQxz+LgPCk89q4FB
	3OKvzXjwxetW/6hcqd+qRkanJRUM/ie/LNZHUJDlecg4yVgCb92ogJgWeKmQR6uCvV3DkEP7/HV
	8kZaBI8WlVbJPVx6LNUQbSaCfbWeFzbrYZMDiGg3fNMZL2d2OIg==
X-Received: by 2002:ad4:4ea9:0:b0:923:b3b7:4b76 with SMTP id 6a1803df08f44-924471cc96emr100075216d6.7.1797546696994;
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:36 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:18 -0500
Subject: [PATCH v7 3/9] sched/numa: scan read-only file mappings in tiering
 mode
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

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

With neither mode bit set, which happens when balancing is disabled
after task_numa_work() was queued, every VMA would take that skip and
report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
walking the VMAs instead.

On a host with 768 GB of DRAM and 256 GB of CXL memory running two
database services using ~430GB each, 169 MB of their shared 185 MB
main binary accumulated on CXL and was permanently stuck there.

With the change, the binary tier residency tracks its runtime hotness.

Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory tiering system")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index e859b4e5a78b..b031361527c1 100644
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
 
@@ -4311,6 +4310,10 @@ static void task_numa_work(struct callback_head *work)
 	if (p->flags & PF_EXITING)
 		return;
 
+	/* NUMA balancing was disabled after this work was queued. */
+	if (!balancing && !tiering)
+		return;
+
 	/*
 	 * Memory is pinned to only one NUMA node via cpuset.mems, naturally
 	 * no page can be migrated.
@@ -4383,13 +4386,22 @@ static void task_numa_work(struct callback_head *work)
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
@@ -4452,9 +4464,16 @@ static void task_numa_work(struct callback_head *work)
 			vma->numab_state->pids_active[1] = 0;
 		}
 
-		/* Do not rescan VMAs twice within the same sequence. */
+		/*
+		 * Do not rescan VMAs twice within the same sequence. With
+		 * tiering, once a VMA was skipped, stop moving the offset the
+		 * forced pass restarts from: read-only file VMAs complete
+		 * promotion-only scans there and would carry it past the
+		 * skipped VMA.
+		 */
 		if (vma->numab_state->prev_scan_seq == mm->numa_scan_seq) {
-			mm->numa_scan_offset = vma->vm_end;
+			if (!tiering || !vma_pids_skipped)
+				mm->numa_scan_offset = vma->vm_end;
 			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SEQ_COMPLETED);
 			continue;
 		}
@@ -4469,6 +4488,10 @@ static void task_numa_work(struct callback_head *work)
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

