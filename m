Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100850;
	b=FlEmmHQy0NDC0pOEC5Q92BTBdZdpz2L7zYijBRQ93YDeC4nvoYEL1GzEUuUWiVHrw8gI
	 fQmNJ8YXmm4f8lA8I1fmexpGMZFFAPUtue+nNR/F38FH2fvPJpfe1fM5HlkehCaDNdFJY
	 Vw9DEXa0bWzON6FOuzSnmFiKHKJLS4cp7hH7rP9tXxSMuj6o0OravhtpYTunySNgWKCyQ
	 uoG40peqK5y/nKEdHfspg1Ve4u5Ha5gRYUjShqMCDfpL50e7UiRhV6vi1DnYWXPvV0W78
	 WsVmy1Oh03aWf9dQonzbWTmDFr4bcG02C80KwWh+gXvCZ1D/PzNisLe7kZZKehvVRRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100850;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SqI+wz4ao4ty09D+cGmNynPKol91ctDHF8Z9qiFuEro=;
	b=uQt6WMvpaYzg/oFroExJ8TAIeVP2hRd8tnvfG0fDErxWkoykusx/6yMswfglNc/Q6NgN
	 vKSZJfp/blmtb1ShCQrg3D3GxlJ7jWdRtfqDfpFtnmSEU1q1RY65e9fnB5akT0tsqiuZ8
	 8yjWwlqcSWOXAwvak0RSm5KyaSRj6jBVZ3L3ILFjLoSjit5FcjE3Vr7iyO3mVJMmLp6Au
	 IeHLGGUNaZqRULvT38BRvxEsbazdtRb+FqtC+IQl6AvatBr8r+zBfaUN7FenghOCG1xJH
	 IfH0X5R+x9uVjvehGnq3lMVXkXcGA8EDUBoPeh0mFQrfVsr/gag8Or4f2c1ekiB/Irg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ikuyo.dev;
	spf=pass smtp.mailfrom=ikuyo.dev;
	dkim=pass header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=rr0LAspP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C35606A31F;
	Thu, 24 Dec 2026 08:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikuyo.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikuyo.dev header.i=@ikuyo.dev header.a=rsa-sha256 header.s=s1 header.b=rr0LAspP
ARC-Seal: i=1; a=rsa-sha256; t=1798100843; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UbjAffIB0bLvZSevKO3/fyo4zxb0MVIt+KoaNgc4HI5/+sSeklEKIH8vd9XvQ5dwnS0Sz6IebIEoO96CSCQ+0ja1Nmj6plqvrXJ/dfWgKuvFg66gJNQDhTybEQFI0Ase+eRW2WtrBsdgcJuqLppvO9TYhJDJqmCFmqCnCX/41XI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798100843; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SqI+wz4ao4ty09D+cGmNynPKol91ctDHF8Z9qiFuEro=; 
	b=cJOLvne7i8+Uffo5qZzlOzXgPfm7kAVLERjhzReQ2QN/LlVQJaL4UZHXSim5TPB/pbfRfkjfJMfIaVPqwEBWwbkvQttKesxH24Kj9jlSduDJIdCQ+haus71neg6ev60/QhQGyugZtTG6UldcRR5mmGm/q4uwefZm6IBIioQdy08=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=ikuyo.dev;
	spf=pass  smtp.mailfrom=eritque-arcus@ikuyo.dev;
	dmarc=pass header.from=<eritque-arcus@ikuyo.dev>
DKIM-Signature: a=rsa-sha256; b=rr0LAspPVd8FLJpcT+gGIra0TJ0Q9UOOcb5oDwpn0N/ebg53odt5aVSMKO9zz01kse01twK9JlcS+X+YjE1SOLkEaVZoHjA+J4jXxUp2NoQz5GGWw1dLnAtdX+bQopRbI4ye4lN0x07wHvP7pwGegt0GeWVUretr7K07x8EqGXnclFiUXuxy7bvZ00Gvbr8ecFkoIWkRepThtymqOrSwWUH3zsTMx2p6W2FiotCARCnZGLmPbYBHYvQfEZu9sNlVABypVav5pp8TqrMWwFsOce4kg1eBMMIr+dQyjD6k7chBLCKuaFMS9HpSVlLK0l9qfY2/Wa1wvb2LkAlnNq8syw==; c=relaxed/relaxed; s=s1; d=ikuyo.dev; v=1; bh=SqI+wz4ao4ty09D+cGmNynPKol91ctDHF8Z9qiFuEro=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798100842099356.3586348671049;
	Thu, 24 Dec 2026 00:27:22 -0800 (PST)
From: Cygnus Qiu <eritque-arcus@ikuyo.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	axboe@kernel.dk,
	asml.silence@gmail.com,
	io-uring@vger.kernel.org
