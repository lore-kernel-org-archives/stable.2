Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254899;
	b=Aq3Gf4XZDntLJVqZkqglbcu6isA1y0nMCP4e14hAw6MVy+BUHFWjX5zNIgtTp3Uh+31y
	 BER7QvSvJ5UBAtq+voLbzeW0Sy0FwCoWLQE0nKs2iwUOHD4WjUUkvkvmGr+yeQ5HIGyLY
	 L3W86hnXoAj4WVDCqxCuuLmDri5ko4GmuYL26IaxCOufCoqiYKsa4Ef/q/hQC99S7uvfs
	 GN6luvRRT/qZYJBSUJ+dPCPjvT46O60WxFMwfG0qJpEgvZj8CJ4r5FGu6ZqgOOrPqyA6N
	 /PMS91Mx7RycAPjZtcvfoyN1ICjjKYq6u23MfD+du5FG061tKQUNVikWQSUAS63jS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
	b=Hy2VwrwcfQb02/UGVCsTjLXJLAsk9MHQN1yiiIY15K/kbV7ZwUcf/H/JboSE5SAqTE9R
	 SeBH+hg62kRD2LzYhs0K29HojZzDBs+IPsi+XzvoNkY8omiHOlYk9LEqb0ewRSFYdgMem
	 vs/NGe6t7yoGjloy3NvqLJvdmj9/xWQoBLol6HauE9S0N6mjWw7FwRUMaPNTqWyLRM75P
	 6POyYrVoG7ekuLEevbkszEtc9zqdli3SmYWyr9tV7ietmEGdqpaTNz3sncFg1bmsyzg2S
	 R9XA9eXM2fwoACCNiIhbCTs6cPBCIzBS9VYST1mAlr2Ow8ebEughYcTTK3+jsWASrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N29MzBgY;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6BD606A326
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6BD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=N29MzBgY
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86672d0af34so1755640a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254898; x=1798859698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=N29MzBgYP4Ff6iBVXbAq1d34zwBf8n5Ahr5Do8OMJ5ev4vK0ZeH36OHIO8rzW8tjBK
         evkQqo7UqRbzFCU5K41jfHIC8CJJmSxHKMaDRSITNwgK0OjBJ4ytZ2Hg8ajDqsHAR9qy
         nPXph0xH2VmYso28Img13SGhoG56IHJPmuLigREVk110KR1Vyr3uPbKmFFxZURUIMGBp
         mQPYzhbocFWCLsRvDrCeJTPPrGrjwPID1awxABoExkdd8B5d1ye/gjVw9blPgKC0rMww
         CYqwkkBSsRo+wYktOkQ17h8pu/K5PY/MD0Tu47yq2YF0hX1EoYzJK/D0OC6dRpy1pdCI
         lwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254898; x=1798859698;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=vDeU21AV8G7NvnV3Qd9Cir5oZLP8moSR4wWH9tUSREnsi/wwRaNB53gFAyd+upf+0k
         V/cX2LUhycMdZ9dKWxePpXS52EnUTjbTQhTSUk5+CiBFChDUepjMPg8gAgIgQmRfp/LC
         xiV/7m3PwRXT0YGkO17yDX04neXHev5jAOqXb5bBWmNLEkX0g7MxqSmysnw9EX0vxNZT
         jb9RIuzuws18vbwj2zzOtmcMtjuqVHuANKcL339HKbhXNt51fFVutnZQVWPNDna32hv+
         d97DkdexNg6BSoyjOZBtrYM3eYi2uwW7ukg7a8ZjusCm92FhZDD/xZJcmQV1PzqcGe4P
         jhrg==
X-Gm-Message-State: AB4q+uG7JQF4II8elxZB7PIiTpaop0jNJcrS8gZKYQyU+Ay/Cv1i2ofB
	wODF3R9VAt9kTla9dP8m+eNdKFi+jtXDs3cYZe1mqBcKJQSsOW6KWSFtN3HKWKlpxholCM5/1M6
	ZvTQmLxM=
X-Gm-Gg: AZFdTZe74ZG5oM1/LFrq7Uj2GXR/1K6A5f9DmXlgfp3/2z8Xp2+JMk2nuOgR47r6LUB
	E2hq0G1Y70/EqJz45jbeNy8I/qoLGbmkCQrJnnB/S6KgHpd/fYunpmw6yQFhv652hqiZAL34JsV
	oq/CYDxGYfcWRLZAfWxDJS/F75vj43xr9qjnUzfcMwW0Ja6OrW7lyreB0oRo7U4d5McTAa6gFuk
	0vx76r+JpbULfefahosCIJLrFnYRdUKMj4lyyIZI36RNr+nkjaKT8ai5jqZup9ku68GKnLD5RzP
	2vF24HICQoDxz53w+kmn/kFUvmGgTG+aElvKVNkMKqtkOiL4AfeHnowzGQODqcFbCaEdoGTBbZh
	EFI8EgmpPI9vbBmxjfDJDCv7kY7NEcwhNN/PiZEWUT2weG3PsdNz9mnHpUHaCbGsoDm20x+ujoT
	rmrHytv8cRVCDXODJeLQuFXneSYA2QqQC97dMAVqpP8TgtysRMhgAjdJwKLgoNQmwZAB2yowAiL
	fIXy2iiDzb8aQDAY/OPUor9FNXdWGpWPaNspSq3gYprv1RHF8vBHMe535Qtvzrk6420cf7+HkLY
	jjCBku+rotMPlHI3eDKwqWLUT++QW/CgwrG19qrQb94YY9n3ngBJabDjMR9HQjzYt8mZY3vbnZY
	Fnw7sQK2pA2OoLzTSX+sQ1wfC8hXC0V61cDhjkoWcXbNwWOJu2vjLegPXoT3G5ZDMFRZoI2Tcmg
	bzTro=
X-Received: by 2002:a05:6830:4111:b0:821:94d2:83cd with SMTP id 46e09a7af769-8668402a3f4mr10964158a34.9.1798254897909;
        Fri, 25 Dec 2026 19:14:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 11/21] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:14:23 +0000
Message-ID: <20261226031434.3144574-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
---
 io_uring/waitid.c | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 986fb46639e8..de130a586141 100644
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
-- 
2.55.0

