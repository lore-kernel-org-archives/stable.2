Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=WsKebw+XlFdrV4Qo4vRbhOe9IynBXjqwsTzurC7T8qT2OTX5fRSe72dNBsMBtFqjgVr3
	 gozv+7/N83uZC70q/orQEswyadD6PUA9UpHMEVnC5z9sPYtAdIWeI1IQ71+I4i03dNzBe
	 z9S2biLq9N9T8P9D0oOhdcXubRZjO/KPNIAnQdVBiKMlNJvdJqvYmqN/ZAl1MywlF23rc
	 MgbIdECh3Gu8Pp+9eIrRjt4bax9VXB7CohKKBMjiC4ydcnz66gkLT2l3H7vJQXfNLR++6
	 Iop1MlCXxnIm4BWH6ehlLmrGXt0tEwMM0YRioEIBEDmnRJZuIK+QWqOYbHGguNBqbuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
	b=sm+3kPGdPRolNxcDwc/3bSi/K9jX/jr/Wrj3M1Tn2LkzDljD590/V7hQULG5bhADbWEd
	 I5c3eRo9pLGGTPKgDpGmq1S5g8hvkORzbp4FMkYifvGNWHgv7vYBPkIK+sV8btXTknUeo
	 xOviW6Nxr39E/3uX+y73YsuDMhS1mEXMgMNHV+/dNdknCKE0ip4sz0lXAAlHY+IbvdyX+
	 Id7J963GI+MJd86R5HsYeliHSlOGHqc2Zs9sytJJXdJhHzCkMTOqO+3YP6yT0VWtfufZ3
	 y17MXpeLmAKfiu8y1lpWaORgQ02j14QQHNtGAW4FWWMmzMBw0kCXXUTH81td8rg+fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdPPTAT3;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB51606A695
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB51606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdPPTAT3
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866668b9765so2556672a34.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466056; x=1799070856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
        b=BdPPTAT3jad2NkCibS31oZlLu3kzapnv1KRyHxPpxe7i6LHYkN+4jsqvmmHbWJOwTc
         Ka7ICMu9B/aFMTg/VqZOtvQUX1/Oaw1vG6NNYnDF1nZ6kmrae2tmmK2atk7JLpavnpmi
         g5LFnhbPFFNM5iA0khc+XZ9FDmVZPdZmeh0t5VqvSXqjCGt1aolubtwpIGM/PsdDh/98
         2hcQkwOyby6JXfftjcyGMPvML7wkSBCxPOhOj7mNR7fKjmwYgvz1lPpADZKE7AZAOVaJ
         XziFMLjd0T1PB1xNv5rSFORSQVCF3eP07dYCM08xL0byHKUJlaFMwQaiT6g9UZGeVkZV
         XUjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466056; x=1799070856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTddxrVO63bASWC58PSEkfNKZVgPx7KA7RYWtdSPMdY=;
        b=QXE/L3hwGt7I6rWRFNskrtdnGmiDeXqzcx7eV8ldX8e5/B4vwQ/vH3onEzR9o6yHt/
         IHgOvjEe8svvmbM/e72Ecn6STYnoRgpzexvPo2Sp5UXV5GC8zCIf/oo0QEIsGwDt8wW/
         uz5Lf/6JYy26cSQyAsQCU4Xg1ZJi4mFEvHkEOU4d1RKvvcr4DE2lW2seNp0Yk2PyJ6fV
         t2yXANvQUXQVaelEJYf4kZBdLqZoXpvUkyBRW1ifBu7KUWhyEdAH8Rlmim+tPjGrebVe
         YwR00QUllEHJZZBHBpdH3mmsbo+ro7De9qOPFuE3SEBcKYr+Ad1SKUGxCG3Vo4uoHlz7
         /jtw==
X-Gm-Message-State: AB4q+uG9hdYvfuvrRScGATkCU/s6cRRVSshy4wJXcEMZraGB1fiX2e6+
	RNOayGB70/ob6Fu0dTai4DwAbH2taoB5arw6tNCNJfgMWyeWH1AN/JeC8YJeQY+Q19w=
