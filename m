Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254943;
	b=OdL5EvYsg04o73U8FB+RSlH3WNPxEt8taEDoVNM/d3VdgSw0mE7+l/Zx44VSsp2gmEx+
	 7ia+nWkLbp4Tw+4JL5ATnuhGBqiV9WVL8TWuzbO/Bvh8Hk0Z0E9AQPvwEj7K4WhNmCDFU
	 KBrh46nUmlUXE5hTX2GQZ1/FYHGdKYO1NTYqScE1mnCDoto0Xzsv8R+HZMYCRD2RdTILI
	 OulDrH8dxWO5v9ywhRKly6jpq+G7V18fOD10KOGIvKKWFpm3+ya6/CEBeLxSu6s8SZ585
	 MWicawE4UEixHi+d6RjdqiQ2kiH+0SsfMW7gPS2sw7byh+fOOCVDoyNmwKt8EyIfI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
	b=YHOU16czgSxu4F/J9OdHqab9gBn3SngEDxGxH1oQ05BmvRbWB0nem4UywiwtNWwYtgk5
	 pguVVvp6ZcuYCSFZjC7BHXo1Dg01oK+s9t6/YcV2D7aF6Ni14+OMC4vKbkTwpZCeAVbph
	 gQz8H6Zv0iO+Eq6IwVZ3bcAXVNOCfnDSDIv11aFDAQPWtlVrDdlkKmOYRQpjT6Cnu+PHX
	 4LUNR5Dlqu4Nrc4oP5+hlAaC8VEdNUebzupdJQfPAcfP8/9XQw/YjwoLkeJMj43bzHeAg
	 WarFmBUdudjIOIaK5+zP65+Z95WF3zexyQ2A6GcTRlRBtTfCYsWSwx172YjiEaJaWKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TLYmbZGi;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298E2606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TLYmbZGi
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-5248f2df372so804755fac.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254942; x=1798859742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=TLYmbZGiX/wiUDbXscf0txpDlMfsHbpF91tbTVz4ALCaPUCBOEFcz4K5PZIHuFK4Jz
         fPKJHFzCVJP9z5V2q6dMl4pLtTv+BH/83lPM4SMRUODZvpncGCXvgdTQnUF+F5f9p3KO
         IFhWpN2+ErLcBCYOi+XcLig7T6/h/8vcYtyKwNl2QzSwypMEbEB+O51Rm2Nfq+LzW/gI
         voqO0lMsb92wu5BjRFnCGC/UprDGvC4efZHPtS7nHnpZUcJYjLdBQkrABwGdkD5sEyDu
         QENHOIv8MdeuH3SLZAcCXTvC0Czcp3BhNZxisYeA+ByiowR8w0QAHWBp5mdKmgJ/oD75
         rhAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254942; x=1798859742;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=CsnpnFzlKaoLW4ZXpVxjvwSvIAiAVXNDyEZgAjVupWTKYSh3tZl4eo+4Lmws7Mjwnj
         xiWxWfH4udAplzryeO0FtLs6XCKdqdz3fILtjOScPwtAJVReNulY3CCPek+L2Us/qv1P
         JW+/bauT4hMxnoNrHwtsH0iJXSTgzS5pYyQ8s9TyV7bsI4o+driy0qM6kVQ9QVtL1tjS
         GsPJgMl9lrTI04HYsC2UB1N2726axVi3gSfGTz0KFFZgsNkSdR8E1A83uwwvBGYTQBH0
         HN2+tnMCDhIJFitiAbVzTwJLd2BRdPicI6li+6EMyc5MOmTYnrV4k3ELwm7Oud7M47Ef
         9FQg==
X-Gm-Message-State: AB4q+uEcUM/fs5LH8Lw17aMNjm4vqf3GsUmfZxDHckKA2SkcLEa78VAg
	pF8GCC5olICT3t/9QssexAkKlFoJStQ1tgd/ps0vFXz8JXph5P6fBlzMgu/0lwucuQrnFGjPCcn
	5wqK75Mw=
X-Gm-Gg: AZFdTZdn6MwOFP3PEBiAqJNmr9/wKD7izPK5vfLwFPGy3dH6o12yC4eAg+becT5TnXA
	QlDFi5PqsOuKvGD2BPfPMwYshTqtJPp6A/L9fW52iG+mhaS9vq6dyZKjx9QoLdg83Fwowb5MTVk
	aU/ymiaOzKWYk/xYEW8fMjF64/qOcVsKziJjac2jZxu/2tOR8KGSeKhwaIl4LhUrb2+VpKlkt2c
	9vmH1LBw4bqe0jIPhKpZxvVLYQFGs/iKo9Ev18F7XV0ZBdwN6Ss83fXDsqUTpMCFHyh0LuPkwOa
	14x2quGj4NhhCXJwU6HnJi7awOQimIcwiqdtdr5QPxJQcXMy6tVDB1wjRT0sJ0aPFHwqo9e6Dr0
	0gwWy/OSFijEil9hqvmgXpn1kWXszx/ayYEhIApt1a9c2MjWrN0/6cCsKol4/VO2Mk5g2lo56Du
	2SrrHWmgMdmHPNcGYDESO99chY/tdOjLn/Dzb6+AS93r30c5MIOVe+yRDYmDs3HbEUwKvaH/NKZ
	7wUJGXGhsUzE8C3JuomUk9hiBqQDqyt42iWnAGX1KHeAIwlLlq/TgNkGhYHn30hpJ5dLsLwdh7h
	+P3mqY3Pe8XkfV0+YZspiuIVBLMKZ58pJm7STsWN/Jjj2+zFHFB4+FIIwrpwzykf25rv9gf2hT4
	klvzxjoVnTksZG2LoDKN1T18U4Nwyne4FUsE1W2GYjgAH1BMVC7hBm9tYOg==
X-Received: by 2002:a05:6871:441a:b0:518:7dc7:fd42 with SMTP id 586e51a60fabf-51a787d87fcmr11383553fac.49.1798254942171;
        Fri, 25 Dec 2026 19:15:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 08/17] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:15:10 +0000
Message-ID: <20261226031519.3145372-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

