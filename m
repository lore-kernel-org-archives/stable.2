Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254975;
	b=AxW0XhPW5Dn2/DT9enHBrTOJ2NV1lIBZ8yOiyky3PhtGd2oAOmAP7rzldEA+x/NP/Mdr
	 gMEPy8tgNAsmQXZLFFlsWd0F5g3DwQUYf7Z0dPL4Bi8Kyl0Ab/HJlP1JZqXKzqdqaCV70
	 r2JCKY4qmli45hyEprddNbxYHYB4KGqnndp/Kd0Q19MgZ46KmuSClProW4pdT1woT2lKo
	 g6aAKKHsXI+zqq4zoQ5ks86KgoBemp1y7mtUlez08J9xh0WmYVK4UmeA4oi3vahbfY43+
	 ksjqZ03DkYyAvuXXaIDVpnzmaeduPoe2LDsfdljgPVpEg8cgn0Idug8qeQcjpw2WAww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
	b=HGlKvimkvza8HFm0KnZSmtUqfFFSQKkj3LQywPO1RsPXl6e6bruzSK0IWzywNeF0Y0b2
	 wTSyU44LR7xMbCcQ3WyyFlFuXtEgJKWuqtKHixngVPPLH4Px18n/lWZsplMrAHtmZGkBh
	 ktqZgkfnw3/91OOhsqf1jfwE5R7x2br9QLh13YR9e+VA+M9q45agXUeM/NZroCvUy7e3z
	 551Uum19CBKOlpr+/3CYT0PhERaR5dxRvfIi3m0/U1up3OxxkJMVaW74W2XwzlrGkavWH
	 qDRyu1MOTxnFpvu3y/7srCeFPQ0Y4rXmYslR4rj89g2xL504N6LXb5AES8mKfHBdgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AKYYsyje;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42616606A326
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42616606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AKYYsyje
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86652a70a63so2614095a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254973; x=1798859773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
        b=AKYYsyjen8QqXnpPGZowMRT4Bvm7mlCwbdRQafYxMcrZA4jym3q+4yu6dGHB2wvgWA
         ht3dTtH0GrPtVf3fyRdlY+zUykrW8eL7zw0IsHr5+JT17FCe0tblPnEdsuUKWauNK0DC
         6c+i7oL9RrF3VhwP0DMGGrPR1pIAHSlx/x9irpkK3E47/CHZzrYlvWcExFOOCh5E0fWl
         m6LysrDivHgJ5c6x8GOL0SSggEaMUMZ7aKuKqL6fkUK9jffB15NZMtcCQb3i46yp2JCU
         3EbOQ+Z+kSmQO6ifpahQP4U+qN9/l/Ef6okvhCfxAlMfpp9zoO9A3ds3BPIwpGRcE33F
         7hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254973; x=1798859773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SnT9k4VrCo/o87HswaVzDHsl01ubFtuSDO3LHopukMc=;
        b=RQHqQKOHgsrrC6CnX+T+ap1LYwAUYpcNtuIvWNtLXNeqGF9Y/QeAmkExN0+clu7/Sg
         W289TQ7iIuSd2ms2aFeDMeG/eco2UO6lxayDUGeEgMvYG4jAC2JLG8Kh4wdwXnzmeb0F
         8sSt337DMI/t6IpS/QOlc6j4bWXEHLUUznz7OZgGioN8/I9phiCni6v6vTNVkUvcD2mp
         jXcRW8oUl5YuNTvOYDu0viWCEggFhVsPMw2o1yaRXeOYKrJ6JjQzja/iqt/LkXdoTHXO
         KOAGuMmJgMjXycCVCSrraRdxYI2YBqIe061zMjjSExaMSOl43nS9XeYMw71EHCLr5Oyl
         2bdA==
X-Gm-Message-State: AB4q+uEeYdAHDBwFy1dYpNy1y945O368r5v0KQZFAscpeRdF1Kneg+NM
	PMihAouhQwYMGB6FzTZOAPuQyBJvzQvcG/jq46VSVGXaUX9d0JgW9/OX7eNgj76ZD0NVhtURLPb
	Cg7pHIdY=
X-Gm-Gg: AZFdTZeswjkazIanBmtLP7JEoTwyPev7exkHU3gMjJtySlpuUnj0TyrNs4ELdz1/0xa
	K0vOVn8xrXHepCatbZ5UG+I+SEtTbDhX4ERY6xqPspxJkHkmCE3vvsIlwmDYDHip/ArCEm8OG05
	rkYi+KsexhpSfQWWPMqC+3Fv/nqvFQP/V4XRlbp3vcHPumjZFxoxZoffoM5KkKT6jihZc7HRTgP
	9reJi+mgYCO+1ePI9cVAVSoBCSSGuDLF6lCnu8cZS/LxA7coVKSfhfqhTVuv+50UDIsvfMcpqw5
	NZmqm5mnjyyTmWB9/FE2wE5shliRMVDSZpslhYtCI3aJ32LiPvlWSMemMP5cvk/6fmDGsQ2/aMR
	IUiiIHRmGj4pdvtjjv6Wx4I7kvKlHEujl94ZdirHf7lika0hM3sWtEv9q2NGYdOfhDXvkGROshs
	kwh9xrVA1tHw6YzTCtePT+kOLoFD8vehR+ML7R208joMScduuEjRvNlBhxeog4CuDu58vZf+5qX
	lvwVqPheO4fsFr3XT15yIZWhi3tt6VC7+SFap0J9mk4YMcEm9g2mH2KVCxCC7EMAyiTJ5eZxH5E
	EOwRepuI3TXlG9KvrGxpRDP6Ekru1r0wTQK4n6WmA6PQrB+LVXZW2HYVuWzcESD7pRVor7SqeFt
	FbtuINbcIqJp3nCsBGlT9XlmJ5ZYfu57OwkvK0by4blwsAC28zOweyIEdCWdd302P3QCXbwVPjO
	ZprEA=
X-Received: by 2002:a05:6830:4391:b0:866:879f:f6e2 with SMTP id 46e09a7af769-866879ffc0emr10942124a34.5.1798254973279;
        Fri, 25 Dec 2026 19:16:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 01/13] io_uring: avoid normal tw intermediate fallback
Date: Sat, 26 Dec 2026 03:15:57 +0000
Message-ID: <20261226031609.3146085-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

Commit af0a2ffef0e6d23412dd55df29f5caef8f3583f2 upstream.

When a DEFER_TASKRUN io_uring is terminating it requeues deferred task
work items as normal tw, which can further fallback to kthread
execution. Avoid this extra step and always push them to the fallback
kthread.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/d1cd472cec2230c66bd1c8d412a5833f0af75384.1730772720.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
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
2.55.0

