Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731994;
	b=FY0V6ds0NpGnKgu7TMDTuzXVx4xUg2ErlORa/+oy8K/AQ2CqjQ7JKg1ya6kDIW12iU4D
	 YPKVKGCc5K/mAf/QeeoT+wLo3fkPbVvnSt8UZqCncRTay1hhZ2EIBbNoiPGEI+LpMzCCG
	 FnliFYNWUPCldwPIPz1WNLvFSEYkaPCxs80o+ZpI2kwN+mAdG+GC24PWBVWuMX1tOZj8b
	 nobv8kQSP/8WFxACVC9mlX7ueF72ZG9tj/ZX1j1IL5uwFZXWsdBxqtJ1yuzLkNSRGT7ba
	 V2gl9jY5iib1nkgcQ00ACGICyWFPtcAm5C/lSxO/xqO0aKs+xVpwzrqy2TgdJLrafSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
	b=LUJNJANWRbEsEY6kzzuR6FPqfxR39vo6MLaCL7WcAly0hBBLAuE7Dk/Dlz6E+nUauAeX
	 o7p5OPcaZztcjBmQNPFn2oD1g5euCyfUviQr6lygE/wh82Sic/Qz0C9eINiklyptNTTmq
	 zp7Iz5V96zGVVdrHr5jtXhQtLDYuknK71fJbrYlvfiRxMqFObkI8F5/JEGmVsI2c3GB3D
	 sQfh2S3UWsYYgGj4t9kprn3u8CRVQjUDgfVYnkiLzfrg0W2CHVKlsIFK2bN/lNMQc2GVY
	 5axrYDU8r6vIHEQc1W+LP1HXs1DO6kKaZisokHF/RMSZjf5qSP+NE7RvDeJ2EkDelzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjgdaQ+E;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A98606A685
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A98606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LjgdaQ+E
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso33736645e9.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731992; x=1797336792; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
        b=LjgdaQ+EUISN3rlfBSmQWD0GIK+5zIL4Jr9xKeiqQT3350LFQiu1mu0UVC83WfHSsh
         pB64+1TZUFSteyPnoBhLstKAhVL6UEcQmqEIFmLD8rfqCvpY+Y/Whvvr/iGfWEzKW1D6
         CGB021NQveOKPCvIG0PoUoCLS2dMlZGiY4wA28BjmxeAVB9QxvGwk/ZmReuBIp0lAfUV
         5vgpXTqaYKXLzWjyTZyc3a2m0uVhVauAGmbVr9hOxkYScpMVLOE3EtWeVdbgdboBEdnB
         2bORU0548HgzbxCFQ8Vs6fJVXUjQ1szvYItmRmTuMhKxMs1/mLrIk8OHvjIb280L5FAt
         rWkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731992; x=1797336792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CRWqo5orVPcAdQk7kMywnIPrrgoQgVKKz5cxxogwyKM=;
        b=abir4/L8ppOSeggCNfNH/V2hSSzHF1yem9JLFFKPhDN5N70itoaE9G4SOyzXEeXT3V
         QYCZ71illpuTbAKJysyy7zhpEaNo8N1m5afqVv3Ygy50Z6O6Nx97WtbGdubkZpQGIu4L
         l1F3vQA6M5P5EccG5h9mYZHO6ZgF5QqzJt5PR8yH0TT7skBvwrPebKg+MjMhfNoeTXVW
         N4KzETVERHUB2004ZJvhS1muyaU7qzNkiiO5VXA/9GB5SpQIqM7LQch483NmLqOZY/dt
         oTlPypIOzPvpEQBoswq+/IDevQSc1kVhxckqVlNfL/HSakH7LAl4VxBt9NikwjHdrgZZ
         Diqg==
X-Gm-Message-State: APuU4Z/oU9apDq0v73cMHboyr6nLkDD2AUvMypANSkJJSHRy2JEBYyzv
	ZVLM5YbqEfDxyEVQbjR9+4mnPzIh3gaKdZ0rulSIH3/oyVjaUP0pS/d3UB/gdP1+K5oWnuycOQ1
	cezByNWrTLRLQvuMBgzegA3Lu2UcJzQnrcmNuZhRkAD9yY724X0DLIbyf6XqhmZyUF23WXfvYlB
	aj5WtfIQ729zk7y5GsfkZ2yF1KFiG+INRd7jJOqvzA2HE9msg=
X-Received: from wmbhi25.prod.google.com ([2002:a05:600c:5359:b0:4bc:74e:7c55])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr270328865e9.5.1796731992226;
 Tue, 08 Dec 2026 04:13:12 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:08 +0000
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208120928.224840-3-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 2/3] sched_ext: Preserve rq tracking across local
 DSQ dispatch
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Andrea Righi <arighi@nvidia.com>, Tejun Heo <tj@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Andrea Righi <arighi@nvidia.com>

[ Upstream commit 18d62044cda7a2b40f59d910659c0b0d6accad37 ]

