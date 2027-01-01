Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833860;
	b=D7al7yYNPGptSXxrSiZ7dKYO+nI/2h+Nf9+lYraTStEiK210cN2Y1hphKuBpmqXhAz9P
	 57QYfU3XUBz+g9GvZRT2+1NNqvQM4QKqZ3+b/NYHUG+7nJLwU53qZ6e5cv0ter/Yt9xYY
	 Mup2vzUPuFd1jc4kPDfwMi6piNrFYa0GZM7fOVZfskjc2GEG5Gn08DYf2cds0g2RefJge
	 lMRFetYlsjQ5G2aRNjS///GgJWgsHzv/3WAEmRzbhsFeoCBrsuHBtyPd4I4d8k2GovbX9
	 SOHkyeqnZ0tyAI1dotgrVGZclY3vBdKNWhywNQk/SARfmtt+gqO2+pfnivDQOeV54Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
	b=RcrE6mdd7OalXuaeUCP+yneOityT1EsH6tI7STwnsZFoZQTbGJlU74GfbZGjt63DYuDj
	 LU7oxSAWvi1KRR+dA7Zby2Z6DgN2OQ3WRDmIONFWoNKDjVyRgAzOskR2HBJUY6DCkuoJ3
	 GuxlIpQ+DDGlIaA0XQxdCuTrbKMK8H2Vf2DbDWCsWREz2ve07h7pB9RVHbsS8KGYg4FpY
	 qgeQBPwilowJzsevdDsGgAF0QTaJ85WqRA2JwJjUBoIKT6TkPJM8PyOs59NrnucuefX6Y
	 m/BtueW4kDR4hSw1VV841Fe8eg04eM3YWaksSxzlRJiQSi42EnxQwLKWJyAY5tPQmMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=maonhIBk;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3359A606A689
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3359A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=maonhIBk
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-868794f0e21so1868354a34.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833859; x=1799438659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
        b=maonhIBkgd3UB5GRE3zYITmesi3XI1tm6hEB2kdu85Er+4e2CuSy6AzyJrX6nA8LD+
         OYXwnYigYFBaluWJzlLCobZkNfTmXSOmJgCtYnxFkOMlEf24Kw6XrQQB4aig++CgbEAP
         /GlN3HBCNu82lCzomraTzAy/WYZBXJ6eEjLWU9fd9A8SQ5BQhAe9RIJh3fw+qsj+ZqUq
         Uwp9k2HHO8MT0WzMZ7dM8wyLnl7/YqRsG0vRr0INRT0YWD8YIutywWSlakCRbISWwq5q
         BafBaOMHVmyK6aDDn3zLpyUNJou+Tgps8SgDTHKeNOWIYBoDH8G2NLl86Pjeg69sCVNv
         O2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833859; x=1799438659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kE5epdnE4Bs/KeN/70aLqpTXQ51+h/pPURLynRq11jQ=;
        b=VP4bGBLkS+BYALVAu1a7gpusm6iCCDhnXtz+3ruTiaK3TuFq0EM9k2AhSHx49YFeMP
         pWG67+R3rCFe/a5dgi6rJb7BeCBYDsl9Kl7XyP4CJENU9tNhm4GPaLvpCm4AMyr5ZRGm
         ni+1vCRzVjuRoJVrayiwJQ1ufEOKb0+jTH42dCx87pSrBexXdzKLaTiBbbn0Iq1GhDQm
         oCn4GvrW3/U4lTN9ANMdCtnhh86bciTfSw3Dp2cz1YZNBHMvhqeG9L8QFsPbCJ6k2D1J
         2XHPq3MafhDzgZ0NBQtbLdyuLd0JeBakrIWu10KDvYSAgJ4y2418Avy/E+J6M+uZh836
         fDjQ==
X-Gm-Message-State: AB4q+uHuVaMyVbZN0POsqK8zRX92MpmWmvbkRC4dB3wlUxBYozGY67cK
	EK6fvwmAZmYrXgh8yMJK2BQ+FL/D2zUzLi8QD4Mcbxd2qqKA4c7q/SG5pBDkAOf/cPiOC2V+5F0
	3IRdBCcY=
