Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546700;
	b=geDAhFHL77B5gJeBRSUz9dU3U+13mDIbD0sZaBTi+il6JlisbZ7MGXOXRvPYf0xh7OA8
	 d2oubJmzKEcczuwtRzU8OQ+S6TRFr7eGaLI+Jd8wf9qdNtoT7/7kD3Dbtx2xA9IfQdr1K
	 JHawLlg+XDL6OkrL8vaz52UvO41zbAm5ewR97xLymOcQin1y2HuLyDtqyuzfcb9gxbhns
	 zuqnbsrW0vy/TeFEYeaK6D4/VkoxUF9rIezpcT+WssuCOpEmYjqXctRp/zZL7EXJHq9w3
	 DHsbrjz4nJZgBSXAwd7GKBmj6ye5UUFcPsir44CSJ6UGRHEcjrM7LgD4wX0GdNsIAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
	b=XqjVUeYUdpUe37byTFNlgfYjJRatlhFQOl13FuQyX6E2AHym2eB7ue9im054pBzGBGK1
	 Msj5krs5mqlbzmJ02y6fp7X3mMwbgFbTW67cqzuRTY5ABy8/j/CNBD8TRjVlyvHu60zrx
	 Sikh9AjKCaiWPF3ZQNA8dQrbc/EroY/jECEXodlqJtDlVbupSgFG7Zu78CKtURUoo+thZ
	 lR2AQf43R1TZaf5PGEFuspArtZbw5lrbLI4Tt6DVX3o3nEls1AAhdZ4rxicxF4ItSVfgL
	 tFl48YiY5DJmvxBYE9JdCW3AyP9m126OBEYL7Y1xpFh+5j4JRfZX+Z0vmJuv5yplXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qYGelacY;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2C6606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2C6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=qYGelacY
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7a49a38eso158677137.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546699; x=1798151499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
        b=qYGelacYzqA4gB2QzKv0ky0bzXjODF5xjmEtpnUcOAru4I8v+FRlVqrWsUUfC+6fsv
         zymzQNQOJh2yrGxIReu/aNW7d9K8PiJecA6Ixu4imu3siWZcCQvF0/3fSWfcF+3UbDGk
         FN8XDJxU1mnMiIDXE1xnxWEPnoLrefBp5+2jhfOrGyM8z9lL6+P6JHElNclDd9dF4L9Q
         UU9UA+LiqBSGnNoOQ5m72FTZHb8Rcr6DznOXykt/9iljQLw38/QQp+wAn+F8Yq2xMa80
         npcjlYqQ+/uNKA/xkTlfvgwCkkKSvDIYtXW3tlHmuXES/NDuzseALt4lr3oFc576lNuV
         e/BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546699; x=1798151499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0pAlCZq8IfrLg1HWIh5DLnNlRAJetyxK7UR0V88/wVY=;
        b=QM88FP3P68Fzj45O1XAAWDolcxvhZHgssOdTnUpB1eWaDQSql1pKA6nuyOpbk+avcx
         TL5NQ6HfAxOYFibBrt1kQQdQNr/RI7IZH9IJfSLDAU6l3CwFQNsgi67A/PCOn/y/svr8
         XbLOXGjp4I4PDc3usFBE6ee5gZWiVwI8h+vNRE8+Zek8Cy33L2ZBwFfEO3HFjBJYZgWJ
         SYmEocmbWQDsGjM0bYQgQfpHTeNSsPQnsyjyxSxzO34rWh2QzMEe+eD+B0uMr+pO06hj
         vaoC19K0pnYK/g0toVNwW3RpxWttJ2m00ixQ7FPxa+YXRMbyLZ2q4bv4S3HsQoFL5luE
         c3uQ==
X-Forwarded-Encrypted: i=1; AL+hErFpAqfcuMgWMIBkmpIG6c7hcPSMj1qG9X2LQEeOHb2LeybrZXqLq3tqFdoTOlDLOPATVuEBvYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsHHaPlx5afH4Xws+iqAszLzhFfMBVQtQaC1EsdHT5XvG86CSX
	tCZa45Juxjqo1YL9D3U5h75CAiDr1/9KPg4MjwDYs3o9AXC2p/7G5psz3oDknGEgURU=
