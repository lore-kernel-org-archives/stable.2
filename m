Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263751;
	b=HLZX5oSP4vOGLrQPa0Agv3ef6+t27vmSQTyBlsB7gQraYPLUKOmmpaIoenVDTH3dj+En
	 CTVfXCsu2NxBSkDk/4RlFjh/ANb8nUnkAfatMGgyINipAZJDXnZLXcdX+egiyrvBisnJI
	 eZWx3ZnNm147lXAjmIL4er1D26DxcbX8lJltU9J2C2R+OJBFKGXdz2tWmv3wJ5AVUnp85
	 o51VWr28KgV5OzJDxMxWiUbCtXw5SDLvgBdu12SqDAghdYXvUnGkGK/ULtZr+wWG8RJRN
	 1WLuhyacKsz9utQd1ogccrEP5pSItAQioki1T68xonpUektS52qrAejoqESlCQ7Si7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Iw5LUZJfI9nzGILWdbpL0h3fzfI0j8Pp5MrKO6c97Is=;
	b=uJnz7MMYHfmvF5MLdsTWVH0J+7ZVwtCApP+S+Bn1SP6N7xPc/+KEz+FA/a5N6mTIjnjj
	 tGQ89kyGmKpC04frJQ5WHwi6Hxom3NlySxzmF+1Qbz1JZoeR3Kf81R+PoIr435vMaoE1M
	 RMSssBUWqc13AJlRqwTeKeFxLTqhFhzAbBai8X3mNhi5iwJ25MjEXoNivi6b1stgTDaBn
	 U0vynjZmwJDCV4tMJA3glu8vLvJd2bZBAShBZABtDOFOR/WMHpoNJHOxMVimwBcZ/yCxN
	 lmt7Z3h8rnwb4gtTVZqD1NmtrBsBl3cfQxhDOH06yEWo7RLhXx+K6/kFHRpXNTRjSdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcPL650c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26CE606A31D;
	Mon, 14 Dec 2026 15:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcPL650c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797263751;
	b=cOvWpGOhCkKNlaUZtdgcegwI2h5jcbZP8NsQFefGV/KknALiqYjhM29Yx9pjMgtAP8rV
	 FHutCV+PkOdam4QYcokv+0TzUBQcY9/gau2jgSb0TrPnEZyE9tl1YDvBf5citj2vqPXVN
	 56u5n2Su4vM3vrpAN9ZjbkrIOq+HbIqU6xpI0ZHmjCSGTlEtafQWYOAE0M7IMPaMiIIQW
	 7STYeVKyK95yIRSC9gnfxP6YW8IQhJB607gMS+xHXsrB1fCGcvh04HuebuXkFW0lNx78w
	 F9VYNq47P8xiuwlp0kELPUEoN0AmEnZmebk/1GECAmYbAtE6vZuaBJmrCyBEVYo+ZYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Iw5LUZJfI9nzGILWdbpL0h3fzfI0j8Pp5MrKO6c97Is=;
	b=rRhKXco7qu6YC6YvUPAOZk0kVXeKKw3yWqB0PA8TW9c3cO4aHChUYT4Cma1JEpXvt8Uf
	 P1vBLm4+jSFSWeu8MT1QP/nvWSfe6bpGFKtyv9ZUnA7CjICghRm8JPwBLm9OQ0WVI3zCJ
	 1+EO7VXkYIrwASPS4P3gLrSen17mYGiWioF3FGsd/vb649Tet2gmJOUhp9KzTIyxBY7wJ
	 c1DIQm1yjJeNx8VSn5Wd0XyR7aioAFvbVsBKLRkEzgEyQ0J/sjvq2Ct+jw1q4DljeLXg+
	 Vgo1sFNFWsfi3yzGSSlrKFDdDtFfCqxBsa/0K3gfhYQJphqcITC+r3JV3g/Z1eFTNmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBD351F00936;
	Mon, 14 Dec 2026 15:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263751;
	bh=Iw5LUZJfI9nzGILWdbpL0h3fzfI0j8Pp5MrKO6c97Is=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VcPL650c36ofJV33DcQMjmXbaaUChVrUuKk0/1r083AYhpmpiWe1uUZIqAvyoaYjT
	 Ce+sMUtyLAVwqDEBdCTathXWeZFD2eG/f9i/V7hPLhlFz0njtT88IZ9U5zlvvndOAG
	 H/ApgmZzJLFua9LN+31UNzKSFRF7K7PWA9fFZXm8YDfk7VeRn1TBqOXUfF4U45/y/s
	 45ydZF81ZxNQHbJJG3JcebYrFo65e9tZxyip39G4Cs1TFk61XlJcDAZemHGgmw6JZk
	 G+kNSPe75jQbIHavtihsOoAeMk9/QqhePBOzp/DsD1pAbUnZvkBDuwHqfIErJUlF5S
	 NSA5R0btf1VHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C06753C1C;
	Mon, 14 Dec 2026 15:55:50 +0000 (UTC)
