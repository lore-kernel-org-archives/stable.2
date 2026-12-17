Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546703;
	b=LxGaPw4a53ND6Z+NIJg3Ys913H2VdCNjnp3cI6KKOsEgSDPpKqIVFgvJSuQgY0sQV9CS
	 cbrdS2ObGh2mK353BI4/nIfaKhKWh++KUWcDnok/Rg2B0440BHbt5xhUnkSSL5duRcy12
	 OTkz5oa9MnUNKz4EZbNn4CaNwwKp9r6+I2h2yklvtF4QMs56lvhdGROyHCfsjbIw10gCT
	 Hn9E1OH++rdArV33+BwSRpwDgFM/IBnZBVN6knSQiC5OesgGN1bpNo/vhUfbIu/RIuwZ2
	 qntwafqwUWNDW320bFAolNSXDWoS84GYQQss7xX4bh7rkUBtlv4/6yOZeHrQu5gLjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
	b=gAlPyrFKLJgjkG/m2V9ctwFZcJE4nGMJwSTC7DARZ7treSPYSaTJVFL0SjdTHcVpJTG6
	 hqphi2V2qXIZPpAvkqHxQ8SrEVUMb16Obky8y7XaJNtjfyjgJi4B+z2cJz6BnyTTf5hPe
	 L1TxaHhOyNWzvg2/F2ag2nrGqf/r1qldtO7KG0o3Xh8m0vKNO1142U6351DnSF7PfU2Nm
	 WtElvy0YXZahBzCfdI/sIf8fCLcUhXbQ5ABWmnnlQ9iBnwLwO20PUeQblno3gzhcuE0Cp
	 uKXaGWjNs8QOwOOo6+032M/dRSb7KXxLQ4d5h7pJ2kNniK/r7vNWzJ2IbQDq5ubKO4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rv0lPQ0a;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9B9606A688
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9B9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=rv0lPQ0a
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c93485068so109441585a.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546701; x=1798151501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=rv0lPQ0aeLDwRbBbnOiLhljsahq/Gk93vmOk12ltRgTIzpejQc/KIpUTa04K032FFD
         QvI4NRe7ebucxhSumHhnHFnZYwb8KgNMYpD5JODhcddQfa/98IrfQFsR0Hotp9ZpGG8x
         6YEbDxzdJRzpE8JL8yT6ddgOgTiSGbUJrtUCx4PsuKTxLwg0Yw5lqr3CxLz3XpWavBzc
         8xp/yeG9O4LSee+lvFQGPhZ34QkLf8gtpIHYPuZvFuWD8gQr01Fj/Gi83/q6i5YfonkX
         kxD2LeshQoyAc5ksJtbc1f4b9NBp7BZum5jLed3LKTiGg+fLqt8EprOg4ejy8gbFXq5F
         iVgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546701; x=1798151501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGH6vgULTVPA8AhPSN70r7g9JDLYJN6kl/5ovcxW0Zw=;
        b=D0hh2qFRJ41H1ddxJGWW6+WByrdxpb9PTmaOLYZkXH+4EeTuYOElYdMUklyKaGspe6
         F2bjkOOYz9GaZfTfPLY9CF/Wb3AkWnURhgU5Jnr2ioA5bNpTIp7AKDGZSTwdgbO1wupm
         O5u1nu1j8K9BKK6Fkq/G4lxPbFpj+YKsFvM7iRPIVCuiIpsQPLAl5VfGz4PIsf0ePADf
         N9IaL2dnw+gL2NqM1dEd/jjyA8yrk5cuX8bJHA4r/AVGs4dgbP7MtNsrumiT82SJ/AI8
         uAbsG5GEgi+MYVpmMiXUaGoMWRtt/9bLDiV4kIsvjZGtYW6z0vyxtXpPwPI+NjfBIFxc
         NIBQ==
X-Forwarded-Encrypted: i=1; AL+hErFhgvFZtohs9cTJjCo+NmyPlchRlJb938KO5AQtq9dvUEwLNmxgOpqdlcq3rJGBjBR6bYkUOWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG94lENND5E5gZohPGiLxH3Apl63PjxZqsIuYILfas32bzqeB9C
	vXWi5HjiiqO8TmEPAAdlyXQ8MISnkbHdoThuexyrDkqek8arxbCCEtxPT9muU4FOQIE=
X-Gm-Gg: AZFdTZdh9DimzDCwlNmS1QABgzdfGGofTX4rThxDLmOnRsf6bSwSMU1Bi2KzGJlh4Xx
	95m/QQeLo37i969Kz4naw7NdjfsI6OJ5Nw99BVao3MQquNA7PvVlWeqbB7dWPQSVzWcyHX6QSZU
	SPqLwBGq+++iOauE8PCbqIWSzeYV5b1uznlpANNBc6g93SEHo0UKG3aQA93Rk86wTz76QTb4JoQ
	0OlcNiA+uBjCHU4A1Nm/yGs9LNjsxBmonkR0WxcleDvfgOz2LiS0ESTXg9JxcxQaU762c4CfS/y
	oQRC46HdjmrrKaQ0ybFKiM3yQ6Aty1nkk73AbLNIcWhboGJG+PIdC4DHhDmpUXQV9Zeg4Utshm4
	zu1LiYP1Qm6s2r8TR97Dhy+1Jy56d7s6iEUn5mf1F3PDvs+JxAmbMQMcCA6Q5hTuP9vvWJ/EWW3
	r3cW/7ICmsMDmnonfgy8iZzfQqr0fZXaPZDLzGP2MMCN5JqvZCPqEtnqJbeczNIIn48hE62ObK9
	yB1bN+2MDlTkzb3N24HKR3onPsgnA3Ol8AsueZkrmDQtSAbVVR68PaDEil29hz38rUbTMCSBpOG
	CtPYjo8ZpiEuFRl8l8dEp7HsgLDynLWdM4aolhHQmWTYPixFvgFLEbuMNZsWgP3xGH7EmPNfvUQ
	/AkEbQX7j5+uMWqdGdrqhU2UeIVM=
