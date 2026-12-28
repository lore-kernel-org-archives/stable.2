Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446430;
	b=oSGHlUOa9Z8imjOYt58IHzrVu0FdQsbx6N52CDmwcKba3CDyca7y0v6sp0CZe2TXVuUg
	 /6yPbFwDFEUOFEB84feHMKeoWkxImk3q7UNiR+fwjc6/zzr3MQNFiKYP+KjbPGnX82dp+
	 JTZre1tEPocxq0UYn5zL8lc+V3jM6og0USjYVPgPvw/LV9CKBVmubZxQ4LS5Lkpu8C7z3
	 BAmTa8KPBWJdlPJFdodKNDh2kRxrLTa2E39ZaxT854bvkZOv7ytexqJ6rYvVrwYh+AItc
	 ZHASUNJZnQPHWxTh6Kf/QTU/8MkauqPua8RqWCvyI/zbwg+48t8uySCvWmehv028urA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q2DQjOvtj5J/pmK2oRk9e4l8WaN+cijYE/zMixmG3BY=;
	b=Qml0q3EAcZ/a5YamPXZqsUR3WD/GsNUZ2iWNtXryhVxi+DUQ1KMSvAqWiTdHGxeZrs0F
	 W89BVE40sLiuuZmDeBupMrPTu51OfOKYC+vrf4SMH/WTamGRrhn8EzFaQSyBzRIvOoJ7S
	 ileiSpeFCDD5SOKkIrQEXVpjO7EdXum+Cz++AIqVATd5xn4B4LEXuoKg8APYrbVbCQdno
	 8V78hmSIpfLEhpdfn5NEbuDcTATmu+8F/qnzIVSC3xkvfw0oWaXwYFeZe8lSGn1og8q85
	 PAF9P0Apt3D8F1y9jxRgjK7LDPCaX2Bmw0HDbXlNJTw4gX6BYosYzUU1o+MzFZ7WLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaXhv9+F;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D970606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D970606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaXhv9+F
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f712c0186cso29663505ad.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446429; x=1799051229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2DQjOvtj5J/pmK2oRk9e4l8WaN+cijYE/zMixmG3BY=;
        b=BaXhv9+F2catDrdhKu+DxdP7iblylUTARa8svAwKvMAmdxQ2w/SALayP0nbm97/6mD
         O7ao6moQLJpd2VDrL2hbbcPE2J6Y9bUwzMDHifBG6WwDA2W/QokqJS5HHW1LamkMPhCC
         qMuI64i6pqUd4QBKdr74021taMDV3V7Kfn3XrsM/9hILE6dfh7rzFiE2gsZU5c9NxLg+
         9S5GX/lfavkgAJEQx1E1yN6kkF6zfE6xVYldwcAat2vjHL44BT4JJeQ/IoFUvFNXiNHU
         Ua9al4vRyLwAZuYFvDHXVFw4mDguO4sQziRS9PCOM6+zRU9mzNpCMlc30GMYiEjKY+ai
         x6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446429; x=1799051229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2DQjOvtj5J/pmK2oRk9e4l8WaN+cijYE/zMixmG3BY=;
        b=HdFnQBb3rj8uAzOutolv9bq51jS+n4NxDzotxTU4/10e25h6FtBf8Mp2j1uuaBECLd
         7zO5+LSxuJPRMP7YwHAT/iJrLA1w0xXQKv8ONsE+doH/wf//Ju5ZOVvCUfUiyjlc2zLV
         GdKEeYZcsIbrTpLDjIpPCDDaFM/ly///SZYtm/jlgPYQYhQz+nuLx1EbYwy1CEVu63di
         tBYOnp3AmC+723c3YPsLOXj8pBO7wGRQa3JwDJfg14jj7RuCyMPG3GvgcnawJOPyuCJY
         A60f5BvnBaWYW+fo9/ud5h+lirC2L69gRRdhfXwZAcviiao6Gw0N4jgNh3TBJPsVzldz
         jmnQ==
X-Forwarded-Encrypted: i=1; AL+hErG4oyUiAe8QrMr3+h8XJ+m5HD6ScwXk6Whw6zmhQfbEJxozAAltHRKhwHKv9GwNXTrpCokz7s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmZHYo9Z99MuBuzZAZo1EYVe8cN1jt2TeD6FfVN+MTcJdaiqQk
	voiRAxa6jg0DpHc1uto0xS4Q0v5rxjgKAvWh2I0CmB/EpDljD8L+Rf9N