From: =?utf-8?q?Tom=C3=A1s_Senart_via_B4_Relay?= <devnull+ts.perfloop.ai@kernel.org>
Date: Mon, 14 Dec 2026 16:55:50 +0100
Subject: [PATCH] io_uring/waitid: don't copy siginfo on cancellation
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-byhh-waitid-cancel-siginfo-v1-1-bea5e2d32ee4@perfloop.ai>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ7CIBCF4as0s3YSQbTGq5gugE7LGAOGQa1pe
 ndBl//Ly7eCUGYSuHQrZHqxcIo11K4DH2ycCXmsDXqvT0org+4TAr4tFx7R2+jpjsIzxylh3yt
 P2lhzPhyhAo9MEy8//Dr8W57uRr40sT2cFUKXKxPaNKWMkZYC2/YFPqmnd5kAAAA=
X-Change-ID: 20261214-byhh-waitid-cancel-siginfo-771ce24a4835
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, =?utf-8?q?Tom=C3=A1s_Senart?= <tsenart@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797263749; l=5098;
 i=ts@perfloop.ai; s=linux-zswap-send; h=from:subject:message-id;
 bh=iu4u6NJJGecpgvJfXJdNmOXHQvUGYM0pLip1KrbYlkY=;
 b=UtrmGdpQbqxc8trjKFa/oAhnYGOObeUxRXCKTXHsAQLuq6Nsjpzg1o9U2IjiLqpS/FvVM2mP2
 C8JhDy5pRwVD/GXRZSBJmvn8hrH2PSw+mll/tllql728PU45Ar4JQh9
X-Developer-Key: i=ts@perfloop.ai; a=ed25519;
 pk=b+DBayzsW8pO9vRMlsrjlegfP4eogiqFEXM4mEKusH8=
X-Endpoint-Received: by B4 Relay for ts@perfloop.ai/linux-zswap-send with
 auth_id=1492
X-Original-From: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Reply-To: ts@perfloop.ai

From: Tomás Senart <tsenart@gmail.com>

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
Signed-off-by: Tomás Senart <tsenart@gmail.com>
---
 io_uring/waitid.c | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 6e3c39729..7ebf73053 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -126,7 +126,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
+static void io_waitid_complete(struct io_kiocb *req, int ret)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -138,7 +138,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (copy_si)
+	if (ret != -ECANCELED)
 		ret = io_waitid_finish(req, ret);
 	else
 		io_waitid_free(req);
@@ -147,7 +147,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	io_req_set_res(req, ret, 0);
 }
 
-static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
+static bool __io_waitid_cancel(struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -166,32 +166,22 @@ static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED, copy_si);
+	io_waitid_complete(req, -ECANCELED);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
 
-static bool io_waitid_cancel_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, true);
-}
-
-static bool io_waitid_cancel_nocopy_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, false);
-}
-
 int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		     unsigned int issue_flags)
 {
-	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, io_waitid_cancel_cb);
+	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, __io_waitid_cancel);
 }
 
 bool io_waitid_remove_all(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			  bool cancel_all)
 {
 	return io_cancel_remove_all(ctx, tctx, &ctx->waitid_list, cancel_all,
-				       tctx ? io_waitid_cancel_cb : io_waitid_cancel_nocopy_cb);
+				    __io_waitid_cancel);
 }
 
 static inline bool io_waitid_drop_issue_ref(struct io_kiocb *req)
@@ -221,7 +211,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(ctx, tw);
 	if (unlikely(tw.cancel)) {
-		io_waitid_complete(req, -ECANCELED, false);
+		io_waitid_complete(req, -ECANCELED);
 		io_req_task_complete(tw_req, tw);
 		return;
 	}
@@ -252,7 +242,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		}
 	}
 
-	io_waitid_complete(req, ret, true);
+	io_waitid_complete(req, ret);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -354,7 +344,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 		 */
 		if (!io_waitid_drop_issue_ref(req)) {
 			if (io_wq_cancel_seen(req, issue_flags))
-				__io_waitid_cancel(req, true);
+				__io_waitid_cancel(req);
 			io_ring_submit_unlock(ctx, issue_flags);
 			return IOU_ISSUE_SKIP_COMPLETE;
 		}

---
base-commit: c75841263e0cb922c363806750f22f962f2aa123
change-id: 20261214-byhh-waitid-cancel-siginfo-771ce24a4835

Best regards,
--  
Tomás Senart <ts@perfloop.ai>