X-Gm-Gg: AZFdTZe2M60Ic+8qjdcXglTERhtu5U45O7gOkzgsrXIORVN+UV0/f3CbMHuX20xfD3O
	84EY15SwCUuOh3FneBPpIjkRACl0Drg3uZI0rdswMqEJEpat+vePx+0vSQoI9DXSYRH/m1eMSzR
	/icgWgdQWR5Aa6zuLd1oY6fAWGqprNol3WkKLr8txnsD3mKoR+PmNSzrefL14xvKOHmnmVQ8b1z
	ftA6vFqSV7lNDBEgweoYL19RWLTsP8Ne59ZCK7yk2QD3ZvFcjzwyNWsEyym2Fnp6wjFvuuxA79G
	VNJIbwHqmICC6hqyuiBeKZNo+yTwExE1vI2T4IqpZabYppJbEuIoGM+JqbXvgNno54IhHMz7Pgi
	vDIPW2uyyhheT1f3p/oW0MjW1UysFxnlCLVHoin/TYY+mwp2ITXQY2sWZUQYSgjgiNqX4qjkryp
	+dZCXWj58EJqJCoIsd/tTdc1iSBjrNwgvFv30bDi3bzgKJORLLY0QVK7lNWXOkYDMF3SUEG6RFm
	icxlPKJ3LA53g9gZ49yRKkQusZWXE/qioIk44Pj7+i2X7gXsMLUfeJRZneo0KuXHO/Ag+8Wn/vb
	4UgRjfdW5nqjnN8l466QFmGZwrUrlpeGzoapwCZ3hECNywl/E/2nYTZLCSRJ5Jn0kpF3JzGoORa
	9O7DSCEePE/nTP7xsVB++wyNyMhtW3xJpGonnHT/a2YBy9axhTH0ZJtq5B7QOlRaMOdVywlKncV
	xEcfLxAIDvfNT6A+Yutd/n3IVxXyuzrTVlnRTzAuY=
X-Received: by 2002:a05:6808:178e:b0:4d6:90d4:6bb with SMTP id 5614622812f47-5899e4ba024mr18458429b6e.45.1798466055712;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <ming.lei@redhat.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 08/15] ublk: remove struct ublk_rq_data
Date: Mon, 28 Dec 2026 21:53:16 +0800
Message-ID: <20261228135323.3014430-9-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Caleb Sander Mateos <csander@purestorage.com>

[ Upstream commit 7ba962f4d73b2b768c977db2c7cd9551798bba26 ]

__ublk_check_and_get_req() attempts to atomically look up the struct
request for a ublk I/O and take a reference on it. However, the request
can be freed between the lookup on the tagset in blk_mq_tag_to_rq() and
the increment of its reference count in ublk_get_req_ref(), for example
if an elevator switch happens concurrently.

Fix the potential use after free by moving the reference count from
ublk_rq_data to ublk_io. Move the fields buf_index and buf_ctx_handle
too to reduce the number of cache lines touched when dispatching and
completing a ublk I/O, allowing ublk_rq_data to be removed entirely.

[ Ming: adapted: 6.12.y has no zero copy and no auto-registered buffers,
  and it still queues requests by ublk_rq_data->node, so keep that
  struct and move only the reference count. It is a kref in 6.12.y: make
  it a refcount_t in struct ublk_io, and drop the two kref release
  functions. ]

