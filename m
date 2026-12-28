Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466081;
	b=NFbT1ao0pRHFUd83FzGPHMUAAY5TrDEwgWdaKKlMMx30PJwTPBKi2hPTyROG8tuzdZwS
	 RaclvI5J54Iafw3sBi3ivQB1bp35hMb7hm7oTp9AVDOQXDSSFYztGTa07owhaCCgvF2id
	 evXv1li4U0OqFxaLMRekBluY5aaj+DwMFKyXe3BCRhp4uCfSSBLq+xQzgir2P/yiM/Z7w
	 CDtUMYsKfNdoqjpZgb5wO31iXvXE7LfXWl+yFtGjpFOTS3k7AnWgBeFdM/KXe7wDMu5QZ
	 aSv4AWPxrq9+u2Xa/p5UmWx1xe4/YgQCoPSNxgEyAXeSOdOCwGiHYKsbGLbBF/382jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
	b=av7NiCk3NAJZyJ/M5Q9C0Z8e5p+oPu/aPFLJhhcEkOrJCNxc1sfGHDjl+xlQREvWTeBN
	 gq7dYxiMlE6u2FSWaImr95VHti2fFHQ1Yn32G5dR0JrT0Yb6FaQLY0FoJHjoX+X8DIAFi
	 OWcvHA3nFc0EcmQtEhxikzEJNs9e3XJ3Vr2OWbNPzb6LSSd9YCGDBPeRZORVJ/vhA0xmm
	 5RfyH3UHMpncIExcoTrmxlmKwHy7UdC4hkMIdL5u1NS44c8O5xV/rvnUU8kmIUOcgEFPa
	 vgGvEsAH+68A2/fyKykYeuX3La/0mHhrMoS3RJVxzYdf9JHL3YxxT99uoB6lt3GUCMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJh+bN5w;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93583606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93583606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJh+bN5w
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-586dfbe4e2fso2954368b6e.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466079; x=1799070879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
        b=XJh+bN5wEIjOs58rmf7Rl7vdEpOlBupj8sucWqnUmhLlBH0FH+c5A1cEYuo3IjmIVV
         03PCrwQY+cFS3kiG+jUs3vh0YVHkbO1ztWTzwvZjyQbJDtIkrppIr4FpqOTt5XlvPdAd
         Zns1lP6J42qhjKGo2JHaJVoCKteXRdAkq6Osw3KVUY4IfOnZPBhAlg5WqKR6IypHbE10
         h4eNyW7JaiY7vNsHbCYncyBl9P6WQ9mGH4vh3It3tCkqmh6u7O6o1O5MlBm2Ax7rxpfr
         V/xDWNYVTPKSkjLgOLWM7OMx0MywF1dp993xUj3n2AeWh6fdVWbk82Kk/99XTYOrBsi1
         ztVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466079; x=1799070879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
        b=2Q94O0PYDSK8Z1UWRckCx0DeuFZ2zuek6Dxtb204UOb+cID9LimwPSHSidSro9dcQm
         DWaiP3xsFP8NUWyg4/jMQauTh0BX9qElG96OjvVOLnl/85cp+YRFfod2gqvQqwdD3RFc
         aPDaub42e4beHgBOETEZpiEEXPEyaEdYxIhhNXT31WY8+J7eE0vdyRWBqDQUur8GVK0y
         WBYtsZba1HyVWKh7/b2vwDCI0gKiwFnD6Wdb16NNe7E2Kbgsg+6P81DVrFouC4AanbeU
         ajde23g4dESfY1wsLWT0SIn/Y9RuUpm6WzGm0Zfkv3ZJbRRHb4G6RfmP0zU1qhIuoINA
         2bUg==
X-Gm-Message-State: AB4q+uGZih6RtkQ0b2EuPUifn1jkmI+wNNvD4XcRbnEo0fzVbZiyHo+1
	8lbXcPIMbvKPfJc/Bs7IQ7+rlc0XpOI3ffZh8SGWYTqwhUhYeAEvSJODeCrSB7bEYKY=
