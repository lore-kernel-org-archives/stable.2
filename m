Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264340;
	b=PsvYUb8qXmVoOfCIrUlL5HMGS/PJh88CSUt9iMEfbDoVP1/PNIQVVeWRPR6laCxGIgGi
	 0+erEx+3cuoRMhBnDLYYhsH971boM5R9I+498zLgYchF9cvbigVPxgBxPgFKRljzqyDmT
	 Z1vAcjfdNLCo7oQRHLv70jmn2XCm4wqseHRSOEYBxXswvNRJUVImsRFdwUV63QL+xSaNo
	 B+G/qoDhxFe0uv9dbnZkTKW1kHXDiZmunhaFarq8QDKNWk+FhzwW9rouZXUgS3SrspNcl
	 xIbiGKEJIptPGcHfVIfDQzoMgd2sbAVUn9xMjgZiFylI1ZlH8EKxbwp7E5sDB3dLDzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264340;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+60tnNXqdHR4LUEkW5NUkb9JkZLBZA4aqoP1vQYq4MA=;
	b=TzuC4G8B9p7X39+WN5HDi1jKXaOWDKsvBn7p38iJpdXRvcYmvB5Srxb/HF2Fdr3KOzdQ
	 zXCq/koIpUoN5dPb/P+xGTA+3LbrUOMiviOmUcoLkUzk02RCiYtH5QdNHYgtQp0rll3YF
	 3PA3KVbIu3jItudyJjy1T7EtYtWqODA4OtBYLZOqSxmYKO47XPyLuSHIlxunfD19Anu0r
	 u2sM6lU8puPBAzNpRR5m9pVYg/ZMOKxDq2jOPisU/Y/kM4o56X20+UiPTMAVOH9LB8jy+
	 bDlegc0SH5ac3x9mmpF7FctRbYmy7zxxcifJHVdbAdNRpFQ75YelC06iawvsT3CD3Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92tg7rV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CC8606A327;
	Mon, 14 Dec 2026 16:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92tg7rV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797264340;
	b=I95E6fxAGQdfgkx8lAxn+ht76BJvVmj8ebpF8bKuyx8TNhYo1/oIxlfUNOB0NF63J2/U
	 dzJfJ7yFwbR3vbXcDYpAVOb6tTcXqdnhCPK37kkxIy4uvd6LJETz1SgpOIwvBW/5hpx8o
	 KR8PDAbZFLBJJuZFFJvgUWLcGgqOO85rmNPIae4jR2g3wLUMdrrAZityCnCtBfF9aY+8t
	 MXuWvHKwNkVfA+w9NChGQSrzWFDdPd0uIcdi13DMw4BhWMgFh7Kcz/eiZ5uouiH8drfrq
	 uushVxye4nmljso+29rPtcVS0z4QtujY6aVoP4E7ERzctaXBSO84aIGjm1rOAKfeMEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264340;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+60tnNXqdHR4LUEkW5NUkb9JkZLBZA4aqoP1vQYq4MA=;
	b=vLeiE7XTay2xg2ELbL6vYVzXwo99NiFRZ2sPiKL4eXMWPmJ5mW4r2+MAqg3rMd7SGUL7
	 7PoNHrcDYTDYhICqkprmBox6RVtBRTmaS2pjTxivg7AognL2vCRDrQnGLttIIXl3aZnpd
	 DLeUKPh03bkN/SC+7vd/bePbNM6xvwr7xWWlUsAyrY94Rqc/rmVyaW8wDELuVXKfN0H+R
	 P3RXaIy2/AgQHqDsrm/cpg5lf049MreUzfhVTzcDVHMmHzV7SsLwe6KqvWDTR+gyOzRpG
	 wffXxY2SSaaJyJfaV79lhfvAHo/3jVVnBI/aEy1CbwaLlrgKf2iDNe83z7FkUubk7rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23CF31F01564;
	Mon, 14 Dec 2026 16:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264339;
	bh=+60tnNXqdHR4LUEkW5NUkb9JkZLBZA4aqoP1vQYq4MA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T92tg7rV/NfZzM4Wze+8Ae3IPZ/DhbZDzGq6T32+lcenTEyO3LNB6yd5rWdLKPg7l
	 yxr+OtrL5h/pITHFlmFXg8Vx/lAoFpCe5CYFlSnTdGTYwNFAx6T5qLYsUeJX3ZAuYH
	 ZhD+6XmgeUibPJ762Yny1ECiv+KBkbFVkEUSQqnYgEIQF81qec9y7ScR2LNWoDrVuo
	 7Ia9uY8UqHXugZPIfZoyh/ElG9p5PPiKM/oZ39dUX9tj0bpfulWYVXrV/mDQBhYYIq
	 jEeb1LzIctqdXwckJMlXPfKgMRyjm7L6VkGPgSEp5INSKYaQnhVAy1FGu/o+mgJ7l/
	 KBcAdiyJbfe5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79D6453C27;
	Mon, 14 Dec 2026 16:05:38 +0000 (UTC)
From: =?utf-8?q?Tom=C3=A1s_Senart_via_B4_Relay?= <devnull+ts.perfloop.ai@kernel.org>
Date: Mon, 14 Dec 2026 17:05:38 +0100
Subject: [PATCH v2] io_uring/waitid: don't copy siginfo on cancellation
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
Message-Id: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/42OQQ6DIBREr2JY9zcFsTZd9R6NC8CP/MaAAWs1x
 rtX7AW6fDOTl1lZwkiY2L1YWcSJEgW/gzgVzDjlOwRqd2biIq5ccAl6cQ4+ikZqwShvsIdEHXk
 boK65QSGVvJUV2wVDREvzIX82P05v/UIzZmNeaJUQdNw1Lkc2RPA4j7lylMYQl+PYxLPirw8TB
 w4aVYWiLQWifAwYbR/CcFbEmm3bvpWDqs3zAAAA
X-Change-ID: 20261214-byhh-waitid-cancel-siginfo-771ce24a4835
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797264338; l=5314;
 i=ts@perfloop.ai; s=linux-zswap-send; h=from:subject:message-id;
 bh=v9O4lCRHdGwQ/51CTHm9zFw1cvMv9yKcWlSknhLO5ys=;
 b=f1gT7rcrACiwCFVRWhlWXVCtzRNvaKDzOOu42dLharpbbJbyOshJVdGkp94EX1BZSbzxTt19w
 +6EtiRCHTAPBx1iKU5qb/NSXXqCssay9RbP4EAGLmaZlEUgnxLYNeeH
X-Developer-Key: i=ts@perfloop.ai; a=ed25519;
 pk=b+DBayzsW8pO9vRMlsrjlegfP4eogiqFEXM4mEKusH8=
X-Endpoint-Received: by B4 Relay for ts@perfloop.ai/linux-zswap-send with
 auth_id=1492
X-Original-From: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Reply-To: ts@perfloop.ai
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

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
---
Changes in v2:
- Fix author and Signed-off-by email address to ts@perfloop.ai (no code changes).
- Link to v1: https://lore.kernel.org/io-uring/20261214-byhh-waitid-cancel-siginfo-v1-1-bea5e2d32ee4@perfloop.ai/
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


