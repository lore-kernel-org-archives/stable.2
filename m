Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833843;
	b=d4nx7zVG7CdtQpcF6jFEX9QMFoJLX8CPQ9AFVf9oaCVxfX3s1/YeK1o7qApOgj2UR43T
	 Tdzvc6g0w9+sepZ3Ys17dR7KFhSdfpxLrlMfOFrXKe/sZ3vhNMnGnOgkKZ14HuN5za54F
	 Pioho3mnyHm/HJi2e7DXbNSJ1KHM40O61w6E652YKmv38KxEcAxgQrTfSE/auuAv1oN0X
	 ztGTFgbQ9BZ8vApsp5oCA8cZYWHMtDkPkN1iF9a6wxcPt/Nyzn+pZ3PsPzQuuWf4L/0gt
	 teJNWVgXWW5gsjf6QR1VO2b0as7OaCEJ4GQqu4faoWbe5zyvzVqylH9ATdXUQJY1Vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
	b=xVj9ZoGcObBMRFEePZcRX5UI4dx//+8xmnlVgZPg9CBzMO8NnBTfoKNgBGMeaQ6hDNMN
	 bP7dYG3nvIwwcAHKVHVhN2u0riXCBAJRao57VkV1zuEiBSjVEa7FsWMmI7xCSpeWjVFLs
	 bhV8wYx0EnQ5bqVMjf8TXLfTZ5wUNMvAEdls3IGzPAF5hvkPLbxcv0OVyFTaAyV+CRTDA
	 qBawBr88gbfgdSq22yFcsabeBqmNFNI5M3GxLDfsDh/KOiQY5/He4cVJafrDDIiQTVx6P
	 2mmYsNuQWQsuxZvag0ykMTvUPO9Fh1rDETE5Q/S1yRsrE6DPqaIQzjNRj2aP3JGaVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drpJ6aPE;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C2A606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drpJ6aPE
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-716b58a4365so4765747eaf.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833842; x=1799438642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
        b=drpJ6aPEhcavoRMcWWldiLWZTdO5+UnSGp8W9HrUYLrKHIZ8cpSsS4At9jIh5HmsU0
         gXOwnvmOAjxMopeKyc/Z/IuAH5jC4yLZjbsuvukKbCQKioP0shY3kq8fcXrKi0tfbxH1
         xKyXXmPKy/HK6Bi18TxiXL9Th828PniEcIH6u31jU/4jpNvD5LcHz8QqO6CxIrsWzVMh
         YSvl7sBD5OV07hVwwt4JckSfwGLDby9qrtKGnRiYY79sseC6uKXjlGVpK/9CUY0zlA0q
         KieiFmOLIkiLsgzzkq57gqBZc7djAACIOJvN/c/2/xeDKRxTPWS/YFmNKEw01FrNlntP
         iz/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833842; x=1799438642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FC1sFOMdh07yscXF5HghOAhj5I+YszkhsWO5E9Lx8Yk=;
        b=xXsh9xnW7bqlBrFzaf8F7ZRMR58wxP8oIKl8GxdXnBAinrv8lL5AGgM9iQpSsCOgmV
         pdM26LJ59ONnLCeUZlkkhUyVP8khmSwO9jzvnwHAKO6gbq9PLZ0Qj837Qzu0o9O5jdw1
         c0MpR+AnlWWYF8ayY6hLWGgm2Z4MXC9Dm+fRW3ptKVakuLgwm5E/HyYAzeVcSQo7MbVc
         WRx18NazaQ/iQPAtX4yP5RXNnSzZ+7R3Bqu6/1E2BvBXkzqAqYivpG5qQ30c1z5iXzGB
         JK3XvCx7lpXJk0VQA0w93fX2gYrx2vygIyawIjz3ja06cbZNgTpj+stwXmSgA+pvEM2G
         CmNA==
X-Gm-Message-State: AB4q+uHEm+wTreVrg/t4eO0yoQjV3Zy8KcvZcYa97fASa/dxSrzwWRPa
	ngrftclgKFQc1iITAdocGogQJ9/oZSUY/cEon8lYYF6kEoCAH8DRqwi9W8ZZQ8ToJ/OUWqetzqo
	LawF7bw4=
X-Gm-Gg: AZFdTZeRVC1P5cmfyVHeLzB2xoS247S6oQH2/OpYTjgQJ06XKhgHyFN2VFG7SCS6Non
	vl+Qa450xdkgzaH81xbSmP88ORsyml2YSiqoE8gl/i1nUgx6mGnKQCqZ6NxamoyX9SPDxQmcZT0
	O4BeXgIF/NBxlNsmBKAozJajt3Qno+y9pnF6cJT0mP52agBmtq7yQ8XaBZFIrjQmaKgyx62RvyL
	WDEvhw7cyTzKHArSeyeV9Hw8DrMykg9rTHaOI1Tlgf7zNAdczmx5ArlKhKnxIdmM3Vdzly9pMFj
	qgY2o3qh7tknHnjxGHTcGBjtYwyPXUE46M8pgrewL1Z8DphzcGyPq9Gnk9MQEGlvz9sno5oF4rB
	R5IApJeppq1UVChudjcU7kKW51ZLY2xCKO3PDJxUs1PF2IKzwWSG6E6B2EgsZW/TsvtIaJJDOuz
	w57wCw3adN6CVhBEHPaPr1Yi/fDJFY4lrmuo1WqRf8vtNon4joOxDF05CM5xgYql818dw+jdk1d
	1ux9aYa3wo24SN5iBtGQWxgC7/mGaLTR1WtepyjCY6OoNiFt9XtV5UxzkMAXMuCjz5QIOtu8pN2
	ZlGy0g9GEVjzSfHhyGAgK4iZZhGDp+JBUb4bHVOJ+lLD5EFlOlG7/4wtdaApV5ZkrQyZtPQBFyx
	FP6W7aWzIDL4pkwTaonP0jb3EOH3NCpNWGgShnpXXC92LrpLdQvNfzQQJqA==
X-Received: by 2002:a05:6820:2a3:b0:71b:c097:e22a with SMTP id 006d021491bc7-73ac997e6b1mr19735688eaf.87.1798833842452;
        Fri, 01 Jan 2027 12:04:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 10/13] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:03:37 +0000
Message-ID: <20270101200340.2877106-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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
---
 io_uring/io_uring.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 885452c9c695..be59c956a089 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2095,6 +2095,18 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block, or may only arm poll for a
+	 * multishot request and never get to __io_issue_sqe(). Start a
+	 * linked timeout before either.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	/*
 	 * If DEFER_TASKRUN is set, it's only allowed to post CQEs from the
 	 * submitter task context. Final request completions are handed to the
-- 
2.55.0

