Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257972;
	b=BEfOxfk4QTo8EyvcqXPE32MRiN/rCndwYXBOkNBgMvKIiA8bsNuL/lCpIboXaWMpr2f+
	 zwxRy5HC3cBzO/POdslXCWhIpvrf8WxefwIv62XHxW3P/OJunwkcR0KgXo3nZBjMm7zAG
	 2jKC2hY1wzV8gism2pwb5e5D7Qt9VvtWYMT9SX6tCRkTefiexeS9adzrVE/3WpllrnFRP
	 jkSVz/yWnrhpv8f2CF7SB7N1HNYCcZ5dFn/IMXbC/KS0MB3z793Xzoga4znd84fnV5Oyf
	 zSGHWiU0TqMa5NuPqANbQIcHSv0JY+RAK72UVQmwd5ZF2kJyH7lMLw7zPyFae1yrMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
	b=dX1I+VW4xR2o12G9gjPGIQAyZbuR44dJ8Llsgx/DuIW2PBcV00r18pMbeF+N0Q29BRgq
	 WwCnemNdzdfyIRAXDVo6bjKUx4/Vbb5XF0c+BqE1f7G+VSNamzfAzOyKKNjXXO+3gZvtQ
	 jRZHCqrEWQJNU5CcCXxn4CqFp2K83a7US30GH+1mWX099PMV55aki5+QIpOACPEOotU5o
	 sHVsBf5+ruDand3LGD8jk9yYHtERSH0XbrTsa5Zr2d6sAGI55F862EHFDEFsNZby8xhXY
	 CUITYoaSIm+4ZF1E8yvhgaFr45jn9BQrm00E478Oj3F/X2T0v9BhDh/tlRL8yflUv0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA605606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 00:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA605606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xtv73wyQ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-717080a2d50so12444042eaf.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 16:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257971; x=1796862771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=xtv73wyQfR/YV7TvDYYLaPQgIXawMTZ8Fz9w/EkbeSL2jkUtG+DcGp8UEbGI8ozZLC
         vdIKWvOVUzUC/wdvUJiRQg6b4DxW13uUCHPhh7oiZRWpIbwxVXXZHbKjS1Y8WJUAleCM
         ZUDDAnUeLvn48WKlDdDhLtHVXnonqYzAvYjAfgfXl7rLMLXOFc0BfL+IZbc3X/duU62/
         Get7NUlCsxTD9hcIxzyom0sHStfmc+6ogBzoItfBgXnEy+IiSnwex44IMi5AtF6p1lPa
         pELf5mqc5s6qDw4E/xGpLKIw5MDF/gG4X337yjkkB0N4y07xe+GDkhS7XLEiDwvyYofA
         9m3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257971; x=1796862771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykeiNOqGL9xrLdsCwsc1NWHvDjvi5MATPT2xc96eWJ0=;
        b=2y8BQUXl0E6TAht92gEkvylrV9M2TbiNpr873/j2zou6ADgk03atF9E5QEZQ35gHrB
         ixjj/7gG1aqsAzE8PX0Cif9oe/FedKsQR8H7vwLlOF1LDFXv9usmdQvxjGKYgZuqOJ9q
         EURu8+HcSYRLCnJpBBclO675BxCmRRcyHrpHsjDzozObrjrEvqKVHLODx7jn0e5ykv7r
         YvzKoKvbHMTvPIRqgvXVX4LUBDpr5Ug8mfN8OO9m81mu80N3OiRWcLVF2Djqv88xr2RN
         2QazBdMWAeky+t4NVlDvVyRTV5gaNW064FGxSrVwxeE66fb+uMOp7ydVEQJk22Zm+Jyc
         w9OQ==
X-Forwarded-Encrypted: i=1; AL+hErFifCDKT7pqtwexzNMv8W2vJPF3My8mhzOANv1XyfQYPolo7YFPW1zM82VO4L+vBbwdYVr3KnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9G2IpkxSx5YFLcOoKlbWL76uQRw7PeC2cESpgD2Ljks0HsyPZB
	bvhrqOlXb9anbURfAEs7pA/Wyw960l04VX9DGZEAX4cW46p8m8MVsfcE