X-Gm-Gg: AZFdTZdFEKcUTmIwFE9V9PCM9dkub39cVZTON9iPfINIKU0FKdTO7fxIHvYO4qj5aEz
	NYrBKMlsRWqLdr+T79oiFWY7bLoOTahQ+E4Z51A21wKBoW4T5DjUoHGqpVL6lDl/evXDq8dMZQq
	7f4Y+1XpCxAFN3kTgS7JseYMUIw8tU2h0QSdXRjnEZpHaY3sGZ856YZ04G0NqfGT5uwMJ8EXQuG
	vzUWXMLOnZuktJm170zjWB5gh42+GZLC3vnp4WCwMUOKk9cwozid1gLwn0qzJyfi3dp4wAq5qnV
	nJ+5Theczw5LtvifSoJTxZ2BNcJa2XREmzIFTQsPl8egTc06agV5uqieoTaXzphQcte7k7q+ZM5
	iepqJ+LXlrohyJhVPNig+hmaJV0btRIlngDlBJ/Dy9YARMzrl/ewzynCF7SMGNh6f2L14YEIb5E
	W7rKUiXIGLBsosCbYYXW95yyVBobovM3fMcjsaDI9sPjjWSsijwxVr+qUNJlbdglG84lOlvZB6r
	B1S+LRR46swj2IdyPJQ9gnOFvfx8yEKWcVtcF2XYeGMtfsN7fu9xxU3G6aZW6Q6aBe+GYxkr/qy
	qZQWujAptz8li2jFoFNHdgob2fonnrdOAlkVZg6AcSAPwuYrTH8VNePzHMeaITpnEUofOcyUO4c
	GKb8ss3pZIDjirv9wGaV3FTbrEu4=
X-Received: by 2002:a67:e709:0:b0:7db:1d04:1bd5 with SMTP id ada2fe7eead31-7dd6c1f8747mr1788657137.19.1797546699045;
        Thu, 17 Dec 2026 14:31:39 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:38 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:20 -0500
Subject: [PATCH v7 5/9] sched/numa: separate VMA placement from scan
 continuation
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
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

Test continuation against the window's local scan cursor, not
mm->numa_scan_offset. task_numa_work() holds mmap_lock only for read,
so another thread's overlapping window can move the shared offset past
vma->vm_end, and vma_is_accessed() then treated a VMA never started as
being resumed.

Only the VMA the window resumed in can begin below the local cursor.
promo_only is shared by those windows in the same way, so mark its
accesses with READ_ONCE()/WRITE_ONCE().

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
 kernel/sched/fair.c      | 46 ++++++++++++++++++++++++++++++----------------
 2 files changed, 36 insertions(+), 16 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index dc73f9f5a51b..f57e3c383c09 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -791,6 +791,12 @@ struct vma_numab_state {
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
index cd16e2b07a98..35819f566534 100644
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
@@ -4464,6 +4457,13 @@ static void task_numa_work(struct callback_head *work)
 			vma->numab_state->pids_active[1] = 0;
 		}
 
+		/*
+		 * Test the local cursor rather than mm->numa_scan_offset, which
+		 * other threads may move. Only the VMA this window resumed in can
+		 * start below it.
+		 */
+		scan_started = start > vma->vm_start;
+
 		/*
 		 * Do not rescan VMAs twice within the same sequence. With
 		 * tiering, once a VMA was skipped, stop moving the offset the
@@ -4479,15 +4479,28 @@ static void task_numa_work(struct callback_head *work)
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
+		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
+			placement_scan = false;
+
+		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);
 		cp_flags = MM_CP_PROT_NUMA;
 		if (!placement_scan)
 			cp_flags |= MM_CP_PROT_NUMA_PROMO_ONLY;
@@ -4524,6 +4537,7 @@ static void task_numa_work(struct callback_head *work)
 
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		WRITE_ONCE(vma->numab_state->promo_only, false);
 
 		/*
 		 * Only force scan within one VMA at a time, to limit the

-- 
2.56.1

