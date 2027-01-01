Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833812;
	b=0bs9vq79E+GfUioQ7zvC70McYHn1R0yxqWlEVPRbUYaYmrre2b552Nz8T8skdEXBftCo
	 u5vZE5Q6d+TKcZPmFIFe++8B7BiN3JWf6EpaE/4ZVpZFi/aiRzPoe2tWquBafrzH7K/gv
	 uNZrZyIZdyyw2MdhiwvUQN/LI4f9xrUM2ZgxOgC6XwUPwpVApNCYwCL88qh415BS3vdkE
	 Tk7UYVCvu2gqo0Kdao/rzCqROy0z6o1aRDK2YXx0g7y5IE9gLMq68lxbRUGRYIvN1itVH
	 nlP2etYoikuqEm+IfjwSFcD+xOUvuuyfxgzyH7SyVehgQ3BSFnkE4DGT3L/H9uIlC+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
	b=YUVsnYHNZ9SlFwMliaA7DzYIBdOPPIxZ5aSjlkhWnfmsTOFWHkagnyFZp2qRoXBowu0V
	 bv7vq77zOBZ2JG8M7CWGeHKZELKLZJCv8qRPvUjzj99brNNnVlgkfA1yweajSevMQdAUY
	 kNkHzd1V+QDEQOn3g4JNC+TwrZ2WjBG1XaIsvok35E2L3D+ACgUMq6GSgkvU13rClug8J
	 UjSSmOe8RN/SrAzArsUsIgZGRZH9BA5djUwBBHwSPcNGAnBuX64pTcYg1qdD2h/+eV8m7
	 honYyKEzZvU/6r4FRmBGmKy9WR2X2erD1wdr2y8EL3mI9DUdk9uU/Q4R0G8DOKE2A9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cGaGcBl5;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2785F606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2785F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cGaGcBl5
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so5376590b6e.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833810; x=1799438610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
        b=cGaGcBl5+bX9+bcHuk5o7DTqnIHZn40+zzfNxUjWAMyXHHq37A8owdZbuISvuAatVL
         QzuuQBStF63qePYWMC5xVvMVUxQsnkG38qA+/h9MuT5kMDtj1ycRj1t7VJfkwsD1lz3V
         65QBfkYnGEW6QylL+/9u1Y1EihtLYHzaRMjD2Z6CPgdaiV8kJigWwBa58xo1SAKbG3AL
         AtobNMgYLOFZRHjIAY9Fv62tkudAy6lDp3L/OORljyl0UZ2jmPsqCUK2zwUTvg44FYjc
         6Hanbm50Pj/FCIHyK8oMXlCWfYaByLKihhABgV1+7Zt81BKl8zXqKz/IYhK9cJITTfCW
         hDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833810; x=1799438610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
        b=Nx7SimXzjPb9attlfgZIETWO+cIe1tCggjAyU5OAXpwUB6MhSStZQMxqqXiofhtvVc
         B4mcG4J/I5CaMdjyYBYT/8EvdVAQY4fuz6znObvijMmftluAi8xlwNCmwIGAXCM4Aljj
         Hz8O6LRtd4dNacHnpbzN9Rd35iaSLxjkECbOhGn3vip5iPqBTv0kfk2LA/MU6s2GBeNd
         FA6/XXPQrCkLzVjQWMvJmoeARnk2sTaic7WjwKqKTr6pth7LBWmdDpbEtXYJQBMyaJY5
         t16cAEnrHdAkaGCqpSWvFU4qaZdUxb8KVeX4l9MZnuegHChSEOGhltrSO7ij6DsfMO9/
         csKA==
X-Gm-Message-State: AB4q+uE391Vyy+wHZULYJ3LCg5Bdb4BgRV+sKgU2MZJ3Zc6o182eiRds
	ATAATPMGYMS3/9ZAtaW9qss2V9MvS3fYbFlBelOOpArehry+LP7YKv+TflOgvX0fn96XrnmeYc/
	skF1LmmE=
X-Gm-Gg: AZFdTZdG2YFRsToEPZ1+gQG/naW9u6Ag6gArVPImbX6OIMna2cbDMwWehd0czdAgiwq
	/aFxY/J+Ls4pNS5Ojpc3z8enuZxP9QZRCsFkmo+2raMfFhoFpqHaK9rIe1IuIoBQcDSyI8LsnhQ
	KLL8eeK8uds76yblxYB7FlX9tfPn8r8YqbJYGnw27K+pVVl6nMza13G9lyb5IFdUa8Q6wQsBt2L
	6bgYREsFI/99wpP9W972Jk95nZTryBfsJEt2g6vCW+6pfMJd4OCRskKNGHWO5Wcomx2ifDndwE2
	ZIAC+hKQtsH1cCQEl7Me8MDMI58csJfxlwecmqy/7RaAkVDTYUelvCFEUBTadTIlRBZzI7xstXj
	kz9fJMdQyty+R0wvDnLlUxYvSg5jZQpTDLDxH71W2NEiv11U2Oi399GOLZPfe/Zgp9dKkd2MIU/
	ocNzUKID31bYWPHgUEGC6YJuvH3f6hqFjrZc02PQJyjrVHwZgKW8NLUwLhQMD0QnUN7r89Pzu2O
	AULvHUM+zm+O9ISOiHOYyfAX0sdK9kuDKg5Y22Vdmbiz4G2za5jWozhHrsYwBXY3AmjaiJbE6s9
	5Ufhpm9JnicSnJNFCoPQOjZ8XsNBiIU3S2a1qpP4w0GCLr9HGH5TTiutU/WLXl10hbmqCqnzzb/
	keBVAZ4ZbMOjCUPxvR9w5jAMB5cvcVOP4RPQ+noltJsCwQVoBLxDdSBNBfg==
X-Received: by 2002:a05:6808:238c:b0:59a:dd5:e815 with SMTP id 5614622812f47-59a0dd5eaa2mr4032330b6e.31.1798833810206;
        Fri, 01 Jan 2027 12:03:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 05/10] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:03:13 +0000
Message-ID: <20270101200318.2874063-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index eee71634d590..e2d1aa61b371 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -264,6 +264,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -324,8 +337,12 @@ static int io_poll_check_events(struct io_kiocb *req, struct io_tw_state *ts)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