Suggested-by: Ming Lei <ming.lei@redhat.com>
Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Fixes: 62fe99cef94a ("ublk: add read()/write() support for ublk char device")
Reviewed-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250620151008.3976463-3-csander@purestorage.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 96 ++++++++++++++++++----------------------
 1 file changed, 44 insertions(+), 52 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 8a37c405e9f6..244623fbad10 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -69,8 +69,6 @@
 
 struct ublk_rq_data {
 	struct llist_node node;
-
-	struct kref ref;
 };
 
 struct ublk_uring_cmd_pdu {
@@ -126,6 +124,17 @@ struct ublk_io {
 	int res;
 
 	struct io_uring_cmd *cmd;
+
+	/*
+	 * The number of uses of this I/O by the ublk server
+	 * if user copy is enabled:
+	 * - 1 from dispatch to the server until UBLK_IO_COMMIT_AND_FETCH_REQ
+	 * - 1 for each inflight ublk_ch_{read,write}_iter() call
+	 * The I/O can only be completed once all references are dropped.
+	 * User copy operations are only permitted if the reference count is
+	 * nonzero.
+	 */
+	refcount_t ref;
 };
 
 struct ublk_queue {
@@ -472,7 +481,6 @@ static blk_status_t ublk_setup_iod_zoned(struct ublk_queue *ubq,
 #endif
 
 static inline void __ublk_complete_rq(struct request *req);
-static void ublk_complete_rq(struct kref *ref);
 
 static dev_t ublk_chr_devt;
 static const struct class ublk_chr_class = {
@@ -609,34 +617,27 @@ static inline bool ublk_need_req_ref(const struct ublk_queue *ubq)
 }
 
 static inline void ublk_init_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io)
 {
-	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_init(&data->ref);
-	}
+	if (ublk_need_req_ref(ubq))
+		refcount_set(&io->ref, 1);
 }
 
 static inline bool ublk_get_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io)
 {
-	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		return kref_get_unless_zero(&data->ref);
-	}
+	if (ublk_need_req_ref(ubq))
+		return refcount_inc_not_zero(&io->ref);
 
 	return true;
 }
 
 static inline void ublk_put_req_ref(const struct ublk_queue *ubq,
-		struct request *req)
+		struct ublk_io *io, struct request *req)
 {
 	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_put(&data->ref, ublk_complete_rq);
+		if (refcount_dec_and_test(&io->ref))
+			__ublk_complete_rq(req);
 	} else {
 		__ublk_complete_rq(req);
 	}
@@ -1126,15 +1127,6 @@ static inline void __ublk_complete_rq(struct request *req)
 	ublk_end_request(req, res);
 }
 
-static void ublk_complete_rq(struct kref *ref)
-{
-	struct ublk_rq_data *data = container_of(ref, struct ublk_rq_data,
-			ref);
-	struct request *req = blk_mq_rq_from_pdu(data);
-
-	__ublk_complete_rq(req);
-}
-
 static void ublk_do_fail_rq(struct request *req)
 {
 	struct ublk_queue *ubq = req->mq_hctx->driver_data;
@@ -1145,15 +1137,6 @@ static void ublk_do_fail_rq(struct request *req)
 		__ublk_complete_rq(req);
 }
 