Subject: [PATCH 6.12.y 1/2] io_uring: avoid normal tw intermediate fallback
Date: Thu, 24 Dec 2026 03:27:19 -0500
Message-ID: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
X-Mailer: git-send-email 2.56.1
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

From: Pavel Begunkov <asml.silence@gmail.com>

commit af0a2ffef0e6d23412dd55df29f5caef8f3583f2 upstream.

When a DEFER_TASKRUN io_uring is terminating it requeues deferred task
work items as normal tw, which can further fallback to kthread
execution. Avoid this extra step and always push them to the fallback
kthread.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/d1cd472cec2230c66bd1c8d412a5833f0af75384.1730772720.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ On 6.12 this also fixes a use-after-free and a NULL dereference that
  an unprivileged user can trigger, both since 0617bb500bfa
  ("io_uring/msg_ring: improve handling of target CQE posting").
  io_move_task_work_from_local() queues the work through the submitter's
  task context. An exec can free that context without waiting for the
  work, and task_work_run() then reads and calls through the freed
  struct io_uring_task. If the exec came first, the pointer is NULL and
  the ring's exit work oopses. Repeated, the NULL dereference stops all
  ring teardown and lets that user run the machine out of memory.
  Found with afb-afl, an LLM-driven kernel audit/repro pipeline; this
  note was drafted with LLM assistance.
  Conflict: io_llist_xchg() above io_fallback_tw() exists only here and
  is kept. ]
Signed-off-by: Cygnus Qiu <eritque-arcus@ikuyo.dev>
---
6.13 and later have the fix.

Tested on 6.12.124-rc1 (88bfeac880bb) in QEMU as an unprivileged user,
without a namespace or a special mount. Without the series the NULL
dereference oopses in 3 of 3 runs each with and without KASAN, and KASAN
reports the use-after-free in 4 of 4 runs; without KASAN it has no visible
effect. With both patches the same runs are clean. On stock Debian 13
(6.12.122) the repeated NULL dereference ends in a panic in 4 of 4 runs.
All 272 liburing tests (KASAN, PROVE_LOCKING, 3 CPUs) give the same result
before and after, without a kernel warning: 223 pass, 44 skip, 5 fail.
Reproducers are available on request.

 io_uring/io_uring.c | 21 ++++++++++-----------
 io_uring/io_uring.h |  2 +-
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c27b0b3c4e7c..c47cf938682e 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1108,9 +1108,8 @@ static inline struct llist_node *io_llist_xchg(struct llist_head *head,
 	return xchg(&head->first, new);
 }
 
-static __cold void io_fallback_tw(struct io_uring_task *tctx, bool sync)
+static __cold void __io_fallback_tw(struct llist_node *node, bool sync)
 {
-	struct llist_node *node = llist_del_all(&tctx->task_list);
 	struct io_ring_ctx *last_ctx = NULL;
 	struct io_kiocb *req;
 
@@ -1137,6 +1136,13 @@ static __cold void io_fallback_tw(struct io_uring_task *tctx, bool sync)
 	}
 }
 
+static void io_fallback_tw(struct io_uring_task *tctx, bool sync)
+{
+	struct llist_node *node = llist_del_all(&tctx->task_list);
+
+	__io_fallback_tw(node, sync);
+}
+
 struct llist_node *tctx_task_work_run(struct io_uring_task *tctx,
 				      unsigned int max_entries,
 				      unsigned int *count)
@@ -1318,16 +1324,9 @@ void io_req_task_work_add_remote(struct io_kiocb *req, struct io_ring_ctx *ctx,
 
 static void __cold io_move_task_work_from_local(struct io_ring_ctx *ctx)
 {
-	struct llist_node *node;
+	struct llist_node *node = llist_del_all(&ctx->work_llist);
 
-	node = llist_del_all(&ctx->work_llist);
-	while (node) {
-		struct io_kiocb *req = container_of(node, struct io_kiocb,
-						    io_task_work.node);
-
-		node = node->next;
-		io_req_normal_work_add(req);
-	}
+	__io_fallback_tw(node, false);
 }
 
 static bool io_run_local_work_continue(struct io_ring_ctx *ctx, int events,
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 1cdfc5725e01..730e32b06b6c 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -132,7 +132,7 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 		 * Not from an SQE, as those cannot be submitted, but via
 		 * updating tagged resources.
 		 */
-		if (ctx->submitter_task->flags & PF_EXITING)
+		if (percpu_ref_is_dying(&ctx->refs))
 			lockdep_assert(current_work());
 		else
 			lockdep_assert(current == ctx->submitter_task);
-- 
2.56.1