dispatch_to_local_dsq() can run from scx_bpf_dsq_move_to_local() while
ops.dispatch() has recorded the current rq. Moving a task to a local DSQ
may switch to the source or destination rq before synchronously invoking
ops.dequeue() through the following path:

  SCX_CALL_OP(dispatch, rq)
    ops.dispatch()
      scx_bpf_dsq_move_to_local()
        scx_flush_dispatch_buf()
          finish_dispatch()
            dispatch_to_local_dsq()
              scx_dispatch_enqueue()
                local_dsq_post_enq()
                  call_task_dequeue()
                    SCX_CALL_OP_TASK(dequeue, locked_rq, ...)

The nested callback saves the recorded rq and restores it on return. If
the rq tracking does not follow the lock switch, update_locked_rq() can
trigger the following lockdep assertion while restoring an rq which is
no longer held:

  WARNING: kernel/sched/sched.h:1641 at call_task_dequeue+0x160/0x170
  Call Trace:
    scx_dispatch_enqueue+0x2b0/0x460
    dispatch_to_local_dsq+0x138/0x230
    scx_flush_dispatch_buf+0x1af/0x220
    scx_bpf_dsq_move_to_local___v2+0xe2/0x1c0
    bpf__sched_ext_ops_dispatch+0x4b/0xa7
    do_pick_task_scx+0x3b6/0x910
    __pick_next_task+0x105/0x1f0
    __schedule+0x3e7/0x1980

Introduce switch_rq_lock() to update the tracking state together with
each rq lock handoff. Use it in dispatch_to_local_dsq(),
move_remote_task_to_local_dsq() and the in-balance paths of
scx_dsq_move(), ensuring that scx_locked_rq() consistently refers to the
rq whose lock is actually held throughout the lock dance.

Fixes: 7fb39e4eb4c3 ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: Adapted path to kernel/sched/ext.c and placed switch_rq_lock()
  after update_locked_rq(). Needed on 6.18.y alongside commit 7fb39e4eb4c3
  ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP") so
  restoring the saved rq on exit from nested ops.core_sched_before() does
  not trigger lockdep_assert_rq_held() after a remote SCX_DSQ_LOCAL_ON
  lock switch. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 116063a0a011..e22b8326a966 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -261,6 +261,18 @@ static inline void update_locked_rq(struct rq *rq)
 	__this_cpu_write(scx_locked_rq_state, rq);
 }
 
+static void switch_rq_lock(struct rq *from, struct rq *to)
+{
+	bool tracked = scx_locked_rq() == from;
+
+	if (tracked)
+		update_locked_rq(NULL);
+	raw_spin_rq_unlock(from);
+	raw_spin_rq_lock(to);
+	if (tracked)
+		update_locked_rq(to);
+}
+
 /*
  * SCX ops can nest (e.g. ops.core_sched_before() via sched_core_enqueue()
  * during ops.dispatch()) - the inner call must not clobber the outer's
@@ -1608,8 +1620,7 @@ static void move_remote_task_to_local_dsq(struct task_struct *p, u64 enq_flags,
 	set_task_cpu(p, cpu_of(dst_rq));
 	p->scx.sticky_cpu = cpu_of(dst_rq);
 
-	raw_spin_rq_unlock(src_rq);
-	raw_spin_rq_lock(dst_rq);
+	switch_rq_lock(src_rq, dst_rq);
 
 	/*
 	 * We want to pass scx-specific enq_flags but activate_task() will
@@ -1965,9 +1976,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 
 	/* switch to @src_rq lock */
 	if (locked_rq != src_rq) {
-		raw_spin_rq_unlock(locked_rq);
+		switch_rq_lock(locked_rq, src_rq);
 		locked_rq = src_rq;
-		raw_spin_rq_lock(src_rq);
 	}
 
 	/* task_rq couldn't have changed if we're still the holding cpu */
@@ -1995,10 +2005,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 	}
 
 	/* switch back to @rq lock */
-	if (locked_rq != rq) {
-		raw_spin_rq_unlock(locked_rq);
-		raw_spin_rq_lock(rq);
-	}
+	if (locked_rq != rq)
+		switch_rq_lock(locked_rq, rq);
 }
 
 /**
@@ -5839,10 +5847,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
 	if (in_balance) {
-		if (this_rq != src_rq) {
-			raw_spin_rq_unlock(this_rq);
-			raw_spin_rq_lock(src_rq);
-		}
+		if (this_rq != src_rq)
+			switch_rq_lock(this_rq, src_rq);
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
@@ -5887,10 +5893,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	dispatched = true;
 out:
 	if (in_balance) {
-		if (this_rq != locked_rq) {
-			raw_spin_rq_unlock(locked_rq);
-			raw_spin_rq_lock(this_rq);
-		}
+		if (this_rq != locked_rq)
+			switch_rq_lock(locked_rq, this_rq);
 	} else {
 		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