X-Gm-Gg: AZFdTZcaB0AOx2vv6tlZX+jNg3ffYNgraVlyCJXvxNbnuAkEuWeW/YvnM7GpnZpMtJy
	CWhgKrilz0jH89CSZjSrRC5BIeDb9fggEOnDRNOEVPoIqzxoiRESmcr4emipVaDB7x/MtbpvZJp
	SLRB5cr6XiSFF32HHhQZNBwKl15tzb0nlJnN/YDGV0QNCHeCuFcSNgjPtEDIPfyEQ07tujH5pX3
	J2HBGs9F0/GE4DZv5C2SfczzQWomzufb1/DmTo9w9C+Vxe6CcaQceqJIsXjAVlNx3wyYOjiDhZD
	/qHPWwu47xRLqSYZPPz2ui/t3AoOHRa6O62XeGaf08MZLAChjHxuxpwCeyjRpoFZZ4XvSlRd3uk
	ZkFnb8YSIAeBHvFz58AEVrYG3ef6RkILDVCAWzameyEi2RQRP1qQkiEF1I23BP4KTF+BYENE05c
	WgVxW2eXID9V1nPlhghNeivDL9429wb+ZzaP2WNBAz/PqU44eh7wGJPfJn7pzI3XMO46HMlxn7B
	HZdu0y4d6U+fjX1m5Uo3oUr6vmcUZubnuo5laUQy+RWsvPyZJpBJMahvsUOgYKUEFkDzfIlq6+x
	Ur68tZ3ulT9vRj6eR/LRUN891aXZ973slouEnjnA3ML2MIwpk0xuuMXRG2T+jrLBEWo1Zo6lfOb
	wioah9DbJEorrV+e1R1ZxAwqRc7zFs5Mdwu+pDleRKga/LCVDNF3BhRhnHQ==
X-Received: by 2002:a05:6820:a182:b0:72d:4107:ca7d with SMTP id 006d021491bc7-73ac696146cmr24243331eaf.53.1798833859135;
        Fri, 01 Jan 2027 12:04:19 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 04/18] io_uring: retry running local task_work when a push gets in the way
Date: Fri,  1 Jan 2027 20:03:56 +0000
Message-ID: <20270101200410.2880912-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Matyas Hurtik <matyas.hurtik@cdn77.com>

Commit 604734cca858ff80f29e3593552b727f140c5060 upstream.

mpscq_pop() returns NULL on an empty queue, and also when a push takes
the tail while the last node is being detached. A run of local task_work
stops popping on that NULL. If it has already run as many entries as it
was asked to wait for, which may be none, it returns with the rest queued:

  submitter                           producer
  // work list: A; eventfd read
  io_uring_enter()  // GETEVENTS, min_complete 0
    mpscq_pop()  // head == A
      READ_ONCE(head->next)  // NULL
                                      io_req_local_work_add(B)
                                        xchg(&q->tail, B)  // A
                                        WRITE_ONCE(A->next, B)
                                        // list not empty: no signal
      try_cmpxchg(&q->tail, &head, &q->stub)  // fails; pop returns NULL
    // nothing ran: no CQE, no eventfd signal
  epoll_wait()  // on the eventfd

On a DEFER_TASKRUN ring, a producer signals the eventfd and wakes
ring pollers only when it adds to an empty queue. A task waiting for
either before calling io_uring_enter() can sleep with work queued.

Check whether the list is empty and retry the pop if it is not, as the
other two mpscq_pop() callers do. Remove the now redundant outer
cond_resched().

Backports need commit 68a95c396889 ("io_uring/mpscq: disable preemption
while pushing").

Fixes: d46ab2c98aba ("io_uring: switch local task_work to a mpscq")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Matyas Hurtik <matyas.hurtik@cdn77.com>
Closes: https://lore.kernel.org/r/20261223020859.321849-1-matyas.hurtik@cdn77.com
Link: https://patch.msgid.link/31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/tw.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index 0b5066f97224..b92ff6141a2a 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -329,8 +329,13 @@ static int __io_run_local_work_loop(struct io_ring_ctx *ctx,
 		struct llist_node *node = mpscq_pop(&ctx->work_list, &ctx->work_head);
 		struct io_kiocb *req;
 
-		if (!node)
-			break;
+		if (!node) {
+			if (mpscq_empty(&ctx->work_list))
+				break;
+			/* A concurrent push can make a nonempty queue look empty. */
+			cond_resched();
+			continue;
+		}
 		req = container_of(node, struct io_kiocb, io_task_work.node);
 		INDIRECT_CALL_2(req->io_task_work.func,
 				io_poll_task_func, io_req_rw_complete,
@@ -352,14 +357,6 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
 	if (ctx->flags & IORING_SETUP_TASKRUN_FLAG)
 		atomic_andnot(IORING_SQ_TASKRUN, &ctx->rings->sq_flags);
 again:
-	/*
-	 * If the last loop made no progress while work is still pending,
-	 * a producer has published a node but hasn't linked it into the
-	 * queue yet (see mpscq_pop()). Give it a chance to finish rather
-	 * than spinning on the queue.
-	 */
-	if (unlikely(loops && !ret))
-		cond_resched();
 	tw.cancel = io_should_terminate_tw(ctx);
 	min_events -= ret;
 	ret = __io_run_local_work_loop(ctx, tw, max_events);
-- 
2.55.0