X-Gm-Gg: AZFdTZf/dUkAY/1TuMWAzOxuhyTRjHrLmpI4Sk+ZedjkxIRUruIUnuoAkk3xOKMOlLn
	LsBGeoM644TXyiksZqVwUxH57n+3zDrOKws+hKhjgY3F0KDM38jZrc6GS2pfjcKqshUXfMi/3UN
	rr25fTliJWOCaDd66QK0ldWmDbx/UWEM63AQJy2nBFJ1DnODkwFQfXwqBud9HmyA5VszINOw7X3
	2K57a5JnMaEVI+nc1THsQdy/8FPej++5c/3nUp1FpqPir3JJao/O2m1HV+/NlblGVDpYHjDeivs
	vfYzvOGNXSHd4WH7ulQRrT2bu0RadrMaVmIR835d0NeyZF77GkGSZk2wAwty0Xu2zItkRagnhzX
	v0rjBV+oySatA/D7wtMIDrbwTVSHobLBaxcNqVgqUOXuI3b1WvAXPnpqV2HeHHOEPTtoFGeIcKD
	Kzm4/iX5OC8MmGX6wt8BBCL+1qjj0hBv51mirvsiroJDDY9jidTkwy6ZutpcXj8k7O3mMmGCwGE
	64w8h/i1N6MRT4kEL6CEXiXXnuobCTgLN2cLA6As6HpGHRY/xAzJx8kt2gQkoUcEL+0wlnh4QGD
	pXdLrKIF8JDTaSi5RUQ2pGG/95aBJVhx59e/xJ6pG08bBUrbS5djHSlbbowOSEee9ojDtmtnaUm
	q/7d0cx5ffFav450hYFvZBBeEtmht0pbpEXTvY/3tnVl/2lrWtY/kcnLabQ==
X-Received: by 2002:a05:6820:2209:b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71bbfbfd7dcmr11251563eaf.59.1796257970746;
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm32213309a34.22.2026.12.02.16.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:32:50 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/5] ublk: fail READ/WRITE if the result from the server is invalid
Date: Wed,  2 Dec 2026 18:32:31 -0600
Message-ID: <20261203003236.1514775-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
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

__ublk_complete_rq() passes io->res from the server straight to
blk_update_request(). If it isn't a multiple of the logical block size,
the data moves by io->res bytes but the start sector by io->res >> 9,
so the requeued rest is read or written at the wrong place.

Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
logical block size or is larger than the request, as is already done
for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
can't be requeued forever once a short WRITE is completed by io->res
again.

The byte count of a READ's data that is copied only in part from the
server's buffer has the same problem. Fail the READ if that count isn't
a multiple of the logical block size.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
---
 drivers/block/ublk_drv.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714fd..10dd20e7a3de 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1488,6 +1488,23 @@ static inline bool ublk_need_unmap_req(const struct request *req)
 	       (req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_DRV_IN);
 }
 
+static inline bool ublk_req_is_rw(const struct request *req)
+{
+	return req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE;
+}
+
+/*
+ * A short READ or WRITE is completed by @bytes and its rest is requeued.
+ * @bytes has to be whole logical blocks, so that the rest starts at the
+ * right sector, and not zero, or the request is requeued forever.
+ */
+static inline bool ublk_short_rw_valid(const struct request *req,
+				       unsigned int bytes)
+{
+	return bytes && bytes < blk_rq_bytes(req) &&
+		IS_ALIGNED(bytes, queue_logical_block_size(req->q));
+}
+
 static unsigned int ublk_map_io(const struct request *req,
 				const struct ublk_io *io)
 {
@@ -1577,15 +1594,21 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	blk_status_t res = BLK_STS_OK;
 	bool requeue;
 
-	/* failed read IO if nothing is read */
-	if (!io->res && req_op(req) == REQ_OP_READ)
-		io->res = -EIO;
-
 	if (io->res < 0) {
 		res = errno_to_blk_status(io->res);
 		goto exit;
 	}
 
+	/*
+	 * The result of READ and WRITE is the number of bytes done. Fail an
+	 * invalid one: more than the request, not aligned, or nothing done.
+	 */
+	if (unlikely(io->res != blk_rq_bytes(req)) && ublk_req_is_rw(req) &&
+	    !ublk_short_rw_valid(req, io->res)) {
+		res = BLK_STS_IOERR;
+		goto exit;
+	}
+
 	/* shmem zero copy: no data to unmap, pages already shared */
 	if (!need_map || !ublk_need_unmap_req(req) ||
 	    ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
@@ -1600,7 +1623,7 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * Re-read simply for this unlikely case.
 	 */
 	if (unlikely(unmapped_bytes < io->res)) {
-		if (unlikely(!unmapped_bytes)) {
+		if (!ublk_short_rw_valid(req, unmapped_bytes)) {
 			res = BLK_STS_IOERR;
 			goto exit;
 		}
-- 
2.56.1