-static void ublk_fail_rq_fn(struct kref *ref)
-{
-	struct ublk_rq_data *data = container_of(ref, struct ublk_rq_data,
-			ref);
-	struct request *req = blk_mq_rq_from_pdu(data);
-
-	ublk_do_fail_rq(req);
-}
-
 /*
  * Since __ublk_rq_task_work always fails requests immediately during
  * exiting, __ublk_fail_req() is only called from abort context during
@@ -1168,9 +1151,8 @@ static void __ublk_fail_req(struct ublk_queue *ubq, struct ublk_io *io,
 	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_ACTIVE);
 
 	if (ublk_need_req_ref(ubq)) {
-		struct ublk_rq_data *data = blk_mq_rq_to_pdu(req);
-
-		kref_put(&data->ref, ublk_fail_rq_fn);
+		if (refcount_dec_and_test(&io->ref))
+			ublk_do_fail_rq(req);
 	} else {
 		ublk_do_fail_rq(req);
 	}
@@ -1279,7 +1261,7 @@ static inline void __ublk_rq_task_work(struct request *req,
 			mapped_bytes >> 9;
 	}
 
-	ublk_init_req_ref(ubq, req);
+	ublk_init_req_ref(ubq, io);
 	ubq_complete_io_cmd(io, UBLK_IO_RES_OK, issue_flags);
 }
 
@@ -1489,7 +1471,7 @@ static void ublk_commit_completion(struct ublk_device *ub,
 		req->__sector = ub_cmd->zone_append_lba;
 
 	if (likely(!blk_should_fake_timeout(req->q)))
-		ublk_put_req_ref(ubq, req);
+		ublk_put_req_ref(ubq, io, req);
 }
 
 /*
@@ -2041,8 +2023,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 }
 
 static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
-		struct ublk_queue *ubq, int tag, size_t offset)
+		struct ublk_queue *ubq, struct ublk_io *io, size_t offset)
 {
+	unsigned int tag = io - ubq->ios;
 	struct request *req;
 
 	if (!ublk_need_req_ref(ubq))
@@ -2052,7 +2035,7 @@ static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
 	if (!req)
 		return NULL;
 
-	if (!ublk_get_req_ref(ubq, req))
+	if (!ublk_get_req_ref(ubq, io))
 		return NULL;
 
 	if (unlikely(!blk_mq_request_started(req) || req->tag != tag))
@@ -2066,7 +2049,7 @@ static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
 
 	return req;
 fail_put:
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 	return NULL;
 }
 
@@ -2135,7 +2118,8 @@ static inline bool ublk_check_ubuf_dir(const struct request *req,
 }
 
 static struct request *ublk_check_and_get_req(struct kiocb *iocb,
-		struct iov_iter *iter, size_t *off, int dir)
+		struct iov_iter *iter, size_t *off, int dir,
+		struct ublk_io **io)
 {
 	struct ublk_device *ub = iocb->ki_filp->private_data;
 	struct ublk_queue *ubq;
@@ -2166,7 +2150,8 @@ static struct request *ublk_check_and_get_req(struct kiocb *iocb,
 	if (tag >= ubq->q_depth)
 		return ERR_PTR(-EINVAL);
 
-	req = __ublk_check_and_get_req(ub, ubq, tag, buf_off);
+	*io = &ubq->ios[tag];
+	req = __ublk_check_and_get_req(ub, ubq, *io, buf_off);
 	if (!req)
 		return ERR_PTR(-EINVAL);
 
@@ -2179,7 +2164,7 @@ static struct request *ublk_check_and_get_req(struct kiocb *iocb,
 	*off = buf_off;
 	return req;
 fail:
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, *io, req);
 	return ERR_PTR(-EACCES);
 }
 
@@ -2187,16 +2172,17 @@ static ssize_t ublk_ch_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct ublk_queue *ubq;
 	struct request *req;
+	struct ublk_io *io;
 	size_t buf_off;
 	size_t ret;
 
-	req = ublk_check_and_get_req(iocb, to, &buf_off, ITER_DEST);
+	req = ublk_check_and_get_req(iocb, to, &buf_off, ITER_DEST, &io);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
 	ret = ublk_copy_user_pages(req, buf_off, to, ITER_DEST);
 	ubq = req->mq_hctx->driver_data;
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 
 	return ret;
 }
@@ -2205,16 +2191,17 @@ static ssize_t ublk_ch_write_iter(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct ublk_queue *ubq;
 	struct request *req;
+	struct ublk_io *io;
 	size_t buf_off;
 	size_t ret;
 
-	req = ublk_check_and_get_req(iocb, from, &buf_off, ITER_SOURCE);
+	req = ublk_check_and_get_req(iocb, from, &buf_off, ITER_SOURCE, &io);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
 	ret = ublk_copy_user_pages(req, buf_off, from, ITER_SOURCE);
 	ubq = req->mq_hctx->driver_data;
-	ublk_put_req_ref(ubq, req);
+	ublk_put_req_ref(ubq, io, req);
 
 	return ret;
 }
@@ -2233,6 +2220,10 @@ static void ublk_deinit_queue(struct ublk_device *ub, int q_id)
 {
 	int size = ublk_queue_cmd_buf_size(ub, q_id);
 	struct ublk_queue *ubq = ublk_get_queue(ub, q_id);
+	int i;
+
+	for (i = 0; i < ubq->q_depth; i++)
+		WARN_ON_ONCE(refcount_read(&ubq->ios[i].ref));
 
 	if (ubq->ubq_daemon)
 		put_task_struct(ubq->ubq_daemon);
@@ -2985,6 +2976,7 @@ static void ublk_queue_reinit(struct ublk_device *ub, struct ublk_queue *ubq)
 		io->flags = 0;
 		io->cmd = NULL;
 		io->addr = 0;
+		WARN_ON_ONCE(refcount_read(&io->ref));
 	}
 }
 
-- 
2.56.1