X-Gm-Gg: AZFdTZdazwYmMSN+ORp+3b9nPtXqdyrLf0Oji8vp59vW0dgZtz62HsFNtp4RxI26Tp+
	xG7+BCNdk+xb62iLrtDSmdHbZxWFndKnkrigRVUW7drPf2PjI4YwtkhfU/qRTXIYYYEwONRUhRU
	BsjqatcWMQFaHEIchnXr6loLm//wVfOzFZuNv0B9YRak3cWvqKEoWG8veN7nwcMXioaz2lFk02D
	RiqVrWGcfjzMXfglbCt99J+JG//gKj5wv8MT/nOX10R+ZU7fdoqx/P9at5wg2XpLTZQ7SzNg6B+
	ZdyMh+8Vf2Ee1Uud0vjVj4l0MNQRy1lJzycKsDPqyy67IK5QuGXirLMHfbUBXBvRyY5TSJHYjjU
	bgKZ7zJYcQF1KJSDm2/HlyPsTUh9dqQyXY5llGtt8Nl1Aj//b0OGv/LrknHVc2rot6sW8Ie5S9q
	ZaZ88pR0oZvjlIInfGlz0DasZ2Nwl8STwMfCrp17XXwJaJ955Au1FbWg0Mfau1TpfPiMBfMMwNp
	tCPMCQmBahjydAn2DJB9kru13J7LnRdBRjdvSfw/fus+dLMGANoV2l5OaYJxXxQYGStnbIW1Tvq
	Mp40UtoiQFtgtxAjyvTJFq+JEmGwRorvyRCSP4U4DkSzdA==
X-Received: by 2002:a17:903:94b:b0:2f7:6079:d5f4 with SMTP id d9443c01a7336-2f7722ca8d0mr149680135ad.25.1798446429324;
        Mon, 28 Dec 2026 00:27:09 -0800 (PST)
Received: from libra05.. ([143.248.188.128])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a511353sm177304305ad.54.2026.12.28.00.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:27:08 -0800 (PST)
From: Yewon Choi <woni9911@gmail.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Yewon Choi <woni9911@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/core: Clear rq->core_pick when core scheduling is flipped
Date: Mon, 28 Dec 2026 17:26:20 +0900
Message-ID: <20261228082620.2296713-1-woni9911@gmail.com>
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

A core-wide selection leaves the task chosen for each sibling in
rq->core_pick, consumed by that sibling's next pick_next_task() through
the fast path when core_pick_seq == core_task_seq.

That fast path is kept valid by sched_core_enqueue()/sched_core_dequeue()
(which bump core_task_seq and, since commit b704f052aa94 ("sched/core:
Clear a stale rq->core_pick after dequeue"), clear a dequeued pick), but
enqueue_task()/dequeue_task() only call them while sched_core_enabled(rq).
__sched_core_flip() toggles core_enabled for every sibling and resets
neither rq->core_pick nor the sequence counters, so:

  1. cpu0 does a core-wide selection and stores task P in cpu1's
     rq->core_pick; cpu1 has not rescheduled yet.
  2. The last cookie reference is dropped and the deferred
     __sched_core_put() runs __sched_core_flip(false).
  3. P is dequeued and exits. sched_core_dequeue() is not called, so
     core_pick is not cleared and core_task_seq is not advanced; P's
     task_struct is freed after the RCU grace period.
  4. Core scheduling is enabled again.
  5. cpu1 takes the fast path (sequences still match, core_pick
     non-NULL) and schedules the freed task.

Core scheduling being off is the one window in which the bookkeeping
that keeps core_pick valid does not run, and nothing invalidates the
pick when the window opens or closes. An unprivileged task can hit
this on an SMT system with core scheduling enabled and get a
use-after-free of task_struct.

Drop the per-sibling pick whenever core scheduling is flipped.

Fixes: 539f65125d20 ("sched: Add core wide task selection and scheduling")
Cc: stable@vger.kernel.org
Assisted-by: Claude Code:claude-opus-4-8
Signed-off-by: Yewon Choi <woni9911@gmail.com>
---
 kernel/sched/core.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0547007085be..b49423b4b135 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -480,8 +480,16 @@ static void __sched_core_flip(bool enabled)
 			sched_core_lock(cpu, &flags);
 		}
 
-		for_each_cpu(t, smt_mask)
+		for_each_cpu(t, smt_mask) {
 			cpu_rq(t)->core_enabled = enabled;
+			/*
+			 * core_pick is only maintained while core
+			 * scheduling is enabled; drop a pick left for a
+			 * sibling so it cannot be used after a flip.
+			 */
+			cpu_rq(t)->core_pick = NULL;
+			cpu_rq(t)->core_dl_server = NULL;
+		}
 
 		cpu_rq(cpu)->core->core_forceidle_start = 0;
 
-- 
2.43.0