X-Received: by 2002:a05:620a:400c:b0:949:615d:c79e with SMTP id af79cd13be357-94f120f32ddmr614423585a.53.1797546701386;
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:41 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:22 -0500
Subject: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for promotion in
 combined mode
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
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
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

In combined mode the PID filter of commit fc137c0ddab2 ("sched/numa:
enhance vma scanning logic") still skips PID-inactive VMAs.

Hot slow-tier memory in them waits for a forced pass to pick
up every VMA that hasn't been scanned in a while.

In combined mode, we can't just bypass the filter - a top-tier VMA
that takes no hint faults waits a long time for placement scans.

Keep the filter and the forced pass, but give a skipped VMA one
promotion-only scan per sequence. Record that in prev_promo_scan_seq,
not prev_scan_seq, so the VMA still counts as skipped.

Normal (placement only) mode is unchanged.

A 64-thread process in a 4-CPU VM read 32 MB from node 0 after
populating it on node 1 without hint faults. Seconds until 90% of it
was on node 0 in combined mode, in 3-4 runs:

  before this series        3.3-3.6
  PID filter bypassed      24.3-28.9
  this patch                0.2-5.1

Slow-tier memory behind a ton of these VMAs also improved.
With 40-such VMAs with a bunch of low-tier memory:

  before series combined mode:  21-25 seconds
  after series combined mode :  10-22 seconds
  after series tiering mode  :  <0.7 seconds

Basically this fixes both combined and tiering mode from causing
starvation issues due to these PID-inactive filters.

Fixes: fc137c0ddab2 ("sched/numa: enhance vma scanning logic")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm_types.h |  6 ++++++
 kernel/sched/fair.c      | 34 ++++++++++++++++++++++++++--------
 2 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index f57e3c383c09..8e5d001a0087 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -792,6 +792,12 @@ struct vma_numab_state {
 	 */
 	int prev_scan_seq;
 
+	/*
+	 * MM scan sequence ID when the VMA was last scanned for promotion
+	 * only, after the PID filter deferred its placement scan.
+	 */
+	int prev_promo_scan_seq;
+
 	/*
 	 * The in-progress scan of this VMA is promotion-only.
 	 * Resumed scans finish with the policy they started with.
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b097772ab679..de2de79003f0 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4287,7 +4287,7 @@ static void task_numa_work(struct callback_head *work)
 	struct vma_iterator vmi;
 	bool vma_pids_skipped;
 	bool vma_pids_forced = false;
-	bool placement_scan;
+	bool placement_scan, deferred;
 
 	WARN_ON_ONCE(p != container_of(work, struct task_struct, numa_work));
 
@@ -4435,7 +4435,8 @@ static void task_numa_work(struct callback_head *work)
 			 * to prevent VMAs being skipped prematurely on the
 			 * first scan:
 			 */
-			 vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq - 1;
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq - 1;
 		}
 
 		/*
@@ -4484,25 +4485,35 @@ static void task_numa_work(struct callback_head *work)
 		 * but track continuation separately from starting a new one.
 		 *
 		 * The PID filter must not gate promotion. Tiering-only scans are
-		 * promotion-only, so do not apply it to them.
+		 * promotion-only, so do not apply it to them. In combined mode a
+		 * skipped VMA still gets one promotion-only scan per sequence,
+		 * and its placement scan is deferred to the forced pass.
 		 */
 		placement_due = vma_needs_placement_scan(vma);
 		pid_scan_allowed = (tiering && !balancing) || vma_pids_forced ||
 				   placement_due;
+		deferred = false;
 
 		if (!pid_scan_allowed) {
 			if (scan_started) {
 				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
 			} else {
 				vma_pids_skipped = true;
-				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
-				continue;
+				if (!tiering || vma->numab_state->prev_promo_scan_seq ==
+						mm->numa_scan_seq) {
+					trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
+					continue;
+				}
+				deferred = placement_scan;
+				placement_scan = false;
 			}
 		}
 
 		/* Keep scan policy stable while processing a VMA in chunks. */
-		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
+		if (scan_started && READ_ONCE(vma->numab_state->promo_only)) {
+			deferred = placement_scan;
 			placement_scan = false;
+		}
 
 		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);
 		cp_flags = MM_CP_PROT_NUMA;
@@ -4539,8 +4550,15 @@ static void task_numa_work(struct callback_head *work)
 		if (end != vma->vm_end)
 			goto out;
 
-		/* VMA scan is complete, do not scan until next sequence. */
-		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
+		/*
+		 * VMA scan is complete, do not scan until next sequence. A
+		 * deferred VMA has only been scanned for promotion and stays
+		 * eligible for the forced pass.
+		 */
+		if (deferred)
+			vma->numab_state->prev_promo_scan_seq = mm->numa_scan_seq;
+		else
+			vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 		WRITE_ONCE(vma->numab_state->promo_only, false);
 
 		/*

-- 
2.56.1

