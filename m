Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833897;
	b=BJteL6lKbJBVKgmw8+dfksT3LG9Ubxto11IfRoaF1t2Lyw1lQcYtCC7d3KcIHtKU++UQ
	 ov/HkuuNw2wbmVMgV50nJwTebzBwL37xHyyxIcMFELm01Ert45vXW01ylO9yqOr64Rukl
	 nnGC7qzC4pJBWYyykj1trxksd35kA5DTm4u3R21cs/vU2ZTbz1FWAZecCuDo3cmKYA/M2
	 wk7VhRtT0tlNruvGM0T1ywaATpwhfS/ydJYCwXW+okTzLbGafP+StJrY3Mg8R5EiulhHA
	 QmKR3YanVWIJmz62roisa8S6nJo7An4zh66IKDDzmXLeZOuDfoPM6shqMnzRrQAgpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
	b=hS2MEOz8Sc1q+QY1v6pySK9lmmRqXITQMPq/5h6iGo9B/VC3/PHqFgVOOm7YhoFTQYWV
	 7CVoMm0W8FSUg0tw4GokGbyn7ugOKHtRFjOb6HLujWSumoo2N1MbuTzNV5jECohMknrHa
	 mIzoYBH7TCMsqqpQn4/U8Mf3ZeSBzM72k2pGS7KAtXYBimxa1k3PWH70S97+dZc1Tw8Ar
	 or50J92rCAH6czMlXmuLeSI5WN5M5L2o4g/4YJnFXi+sWGjYlaCsGaNvdaplWHC6P1O/b
	 yEBHG9V5Oz31jP6ft69M9ZY0MZBDGIiCobxlxjKJCUw9L9jrTDupOQM4b7jJflaN56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wkssf9dP;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BF2606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BF2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wkssf9dP
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-5848dfa446cso5062322b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833896; x=1799438696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
        b=Wkssf9dPwNcyRQURe9nVLpFbgbADNo21znLJoXX/H0tiicmRbAognrcOU8RYekRfCa
         pc2dWAzmDq6yxd6nvFRP6gL4dO9lNXRqYH7TTrGt05UN4nhigG0yKZ+oDsAKm3tJCfXJ
         CFmznU87zHG3q24sJc2G+swREuvTEefZy4Gzwbz3E/f1uXtreEcdRy2XQBVl91eukkIu
         Z8VinhL3ejHooKToZ5M45WL/IamzjQii9Z8ginXSwv32vQyNToNoy+vyNLEt5zMWll9c
         NUnHERbKg3LdMWWB69z6WBXT1edj6n72d+dxf3Tk30O16+SlfphyuQKUIyCDXU2S6X7d
         Ab9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833896; x=1799438696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHBRzpuJiVglOZerpASlBmw5WXbuZBP2G3vmoxcxRDA=;
        b=zonLXP/OBK2t9iJ0uE5KnDplNQwj2WxjKRvKCX4Cpn9ESIwXDqS3F7KfPJgi9m3UEl
         ackUedNTUqFqJN0Z25nkiOs/nn9oMOYjVhfzyWNETgXHoxrc7LDd7oI/CauraUOz5IwM
         6DxzUNdlx1RBGlkh3etzieT+sGSBt81Om5VcoW3PymM1Qki/sP2GVvKn9lmW7RE5UlqK
         LizdW6U839Fu3oPdGoK9oPy336/HCRvmj/zIObZeqxCZ7o/OpwGbDHwP4DszgoacqY4x
         1URPM8Eandnf9wRb7gXXGi8aBzbp1hznYiN3eE4Y+QQm89/x4+6fUWZtpJBAyixZP+a4
         wEng==
X-Gm-Message-State: AB4q+uEn94f4DVBZpYHoEqoAKmjozeQ99JUn5il2rjqlk5qHquQznGRt
	hFY3eTJDj2UvVP/ggg8nj7NxC8wwe/5so/b2FDhxn/0iVFRXXfV/QS2W/F2UQW34RntsTcplRDa
	0EHGeAhs=
X-Gm-Gg: AZFdTZdaChBVLUoVMKBT3hMda3AuMxVyNlibVUM2xw6aluQsUtL75Uu0uW/ONPeQyUv
	E05CWhOgOnfD8oNUvltNX+PQ2/YdLmCpRicTldsVjg7e4P0+N8Z/yIzhNapWXT1QYivmo6xOt1Y
	l6i4Irrs+CTenoCiKmJhsrrFnPqb4IFN+GWRXqBLSr/QhfPHBzbn+SYFnlcDLOKoJqzjM3QHmPY
	5dARhzSuuY50dWN/aSRseagsNNffEYHrtxNLqHu9ehb4Fosnmk/zHAHJsMT0U2rPZ+PF58tBrFh
	KKXZSj6dA6wNPBF03lTZUgh+x5Op/6XTa9b46zEyq7ZPTvYsDKOt9mmC0+Dm7WVgRCUWdGuF5HG
	oyZ5RmBAy2TDXbR5tW0/xLPJYARNwUFz0ksxyuZCg/UoJQx4PBB6ZvYov29CzaEcRdHTrhK02w2
	J4kuFj4q99ZQGtUDxfUygQDu3tmBeMdjteRekO2KEC0Aem7xWs4zKn3RpdzQ9vdEagVtgp4fWcc
	Xz/lCf4LWORbwTnbmtxYOPRFXeYq7b2eNAOMptvq2WldsMsZF9SXwUf7J7uLXM/EAvtIJyZtD5G
	MAFab8BNCxcrs5yrMrdW+yCJ2KwP3Dbl9yBAbsI4yiERtEJMxgXbkmRhYJ8eLxNAELV8MlOEfxQ
	ab+Sav/qEKvR+73L5OHH4qy0zyoCjxjoEbKHjeaH4lKzYyex/GLKuphhD5g==
X-Received: by 2002:a05:6808:c232:b0:53a:9d3c:caad with SMTP id 5614622812f47-5899cdb9638mr30421772b6e.25.1798833895742;
        Fri, 01 Jan 2027 12:04:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 04/21] io_uring: retry running local task_work when a push gets in the way
Date: Fri,  1 Jan 2027 20:04:29 +0000
Message-ID: <20270101200446.2885154-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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
index 41b3b9422d41..a0a8eeca0220 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -330,8 +330,13 @@ static int __io_run_local_work_loop(struct io_ring_ctx *ctx,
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
@@ -353,14 +358,6 @@ static int __io_run_local_work(struct io_ring_ctx *ctx, io_tw_token_t tw,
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

