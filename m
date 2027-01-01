Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833793;
	b=VnJGAyjMbK2xfRzNNTgzdDvrBbTCO6ciiI7atCuqDljPp5RanGXIo2gRBOfCeITxEKpY
	 Cx9fT5QO7yut5rAv61O4ZjQTmfJ+dZH1U+zVIqENcqQ2s2B28eY/fTPoLQcGTFBgxQ/8s
	 +6MYNnMFVqNHDnuByPG0KlVUFfzpTFGb7+VRGOGIrPIa4LNd/ruBKvsvfPQ62iTBOAeN9
	 HBjtSLAs/UNABcwX+xqMXrIrAa1sSTFx+UMwBHDZidfK2DONH28Vvp8xYN0cYqfW8wx9A
	 w1XPwJe5Y6VV7LRN0NBlyV/obrsiYJTzQHes2PMbhjnI/GOw/EwnUqM9cdLJZGBEL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
	b=sKApY2y6XasNG9vn0HuFiPDI+PgYHBW2HcPTblAeW+FlaZm5Rhuxm0q5WaoyrvdwSxuM
	 sMsj/RVdjuLqRu+FxoNZqEVte3pCCFUq+nCkXHFPuEmw4tcc/uM0GZi7tojZ0N3E+Ym+v
	 CtXlVzMO3yMwnrJNbiBc5qSTVCUP/Z6nL1b7nQMP8+EFQJatuS0shW8fBA7Gew16myVed
	 SL9Vs+CybtL9jhDEuv5u8jOUgcSq1/GBbsd/03NCiyPPCilpbcaVYkwtkpxQnteZFmEGI
	 pl54+QIwEm2slEFjSoDWcQElz/kFYNjeg/o+HEZlfgDplCR9igAiYCluMc054RUEOdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=euvp6eIs;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECA5606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=euvp6eIs
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-720bbdbdbd2so2512821eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833792; x=1799438592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
        b=euvp6eIsQUALa/cjvVpcGcZNM7P7bNBS+1HbOxhIO3mVzrpIBLAqD8vfPlEWVV5AWa
         NiOCiwEPnaQxHeJfTFZaRjtF/cQHILkWBTSKD8MHoU85izkcclg6GzNJCQccqGvq36aJ
         RP6tTTOtTBn2UmAnIEOUJkkfrKGoWzBjb59CLGoWYJybArHdpki5E8z3NNKs/JvcvWyq
         0ergx3hutNlkx7QQZftIL6BWD5lfC8arTQhBVvUwwiqxQpZG8ve7686H/CLtZa4L0w8O
         BYdFaQq7X24w6FRJod01gZZu2X41MisEsK5dVPAWqFT0wIcng2r1Ys5fOL1cZ0S12dpk
         8/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833792; x=1799438592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MjEkKAGVa86aLRotMCWTf9sn2+P0W0pNNxa/ej2OC0E=;
        b=QmiysfE1WBrIggZ7WjOtRG8STKLEy7or9fBdq8pt6xJLGPTNOKmyxuP/Cq5rMzPhyt
         Qu2tPRA/RJqVeZjrW4293Up9KhRkCAnk4CRmmV0Wy+nmoBxPfOnwhzqJtCBtXlTVaClH
         SNfkIhFFbS+wrjUZxoi/SobM9fE8PnMiwb5CqHJbXrYXWEbpAgQ6ed4srwHLJnMb0KDg
         GEijQYej08e30ZJXEJs2vsj4c4RBUrDgEtHvMXFXsppAyQW8ssOfYsc1Tt26xa+k0PXb
         vVb3rFOOAXzxpBwWdedq+nL5YnpIL78MkYcCFHFFHeIKooiHYIIzrZALUPTz9A3nri8f
         cfWw==
X-Gm-Message-State: AB4q+uFsSzCWQhySUP9iiu7L5YoYdVD+Dj+EDCcDwxPMuP1UiKhP/C0b
	jgavj/Q3DoherXLEKdeeQP/aF5jQA/g1lWxEtFdmzZFLLsg+kLRNdYR5Mkg/LGrdfy7UO8W/fhG
	hLoMAcUc=
X-Gm-Gg: AZFdTZcQvX0DaYn2pg5H7bn55Q/g5xTROyF17xi60ZSei6zT/W39UqT0R5bzqBr8zd5
	uoxImVG/iH03iW26FYQVjVJoQ/EC6qWgn6/OFGjKgxkH2lub06QrvzteLb6JHhHFh7WS6HJ7P0Z
	oT6ERyV/CL/PBhWol/Nd9SKoibqM6dkSAeRitMA1vUdH048vtSEuiDrziwuHTAQTARI/LRdIiin
	fFLLb7s4CvZjexOLiuUwIo7KH6bz/R1sAgjgsEgaMtfdIEsynxlQ0Vnv58o+n5j5SqlpUq3DjJN
	FVMjTzXue+p2kc+0hWlsFXL5wWXNt/PQMXOjc09CBtinBopm0zUhMv4BDu9Xk0uXXvpIOY+BmnP
	T8Vn94q/qHiwW/PnsPwz47323f+tja4jl35eX0Vb0Lwgs871GrtvCx5WCF1nPaxqeMrwoL8E6mS
	Y1RDvbGUF01robezwhcX2aRjH/wipFvJCdVEs4lPUEuOhD0/EevSlc3+RnY1/Mt4wWord2Gzp24
	a2ajGjKjvukd5sMWIZ8kJzL85TM2cuByZulSKn7HmEInlgIrfkPqbq/yLduq79YDN5FSI8KWHoT
	+n5W7e9BCaKKy+ypFOt6MAu2p+BvkZ+KJbDYbmAms4yoegxRtddFclwy5RoigAUo115n94m1pjS
	Cn0d9cAMiYSURfVvQ/tMajhPIeNxZ2qTD/WSZCwmZr+9t5xaUQr/jW4GFRg==
X-Received: by 2002:a05:6820:150d:b0:763:f4a8:94d3 with SMTP id 006d021491bc7-763f4a896dcmr3141378eaf.18.1798833792142;
        Fri, 01 Jan 2027 12:03:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 07/10] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:02:54 +0000
Message-ID: <20270101200257.2871077-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 doesn't have __io_issue_sqe(), nor the multishot check in
io_wq_submit_work() that only arms poll. Adjust the comment to match]
---
 io_uring/io_uring.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c887689bc2d5..255f3204f019 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2030,6 +2030,17 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block. Start a linked timeout before
+	 * it.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	if (req->flags & REQ_F_FORCE_ASYNC) {
 		bool opcode_poll = def->pollin || def->pollout;
 
-- 
2.55.0

