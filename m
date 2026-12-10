Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869708;
	b=r2O0R5d9V6eiaoJmWlQvgxXch2ReJDeRlDrum2NhNt6xtayeXOoAbIkhiqedXwYO3Q0T
	 9eiyN7Tu4OPKk76IQQhz4oEN+32Cg1zbA532eWe0WAQnnuY68zNI5g/I6CsCEWIAWftQR
	 HFNXoDrqEiI1nQz5YivzMKN5Wyx5jKfcOog0LJOh4ROm+3qR8hQpwJZ6hnysowd8yH+Cd
	 gqEggYKiCWusrtdTvzTWYZUPeulsM+U85/W76Ey63diD0G8TrifHIDl6EsvvJq5bCotXm
	 7Vw1ON/Mx7Jm2+Ah5/A7EZap6a57U8EvVOUJ3gZFd9LkAYIHtme5nUIJOTMntCwLpQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
	b=pmZyHVM78acEOSZAITefPlLPW6snSP6sBVnVvZQUiaL5FONgqdD9vBZ/4h5UZWN8Bw47
	 ez5x5aN681faavL7lF2NBr0fn4nKNaSSdhMO+S6e0Mk+ebbKm0yZX04V1fhgmJjE0eU1Y
	 XlS2m1JT0PxOLd9V0mo6Th71kBGfQ7Jpx+yOShP0gtXdJjC4QJa8GxqEnQP9G7jBZR1aY
	 J29jyU9OzLDRK7VwXnc9/GkS6ootpltiOhbiwLY46oxTzfiVJ68pgnFBrVwmuxc/7V4y4
	 RmwfsoPOrJrrj+vCYimyGpb3/u6AVP/269XPaNbcdxffIyuqSar1SvVUPPnG5mFtlWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AdoJslpk;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69B6606A33F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69B6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AdoJslpk
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53664b4860bso1650801cf.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869707; x=1797474507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=AdoJslpkp59pdkHesZYFkD60xdOuAMlvGdpqwK1njjpqzHMOD0+nF5ZI0RIDnnk8i9
         W7wBhHmzhRt0/+RzWi6FIUknzU6raCUnXwOVoDOCF+vhqzPNIktmpTmRvczCFoWHxIYi
         nPovRLih1VG0kmLRmlPmMnxx4Eofxq0Q7RQrJuTqhmXrY0Tyzhe/a2oOTVdYLHjoicIS
         T/QehEqCXwnGW1E9PJyxuT3V/A+s6ZsrCJTHmPRsq7tYaIgj2eMq8jpiRKb9qKY28OdC
         6dP170RppvIVyX7drMg9UzQHUDT7lOt4WNYg/Cj3dn11t4ZnASpLuGmzKrwutZntW6pg
         qmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869707; x=1797474507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTAGkLXEPLmvvnBjt/2VqN9sOF3nia+4e3FiKNyE/sw=;
        b=b8vh77n4NUM16/GFVE2uKHDnQuti8XjC7Vdj6zmwDjYg5Y88IDKAxno8q/gBnAM3d/
         etA33hG/9qomnDDiBUi8bE1Rj+ZHmcgIpZp56wzMa4gCwY9XI4ZKK2buD1F9lPD6pKGo
         fQIRo891mLFlXnnbfzEPanFH94WqDXUWbRrjlRi3ZsCPwARSNxfBYnBgCY9oWtCcpHSV
         9ugI69WSBsw82Pj0csVnX6rzxmiKnSfHMzGmw7nuNaOPxqBC3w8CFI8Sv6BAV7jWj+RR
         fu2iLoqSm9xh87X+kTjKsR0tjOeXDjjahaJqm0xGzhXxyCi9y3TN2v+haXAOvYVBXGWf
         6Yww==
X-Forwarded-Encrypted: i=1; AL+hErHxCrH4im0zsrQWlz65kdoeTKJ4Y2j6iA6ERS2Dp1xLcMiSdPTuKBw42gNFEknXbB02DtN9FtQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GDD6wVmpSzDvz5edFEOnU0esact6MZUPxL2NahRKiugb1XmXo
	0X0YwWFshATuirSIm39YNnl+nPfdXOb5tCCTzfGhjK4IaUmuI1rCOAOVsyNu60Kg6Zk=
X-Gm-Gg: AZFdTZdzMDHjkWIc+0xjAwF8LwSsSth/UI4IKn4EBm/l9fBuSDBD+EtXUV2YFXAJNqN
	Da8yupCoTdm5NbB7nLHDgZICtEU942c0y0MnPkCFOEHn3cyHvLOf99QM5nyUqcF1OgdQyd8aNdf
	Hp7fdEnpA5HWJERJy1OBF8TKguipHnbIIwzTpttJAcURti4BxPoNc+plfc68Z3KbHx3ovq64YHY
	HGdgbOPWPct5l/Dve5iQC7vRczIzg4GrFkGPwonw4Zu48c8raEiavIEEh9vSfEFAMJgAB77OWNH
	TbvvZJZw4Lm2z00qvlwl9n8+bmhD6Z3LFyv7P6opnYS4ttqwVYltyChMQN/ZX82gSbmNtCWfg8b
	lHGADKSrxaeBZiPb2XYG2uveEXfsP6igHKwSLqpKO9d5WcFVVNeGFY22JcB7WBDDKDWYcVvx7qF
	qqtu4agPAbaf17gQd4hezlAv0AT2nTClXNugeNPgj9MAEIUy0QyOEfNB7dqg4XzmYN/W1EWf/V9
	dLEKO1RoQWR/pgW3d5EUEPpWwakez62CA8ygGUB6T7K4wpSO36MwaxGncYBcYfJ1tiMV7Vb7gyO
	Q88t2iG2mbjcxFHbpLfVB+4V79lbtkoZ2Nhek+0Kv4dX+fjI2Om0PIlzFpHpM8Fg1PKo74n0wye
	VtfMV/BvbOdgo2GAuovht/gz4vThH62N/8wTkswDmKjjK+8qT9v4=
