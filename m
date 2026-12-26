Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254990;
	b=rxL22nzmqyMve/0jCp99a1ZE4wl+RMggbkbxbbYVLrCqTSHSFtfrOf4ZuOY19KzxiMz2
	 20Hqk3g/phfn1lVeQgxLM1mMjbK6kh4wmo3CiyWXmPXYWPHvy/O/BEk/PtJvWt4rOiGCf
	 vVX4m7/zhD2DEuM6SyRAAo1XakvA/z46q8EmXLJ0mF+BMNbn7b6zSC9Ct1ufJhMyCoglN
	 i+bYI5ytmQv6FwOHCqZGLkCjuVoVl/jpSONLbGebHVrh1nZba3lMWuHtLAeQipRfOT1Se
	 pvP+pXN+AylpNddC/LEfjm1NlPPyN/T8oppY4Q/NuqVQH0mxVn+uTvaJcJqKENR0dqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
	b=4YB64qpOXIajF4d1WbPweqJhYH1t3yAkLogTakulmeXXvld0RWdy4/f2mJg3SgfWkH05
	 dBnmvVmcE+YQTzkxCGv0EOX6RlT43bsHuRYqa9tOMBgNDH3Y3zDFwcEisH6vEAqSJfbAd
	 D9B2SjnYqh0Zeo4mdqGikTIeZ7IlVlYqVUJYS45MOD2HxCNxKXtyHXAGtCPpQiwyKHspU
	 1Jl/2JJhw0qee2VCNlrY34tgqKUm69oIw+PuKEHIkWnuwLITfCOZjyMvEYoVSrK0dzlta
	 PnUv6KtMgo6I2EyU5cptv5pc6vrdTkZFxjOve719aW0TdZ1iq2ahfVqBqy1PWFmPiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kARsnj1b;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB14C606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB14C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kARsnj1b
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86672d0adb5so2472811a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254989; x=1798859789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
        b=kARsnj1bHZdpI+N7/HttQDo9OlRhZ6yzikf4qePYcvwXMreN+cJiM3Skn3EgWvaFHJ
         6ZTszYfw7qejw6eh9DUo93hqRn+K0jx+psKETU6Us3IA4haYG93RfYhisjVLaiYtSZoh
         6INd1pJWiK3/RcYnTHOl+ErVjG9SdqWU4lN0+p4Bg3BB8Lbj2bvyPppE4U2I8bR3y/Z/
         CWa2PdNjYExTlkslfBnFwcSiLsi2tlXVECYru93ULH5NR1dxtp5LgA1J6Ogb8o28sxTf
         srFoJPDt+IrqXsNZFecL24ReMBNP5YwRaB5yjVjh2289vO3xbJOhMiOpStZ7dE+XUhPr
         amnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254989; x=1798859789;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
        b=06e/PnXM/OcSq2Nv1zkw2brVYWi611ocvKnUgNvHAZdEKcs4dB9JaH089C1B+TOUR4
         fNzm8SMJCLb6+GBvMsechvAPbu4AQOrQk1BScTwX2bgUgAaFh8NlaQFWoH4/YvLDVc6b
         NqVs3ZhhZ9Xrq5SHoODqKYNQTzJ5lnDGfyYlmnLv5uI4s/6Wv8GZPdHUphFElEnXgZX5
         LiEMB0vKop+xVY18XXwkDeDIrc0xWOgRFG5uqfXZY5CLlI/IDQFqjoF6rD6mIYYmVS4o
         Lq+nQXZ7GxKQwyAl9rdvzWf3g6k3vUIYqgxu8pzQ6ueUoV/WZ5Gn9oi3PqxvHiCkxFKw
         bkOg==
X-Gm-Message-State: AB4q+uGf0jRLsrohyUJPMmcDdQRzM8joou4F/ip0jA5Azv8hIOAbWDi4
	yCZistmMC628LnjtW3ZxK+2plG4TMZcR6d6NZmg3J/V2a30GnVq9qBafjUCCF5VBW5fWz5C7rLT
	IOjhbCqw=
X-Gm-Gg: AZFdTZfaAeIzNJoEbKrIrC1VcE5g7I2AmY1Zal9RmLtiU1UAbfT6i7G6xgfTpQ5mObl
	WgXmzLpJaHpYOJkyec7Idxqj5fFS8Pui3zp6esCy1mSP4LQvBBDbIQyEdS7KhCWYXofX1nK5DpP
	D+hz3pUIHJzOwz7q8Ry3N3DmS5izB0aRDj4VqnlbtYQam8aT0OrcqmkWqAV46KUskiribsxCIGO
	GOoxMpfzwEYszVMP/nqSQ+mO8qdHjnzwJZcF7ryP8wF+Wokb1RLGtxAjZCZW7l5IIERRIDGC8WY
	vQa5mrtPIYl3SlNce3nnSBdO8E4GzKUYn9zNRhw5j1DzTp7olLhbUe9SeO6uQlFszd0JJfepyXm
	dSdBVFR3272N1YlcBEWIok5M4d/L29GTRVCTogrx5TRzIjHDgExPMRR9PZwKvHtvm011NEyXADE
	FVWccZJ7nihNVdSOASnUMNAy4yOevVeTKul1PXNpqCFmzO04RIvw3Qzz3wNOAsFpyDkxGKR14nd
	7JFSjUdD53mS/NuN+TaF9GWNuvG+RgWGeoGbxNQx2dv383Xio+++4J1NKWVZlOii1EzC/7Oyw0V
	1ybL023dRuLRvFZNAX80hrboNcLjrTO9aXwC4Yr0q9qkc/JvezW9hYKWF1yVKzbbrWdWhdzsNw7
	5yhv3ZhManxu2laS4bv+J/WVoCKPABhL+asdZ14N7Ycs2f8QI/wmbDFYM5w==
