Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833915;
	b=L4CNmaptxMNOw5fZuy9ursNd8T3XjMKV3jeaMC8WThqhbx2WSVkyJjM1rAfrS6DC1BjJ
	 W9sA3G11gltFFjzSULuvbCLVfTirm4rLo59xru6kUrApMRg/1VJ1YwcBs1bc6nC0DjTWE
	 FyARfvIl2+Py/umQzlohwEVx5p6XkJ1GSTU7WTVtXhcV6ZJXwGaTy8QEr13B5OO5jSFML
	 3lzDm7iLAJp4RQ3wt1gIoQktkxHWK2hkBAxepObyEgQvKXAJuZroPcWCfY3Py94l23htu
	 SnRPgKRCX8WWgp6ekkOPV/K6P6cvaSVI8IORk0jaS8b9QWm77epAAlxEPhJInIwsBgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
	b=Ygmlk4RQXeYueIf6gPm9hkg34CmER42XGe8Irc/tssdxZpUoko5HKVTEb398c6TVI1T2
	 UZVTR42qy4+E3I6ovQzLJZZVU1XhfC+RZgYJdry4bb7+AWJohNpgIAO78r4bsD7HXq+Al
	 XjzZyxAWcTRodZz7PrKX60mbsNn/NHXYMRm5J+oH6qPNhFkVvFrNh82y4UMjP3JLUfir+
	 VFpMVuTVNOJjSy4gWR3E9RFfzDgOYiZAP7z/AYOEiypda5+7liqAdcBXKnUJMnJt5xb0q
	 cvl1afEC+6rAlNtZdHxkQk6kG+v4HIBy3zK2sXnWj8fBsjYDIlDXC3c+JdZnE8kIacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OtJljpBn;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8649E606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8649E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OtJljpBn
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4ed6d69bdfaso5510143b6e.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833914; x=1799438714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
        b=OtJljpBn4fdDBqnHoeI5yQiOwFw4jv4FOjoQN0ctIVkK1mfgW3MM0JDHG5uyKNEhMz
         m76yeYewtxIUnGOVN1xX0AL3LFWFZUMROTS62pK0h+8bFvW74txQXx42ZbG4k288qvxS
         6HB9k3j0j2S+P+smb4tLGf0Wkkhe5C9uMD+9z/5lj6r/gcF2jP3P6XA82kZrc5vuiCBh
         rtmYNxbfoiWguMzNLPkKfz3AMR+FPrsUq1Wu2GGH3J8GC4G6znB+E5OfbGOedtqunmJb
         jLSlnRAHN7id6rSMyS/2OVJrpLq2aNtHKpBLJr56eDDkBZJiqvkBf36ACKhrCnLBq4th
         Syyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833914; x=1799438714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrSFXzLl6vcLnvSRIA7g4zPZF+LnrNNqbTDTMr28uec=;
        b=Z/oX2gV2zBmX2BL4iso7Z5xd3mOIU3Q+RZG95YQqIIxAyK/LsLzBMFlFmHbuZcTIte
         x7Fx4P0AKZpinjj0FXNje7irXTCpsTyFYf0ycxxsUyo2id7dxHPvKb8wHdugTUj5PYaJ
         NUMF8BAEos2q1w8nI77uvk+x44SOu5k55+SYnxSZgvllZe5gzhSfL4kHpZABV6mjCYtV
         cesyAtAWsZxKjAsEToUWa9qT28GeDyZhtkvTiNlnldBTClBJ8WFiI2dyhpqkjkLYy2tz
         gEJG6sj0aUNHVbKXPRPmGxp6cXdKpbigCBSVKpXseFAN+MeAwiqX4nccbY0vZ2Jguk7n
         KzTg==
X-Gm-Message-State: AB4q+uE4RtQNxzSdOjEM8sB05cjV66RfqG3/nP2i3GdVCkjkjKRrEBXt
	n3p5Tg0lhTii0jUFk2jBzIc2ByTlnxZFugql/MZJCSTVtvsQYyI0qeAU9ERhMCc4lLUXw+L7fsL
	re23+FcQ=
X-Gm-Gg: AZFdTZc181tpCpUrFpYiBaJEbPEl/Z0gqGSsVoQbVhgKujMefZsHlpIzXBPefppd04n
	3jX44mZK1N0dwt8MGOgDmRWoYMa/DqWFlvqexiA2k+MMd2H49e/dQEzFklD+d6alzDxxFJhtNaF
	Elcq0rjNUg+qtEvZNpDy8myQ1FGjGk7bevq5hgQEo+5D/U+i+7BXd0lHSXrSxd7tob0KpAsbC9v
	i/mslLChKWrK2OZY57AsrQQHvuMUN8vuTZz1IcAqDC7Cnolsa/qmE+vhwhAajqGY7lifQAZ4b/u
	622pxJq8qAY0gdjxiExpN+I2DhF3Bqwu7nI8MT2jw5LZbyHpmFh5zsKD6QGdEmx8MDXr9OOISUZ
	N9t+lcmVVqdBKgPsgbN1uM1a769jIrDGQmXb+U5jM/5FzL7c1WAIaIdXyJnIqlBDxFtFB8bPtct
	Bli7wfSZatO5MobiL7EuGBWriXxseMZxjHAJJ2XDqV45BIVTqgPiV9T8S3lwfTasZ9ZdndijFzP
	P6xBbZvclVZ29XnqI5zX0nYnbZ80PsRKlLYEAFIbw2QCMU7sTzfoRpgsArAC3uSX1O5V5vk6CCB
	reb1gTGg6Xn8C5lqXZjxzes40/1TTjZ+PBAV8TtonPrm32DaPUd0t//Gn0pAy2FAGM8OUBGWFeU
	P6OyMa/5boIDFOdaAl+VW7z0BJ139wJDyp1C8l6Zlhf368pDYJfzOmsFtc3PNCQl8iOz65gCC0S
	Jjzso=
X-Received: by 2002:a05:6808:3c47:b0:586:d51f:2ddb with SMTP id 5614622812f47-589a334e49cmr29007596b6e.42.1798833914675;
        Fri, 01 Jan 2027 12:05:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 15/21] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:04:40 +0000
Message-ID: <20270101200446.2885154-16-axboe@kernel.dk>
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
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index 829c95ccf714..1cf51577d226 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -241,6 +241,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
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
@@ -303,8 +316,12 @@ static int io_poll_check_events(struct io_kiocb *req, io_tw_token_t tw)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