X-Received: by 2002:a05:622a:580d:b0:55d:330f:e2d5 with SMTP id d75a77b69052e-55e7da59c90mr65969361cf.35.1796869706439;
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:26 -0800 (PST)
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
Subject: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
Date: Wed,  9 Dec 2026 21:28:03 -0500
Message-ID: <20261210022805.3519876-7-gourry@gourry.net>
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

Commit fc137c0ddab2 ("sched/numa: enhance vma scanning logic") skips
VMAs without recent PID activity. Since only NUMA hint faults record
that activity, the filter can suppress the fault needed to promote hot
slow-tier memory.

Let memory tiering bypass the PID scan filter. In combined mode, use the
placement decision to restrict top-tier sampling to VMAs that need it,
while inactive VMAs still receive promotion-only scans.

Make this decision only when a VMA scan starts. placement_due is
evaluated for the current task, and a partially scanned VMA is usually
resumed by a different thread, so re-evaluating it for each chunk would
demote in-progress placement scans and starve large VMAs of placement
sampling in multi-threaded processes.

Track the last completed placement scan separately from scans of any
kind. Promotion-only scans still update prev_scan_seq, but do not
advance the placement-starvation horizon.

On a host with 768 GB of DRAM and 256 GB of CXL memory, one large shmem
VMA consumed most scanning activity, while 2,537 other VMAs covering
84 GB were skipped as inactive. One stand-out result: a hot 20 GB hash
table ended up trapped entirely on CXL and drove CXL bandwidth
utilization beyond sustainable levels - resulting in a large regression.

With this series, the hot hash table ends up split evenly between DRAM
and CXL, tier residency tracks runtime load, and CXL bandwidth
utilization drops from 45GB/s (maxed) to 5-10GB/s, while DRAM bandwidth
utilization increases from ~200GB/s to 250GB/s+, resulting in major
throughput improvements for the database workload.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  7 +++++++
 kernel/sched/fair.c      | 31 +++++++++++++++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index b825645cfe75..14aab309d49b 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -793,6 +793,13 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for placement.
+	 * The starvation horizon in vma_needs_placement_scan() counts against
+	 * this, so promotion-only scans cannot postpone placement indefinitely.
+	 */
+	int prev_placement_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 7cd8a667f194..3e1faacca6c8 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4257,7 +4257,7 @@ static bool vma_needs_placement_scan(struct vm_area_struct *vma)
 	 * threads can help scan this vma, force a vma scan.
 	 */
 	if (READ_ONCE(mm->numa_scan_seq) >
-	   (vma->numab_state->prev_scan_seq + get_nr_threads(current)))
+	   (vma->numab_state->prev_placement_scan_seq + get_nr_threads(current)))
 		return true;
 
 	return false;
@@ -4431,7 +4431,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *work)
 		 * Do not scan the VMA if a task has not accessed it, unless no other
 		 * VMA candidate exists. If a scan is already in-progress, finish it,
 		 * but track continuation separately from starting a new one.
+		 *
+		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
+		 * to proceed when memory tiering is enabled.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		scan_started = mm->numa_scan_offset > vma->vm_start;
-		pid_scan_allowed = vma_pids_forced || placement_due;
+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
@@ -4479,9 +4483,18 @@ static void task_numa_work(struct callback_head *work)
 			}
 		}
 
-		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && vma->numab_state->promo_only)
+		/*
+		 * Keep scan policy stable while processing a VMA in chunks.
+		 * placement_due is evaluated for the current task, and a
+		 * different thread will usually resume the scan. Finish an
+		 * in-progress scan with the policy it started with.
+		 */
+		if (scan_started) {
+			if (vma->numab_state->promo_only)
+				placement_scan = false;
+		} else if (tiering && !placement_due) {
 			placement_scan = false;
+		}
 
 		vma->numab_state->promo_only = !placement_scan;
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4518,8 +4531,14 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
+		/*
+		 * VMA scan is complete, do not scan until next sequence.
+		 * A promotion-only scan did not cover top-tier folios, so it
+		 * does not count towards the placement-scan starvation check.
+		 */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		if (placement_scan)
+			vma->numab_state->prev_placement_scan_seq = mm->numa_scan_seq;
 		vma->numab_state->promo_only = false;
 
 		/*
-- 
2.56.1