X-Received: by 2002:a05:6830:4388:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-866840b5558mr11703283a34.28.1798254988926;
        Fri, 25 Dec 2026 19:16:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 10/13] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:16:06 +0000
Message-ID: <20261226031609.3146085-11-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 6a2bf82d9143a219769b077111cf948a151c3f2d upstream.

When an io_uring fd is shared across processes with separate address
spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
another process's armed IORING_OP_WAITID request with a non-NULL infop
pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
24 zero bytes to the submitter's infop virtual address inside the
canceling process's own address space.

io_waitid_cancel() calls io_cancel_remove() with io_waitid_cancel_cb(),
which invokes __io_waitid_cancel(req, true) -> io_waitid_complete(req,
-ECANCELED, true) -> io_waitid_finish() -> io_waitid_copy_si(). That
writes six zeroed 32-bit siginfo fields to iw->infop in current->mm (the
canceling process, not req->tctx->task), and __io_waitid_cancel() then
immediately queues -ECANCELED via io_req_queue_tw_complete(), discarding
even any -EFAULT.

Skip io_waitid_finish() in io_waitid_complete() whenever ret ==
-ECANCELED and free the request state via io_waitid_free() instead. This
matches the existing no-copy cancellation paths in io_waitid_cb()
(tw.cancel) and ring teardown (NULL tctx), removes the now-redundant
copy_si parameter and cancel callback wrappers, and leaves normal
completions unchanged since __do_wait() never returns -ECANCELED.

Verified with scripts/checkpatch.pl --strict, W=1 builds on x86_64 SMP
and UP configs, and a paired QEMU test covering cross-process
SYNC_CANCEL and ASYNC_CANCEL cases alongside normal waitid controls (a
reproducer is available privately to maintainers on request).

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Cc: stable@vger.kernel.org
Assisted-by: Perfloop
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has no io_cancel_remove() helpers and no cancel callback
wrappers: drop the copy_si argument from the open-coded cancel loops in
io_waitid_cancel() and io_waitid_remove_all() instead. Task_work
callbacks take the io_kiocb and use io_should_terminate_tw()]
---
 io_uring/waitid.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index f783ca1b4c19..75af9be8a6b0 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -132,7 +132,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
+static void io_waitid_complete(struct io_kiocb *req, int ret)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -144,7 +144,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (copy_si)
+	if (ret != -ECANCELED)
 		ret = io_waitid_finish(req, ret);
 	else
 		io_waitid_free(req);
@@ -153,8 +153,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	io_req_set_res(req, ret, 0);
 }
 
-static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req,
-			       bool copy_si)
+static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -173,7 +172,7 @@ static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req,
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED, copy_si);
+	io_waitid_complete(req, -ECANCELED);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
@@ -193,7 +192,7 @@ int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		if (req->cqe.user_data != cd->data &&
 		    !(cd->flags & IORING_ASYNC_CANCEL_ANY))
 			continue;
-		if (__io_waitid_cancel(ctx, req, true))
+		if (__io_waitid_cancel(ctx, req))
 			nr++;
 		if (!(cd->flags & IORING_ASYNC_CANCEL_ALL))
 			break;
@@ -219,7 +218,7 @@ bool io_waitid_remove_all(struct io_ring_ctx *ctx, struct task_struct *task,
 		if (!io_match_task_safe(req, task, cancel_all))
 			continue;
 		hlist_del_init(&req->hash_node);
-		__io_waitid_cancel(ctx, req, task != NULL);
+		__io_waitid_cancel(ctx, req);
 		found = true;
 	}
 
@@ -252,7 +251,7 @@ static void io_waitid_cb(struct io_kiocb *req, struct io_tw_state *ts)
 
 	io_tw_lock(ctx, ts);
 	if (unlikely(io_should_terminate_tw(ctx))) {
-		io_waitid_complete(req, -ECANCELED, false);
+		io_waitid_complete(req, -ECANCELED);
 		io_req_task_complete(req, ts);
 		return;
 	}
@@ -283,7 +282,7 @@ static void io_waitid_cb(struct io_kiocb *req, struct io_tw_state *ts)
 		}
 	}
 
-	io_waitid_complete(req, ret, true);
+	io_waitid_complete(req, ret);
 	io_req_task_complete(req, ts);
 }
 
@@ -385,7 +384,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 		 */
 		if (!io_waitid_drop_issue_ref(req)) {
 			if (io_wq_cancel_seen(req, issue_flags))
-				__io_waitid_cancel(ctx, req, true);
+				__io_waitid_cancel(ctx, req);
 			io_ring_submit_unlock(ctx, issue_flags);
 			return IOU_ISSUE_SKIP_COMPLETE;
 		}
-- 
2.55.0