X-Gm-Gg: AZFdTZeXVvD+1/kW26FlAMO0l4osHducGyDpxIEU9lUQguuTHz0I/vZMWJps1S/6no5
	GjIQc83Q/8lbwSECQXF2s4lu/XfdJD1fJNzf0196dKY49mrf7YGw8ufwZf5O0jV6NuLEaRhPDml
	/iqufrygZQ1Bgyj5w6JQkaGLgOy0roargtmUKGlzncSpi37LJxm6/mAnd4RVa+ZHXebUFnxuDYX
	07aDs1QthixL0lQsuCP7t82Ivy3ymUatuZKuVkldGMS4Y4L4HW6xTzZ6bRrGdlfH65QdVXSIs0d
	GC5sYSuN6S/vCcaSIN0NAqEJTm2GmB8U6nV66vqAs78tkUMg6JjoaYxcu0elb02XHbGb0sD0j8h
	nWN0aob8KU1jK/H1Eosg/fymPG0L7Q2vHExayRU6dFvJh5z4niTDQfi2+sRpCBVR7XiRhvvugvg
	sjY5ukzKKh1jNa0yahUiR89LC5VuNsXkT8i9nJApYGjLeLLWiXdtAFpUJ+dL04fPKe2GT42QwIa
	r3uVL3Wrz9eZ9ARSnUV+51UIZ7VSaBoN3gkJ/22uzNGXZMDAxvW9+d6kJ09q83YvCi/JfLvrQuW
	VSrmh1PDJiQM9VMWfw4OP8ZWWQPsIlXm3yYHNgT+0M88xzZZC/UQvaIF6SWl0w/hmOXkwfk/5NT
	OA6YnNLqnwNIKp49e772pEtf5+NbfolDlfbyXyfeFWERiy/je9BX7/+jPQ+d+zTRG+P3+UnVpEV
	yMwzpLtp1iE+LCWgYVALHAEIt2fcmkKUUVr63B3CA=
X-Received: by 2002:a05:6808:5093:b0:594:f22d:8986 with SMTP id 5614622812f47-594f22d8b45mr980802b6e.54.1798466079582;
        Mon, 28 Dec 2026 05:54:39 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:39 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	Josef Bacik <josef@bacik.io>
Subject: [PATCH 6.12.y 13/15] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Mon, 28 Dec 2026 21:53:21 +0800
Message-ID: <20261228135323.3014430-14-tom.leiming@gmail.com>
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

[ Upstream commit 6e20d7392e86ea14c6a3e20a83cce9c2220106ec ]

On a recoverable device, STOP_DEV quiesces the queue and waits, with
ub->mutex held, until no request is started.

On a device with volatile cache but no FUA, a FUA write is done as the
data, then a post-flush. Without I/O scheduler, the write keeps its tag
after ublk ends the data, and stays MQ_RQ_IN_FLIGHT, since ublk doesn't
end it through blk_mq_complete_request(). The post-flush can't be
dispatched while the queue is quiesced, so STOP_DEV hangs for ever:

  kublk add -t loop -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=w --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=60 &
  kublk stop -n 0

Mark a request complete before ending it, as blk_mq_complete_request()
does, and wait only for the requests in flight. A batched request has
no ->end_io, so it is never a flush data request. This also keeps the
timeout handler, which kills the server of an unprivileged device, off
such a write.

[ Ming: 6.12.y has no batched completion of requests, so there is
  only the __blk_mq_end_request() call. ]

Fixes: bbae8d1f526b ("ublk_drv: consider recovery feature in aborting mechanism")
Cc: stable@vger.kernel.org
Suggested-by: Josef Bacik <josef@bacik.io>
Reported-by: Josef Bacik <josef@bacik.io>
Closes: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/7c2c48e8129e8b2287a6df88830c87f14862137d.1797605771.git.tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index e92c559bf059..bcfe09372369 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1046,8 +1046,14 @@ static inline bool ubq_daemon_is_dying(struct ublk_queue *ubq)
 	return ubq->ubq_daemon->flags & PF_EXITING;
 }
 
+/*
+ * Mark the request complete before ending it, as blk_mq_complete_request()
+ * does: a flush data request isn't freed here but waits for its post-flush,
+ * and mustn't look in flight meanwhile.
+ */
 static void ublk_end_request(struct request *req, blk_status_t error)
 {
+	blk_mq_set_request_complete(req);
 	local_bh_disable();
 	blk_mq_end_request(req, error);
 	local_bh_enable();
@@ -1120,10 +1126,13 @@ static inline void __ublk_complete_rq(struct request *req)
 	local_bh_disable();
 	requeue = blk_update_request(req, BLK_STS_OK, io->res);
 	local_bh_enable();
-	if (requeue)
+	if (requeue) {
 		blk_mq_requeue_request(req, true);
-	else
+	} else {
+		/* see ublk_end_request() */
+		blk_mq_set_request_complete(req);
 		__blk_mq_end_request(req, BLK_STS_OK);
+	}
 
 	return;
 exit:
@@ -1712,7 +1721,8 @@ static bool ublk_check_inflight_rq(struct request *rq, void *data)
 {
 	bool *idle = data;
 
-	if (blk_mq_request_started(rq)) {
+	/* see ublk_end_request(): a completed request may wait for a flush */
+	if (blk_mq_rq_state(rq) == MQ_RQ_IN_FLIGHT) {
 		*idle = false;
 		return false;
 	}
-- 
2.56.1

