Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833826;
	b=kka0vZc6fq9v0fbor0cx0CU+jcQwl1rcSLNSZq2r4F7HUw2RMdVRC2di/K7ouk+LkDxC
	 pzRE9+89tFCF4abXtl2qXroAG5wIyFZUoBuaDkLUhGWc+iRveC3M7QfCj/c3w0+xAH7Wt
	 magROzdYAirD895JAHQCDSN8+8lUBf5JNPhgqMVQyUS3XWSkSPZ7nb0DWZpeghihI9QaI
	 YoAjF6FzKtIBF/yOQbJpzfi25EZISCpFVMC/Qa5JqpnkirDwgQ9kuc2pODEk7mduBT/bq
	 P0p02WazXZUnWPORC4ZdM6sRNgI/UtPqO81XZckVefsIp3U0Lx6yjmZVandoHyV2thA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
	b=eD2qS+6Wvb9E7SEHWS4fX7Bj5qBdjxnYEq6FsjFcr4pgdTHNXLhMfrdDccpNRBZ1rN1l
	 0yQoYLe1E97pX5NpmrnqJN4ilBkj7n7MqDCKWcvVT9hnT+FQXbTp2o6QDiP6kECSt8PVH
	 /qfB6kXO5mU4bXBdajp2YCcqeil58NwLkSxNmrCEqHTA7soYvqX9PCC9w1IXgZXPYzF9w
	 4vjiW8iEUvkwSsX/TGN6uyx/pW1z2mb+rW5DrgNkXHC0crJLvrwIQrwDaVGagDDnh/Cgs
	 phBjKIfFWJ/Rx6qGOS+N8MfYmqzInUJOEE3e8KvBHUZOcuAR48DIEtENvs9BS1K9RrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mjd4zNQ9;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0DE606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mjd4zNQ9
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71dfc4c7511so7413927eaf.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833825; x=1799438625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
        b=mjd4zNQ9yW0iAIq1OZ6x/+ocLJ2nh5ekx08WPmh6uyi2kuigQoUAlF3sKZg1EcGT5E
         5sJJZI0lJQCyBHqXJgW7Gp3s2kLCS8lutdQEpisRnZ6nrVIUk6cjQeoh6y35OMEbWJ+v
         98L1BuzScUp0JnCZsQSHvZfNnrTpUHx+ZcTsnEncju/Zc6KOaa7FHQzK9DtT4YC4KE7o
         C6C26e/gAMH9IfNDzaLfNgRWnpNqgsiA6n+O2QcNIlaqOHg4ch3sWa/KFn2O7iP2HWQD
         WsR3jorpgWUkXIaGt2jbUJjTonVnom6gYBtU6Dm0PmIHilsRnrIgPjuypzJGdxsY7cGd
         NwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833825; x=1799438625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdRZ0Dn2qNRajliI4HuBNmo3EeKfh5R6lGj4dM9wu60=;
        b=XrBRalVuqr4oC5HrGsF3Hgg6dcfXOnEwUgSNM7oww3vtGcAvO04Jy5gw8OyM9+/rpH
         VpxHRCyPtradNKstVqGqjsx+Qdw98B4/hLy1amDsvbtxp3GQPELQDM25i87ewqfE9p+7
         NRdWlbe/qhWvyth28ltHiQFfUWx1j+hyx98i6vFpu1wzGwEMdwVsDR2xEuYSR6twl9Xh
         2zTdHbu47YSZJFiNFha+FgIDBvYUZ1MPgFrlzF7SYmIcUa5Qhn5tw2QCDyALjDdN12e/
         Vc/GN8E54mAaq4UHPAr4D59y2omtHJCcFGhUp3R0lWYEK+hvvlLgAHheutW/daWF6Hkq
         in3w==
X-Gm-Message-State: AB4q+uFcbR0677qo7uqDeVU7WVK43lVyYPxeeyAmh1tbx2hQpSDlZDTZ
	b5KuNFM+UPGaNP4+DTr8kt+47DemoRrHC8/YwxFl+3+qYziDYRMvHVMw0CzXtUz40Ej+XsHNeVz
	2fExqEd0=
X-Gm-Gg: AZFdTZeF9S6UD/EI2rzU5JuhuowPLLip5sto2T9+awshfSpc1ldZ/A6FJfArHRXcvN9
	eAClUbASjKtgOuFhYBWEMPlNdNkzNXQT+lZJalp3dTN53ddV7CMvwqoCRhxj0XkOc8zhlq8TGcX
	Y4yS52f1h8KpNgJFysTqZkUJMoSqVl2bM4ZsYomi4PNBzjFXLPN/PZepZrAN4QGv8RIq8NZOtVk
	QV5Lm/etg2g6yW24Q4wD3p9R+CO3B6A5x3A8N2dureGKX+b5cULdv8587ES5tI62vFWiGfvVJMP
	KZcCDp0hCc8VoMyfhLHbaq6iusYXsQF3efk+3n9hae/Ze11sNpplJcPrchs9seIJqJqFNhbQ4dh
	ZG/uq+oLTpwivSnGAYmdBnQn7ClGld/mEhf123eO5lUfQIsQgRlS1qNwJkfyBMPxD9tHrU3xcaX
	TEvgYaTRe6Ky58yQEjeVHXpHYqyV+eK83nqzQXI1r7eZYCRC6sS/4YZAcNCMbSSNkSznQ4DUV74
	EaHdgaTOGyoAHDMD9URFxlzSrFrOGORjUwSsxSHTU9KzOV5Vj5a1M9zHw5AQSum37YNnoAg9KYk
	lYjb4EmNUR9fk840vFglB0XCAJ9aI6KWXoVw3hbO+rFmgQEvSFQXIDpPmCxazLBiI48O8KYwxDs
	MbH2SUS4gV6I3yaPWQzV9yLv4iCMmO9dtQ12rFYC6Vpy5UjInNV4Nr0RUmQ==
X-Received: by 2002:a05:6820:80c5:b0:74c:8ab0:fc8b with SMTP id 006d021491bc7-74c8ab0ff3emr12327805eaf.16.1798833824771;
        Fri, 01 Jan 2027 12:03:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/13] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:03:28 +0000
Message-ID: <20270101200340.2877106-2-axboe@kernel.dk>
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

Commit 94fccc794e9c9f14f4cb94902726f579bed336cc upstream.

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index a866cbb92620..b2b0e67f1aa2 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -546,6 +546,7 @@ enum {
 	REQ_F_HAS_METADATA_BIT,
 	REQ_F_IMPORT_BUFFER_BIT,
 	REQ_F_SQE_COPIED_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -639,6 +640,8 @@ enum {
 	REQ_F_IMPORT_BUFFER	= IO_REQ_FLAG(REQ_F_IMPORT_BUFFER_BIT),
 	/* ->sqe_copy() has been called, if necessary */
 	REQ_F_SQE_COPIED	= IO_REQ_FLAG(REQ_F_SQE_COPIED_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 090b9d52fcda..fc1585e4d6ef 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1928,6 +1928,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			req->flags |= REQ_F_NO_APOLL;
 		}
 		return -EAGAIN;
 	}
diff --git a/io_uring/poll.c b/io_uring/poll.c
index 2594c1f04e70..8be915a49f6a 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -740,7 +740,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

