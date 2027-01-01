Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833893;
	b=JmZbZmPVD0xJI5WBf7rfZgADLCDbshHuyoAM6gFCsqWpJlKr/Fpa87hQd/gAWeZo/0j7
	 KcpG4xEfEvfitmxpuEHj97SKvrMptwA8+yUkA7e6pkEOKJzQk9dIveRS+BaJ6fhhAuxmZ
	 +NXvSXGwwy3xxbw9DyB3aCxBSC0PbJkCRH1aTEVO2gQUYGohtjjwdgp7ajbXPXbmMiu3j
	 vnWodGz5g3k9ZbwMutowL1woA8PZgIM1h+Od6FM5iCcpdFOxDXeb696sSSf8CTTsb1GRY
	 0CnYh915CmXj+ngXGekisezP7+3Caf6KpmHFP59fP8E8Bk994I8ltFEelKhJ5XAAvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
	b=3SbMgWivAfiNXS9cmhohsACvAjR9L154sO2XddJYCtZ0gowFBqqjdPfcx5Q/EPXPhWsg
	 zi7Uu6kQ8wN2nu+RNyzj1m9gXeFrJ4I38dTfQl9Ne4xi9emeSbfc/3MYyY6imrwMOwqGY
	 1TtbBM1aJhPu3bqFeEpRzU4kQ4CoiGw8wsaK8EeOkWbHMbosQnJCOpY+5rCduq8eOZr0D
	 CeCDI/y72hKsloyJCkdCdK9cilTABf++OA2fiMh5XoVULoqnhdy/2chdzM1nHw5wGRSrz
	 HNoqdtrzHv5p46CoTav7kzhAsFbhU9iFDxmszNTBsV/EhOT6/ftd2BOMG81GM3drf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BAfCsu8s;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8BE606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BAfCsu8s
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-52573bfc96aso5374855fac.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833892; x=1799438692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
        b=BAfCsu8sptkzBhTNZ6KVIAaGFyCPGKlQjlfzkseftD5S7I+n917JxDtd9Dqy+5lNs0
         uYUlMiXE90qFVZIkai4JSp6oxzf0jkBvkQXp237z9C2gINnIkTQhJWtWQEoH7RYk1s5v
         LzL3aENkpX235FmAMOOkO0UBqisFl7rzMY0DCoLutxr+PXioTdt+/ttYDkyHOSM3yzXb
         NyCL9vfR2cfFcGIz2tbzp6RPdvkIKCg/UOqSTqtrk3xuB1eVOWjCxuBtKQwbodhLWYon
         xucK12oWb4pehpg2UrdRV7iUhN78Th82U+GHOcssRnMbLwt70Mbz/qifuQuljs92XCAK
         Ab8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833892; x=1799438692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKt5oFH4uWiqVQnrBuSMKUWeUWABqlMi5R+IDfCwqek=;
        b=z7kQGtlzKB3bcAoPRr9fYPHtVtu4J/f6AMhi9i0hqDM8bMCZ5H8hUhGU6Pu3DZT8Fv
         Dh6T1RnBbscPMLVlS8PJN89OF2AO8Ayxmn0SAZXvS6XyVDXXKPGb0ZLvCL9G478akqso
         j2asNmsEJNDZwW+0LY6IamVJ3mFFLzrTXwjqkNx6cqb5+BZOL//3az84m7iiJJrH7dWV
         9MKmBIS1XW3qsYqZ9KjG+buBFyXYHcB81Ta7qgDQfZnHenbDGnmsmB+ZezCT2ff9EV26
         00Ro6TG1SV4Du2kaHT8bQ2TPBVLCkhKCOZvw/6LpZXsTLpkelAIM5FzrfGFo9GOtvR9o
         Ezfg==
X-Gm-Message-State: AB4q+uHO9Cwu8SADQTmavAJPAypbUUv/vvphZf5JdalO+L0ijuKMgnVk
	Gyi3ljs0F1ALSOM+/DnaVaIdHzlXWnjb47vsAKEuDJkxpHHlECROV9ZAdcUkvpNwiJDluQcdFNc
	clIYB9IY=
X-Gm-Gg: AZFdTZfTH/BMVb6buZcqn6DBHiIL4S9Sob1bGye6gJ+hry/4HWfEoMLHx0ujeBQ3cJx
	116XEMAv+7kAiufPbuI2sG54sllBMk+7MoIMHF8zR4zuzdAIr+2EaVFND8VfS/PgZysBOJTv7I/
	H89aq5oIW5Alk0OukMClzKTl5A8W9eT3G+mF6j19FVQ4ti6g73bxOqEvcOaj4+xlt6syu+7N1Vj
	i+/iu+TM7HyYUY8r/SgVXd4qcXq3ua78ESPn6bxhRGLPBcfkk1QK736sGwcE1wsUsPFR0W9LGrd
	CcTmT0S8Wp7qlzDmrluJbjNqlSmgf3Wo3qc087BWLd5+vld65a2SzQxRCAHDs1gt6SWf6t6lvhl
	v6TT/mWFV9YCXRaBTdlVNBwftQK8wU43NqwEnOWwZSfsFdgzwdpxP4HZR6l5tcAiSJeQks67hcQ
	fTnRs+xHWxsQlXmo39iBVAYLAeyqnOUvXKkOea7rx2KA6sFbgb4qm21lDg83tNibVsmy5ZDDCpF
	hTyHlHflnxz5+mUo/y2MztOQHAmzvAWKoLE4jpP/o0gTVuWTgvJ3VRbyVkEL/TnsRR57DdvqMUU
	AUZKO2w1bMi1qz3NlCk0o15aURgT4nT8PfSjMUF5NTxOJ2JS0d4RoENFLxUJyt3ie9oRNJO1cKi
	3Glt0adhYzRIu9zIXad/xxHANtoQVsg73Dnjm88wiM8HWyOYPvDIUFBRa4A==
X-Received: by 2002:a05:6808:c12e:b0:564:57c3:2b28 with SMTP id 5614622812f47-589a271ceb9mr19152854b6e.8.1798833891956;
        Fri, 01 Jan 2027 12:04:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 02/21] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:04:27 +0000
Message-ID: <20270101200446.2885154-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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
[axboe: 7.4 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 0c5ae489eb0f..07a06484dfa5 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -625,6 +625,7 @@ enum {
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
 	REQ_F_DMABUF_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -722,6 +723,8 @@ enum {
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
 	/* there is a dma map attached to request that needs to be dropped */
 	REQ_F_DMABUF		= IO_REQ_FLAG(REQ_F_DMABUF_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 0eecfcc57341..cb1b7fa39127 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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
index 67bf39575238..84a103e8dada 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -741,7 +741,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {
-- 
2.55.0

