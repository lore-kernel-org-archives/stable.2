Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606993;
	b=Reis02bSrxjuIZqfuwXIJ4KA6TOKvg1sRhQQN/5Ga+SaUmiN1yVaUElicpuUNcD0btS0
	 NfQvoWUoVXLVAhTihK4+4ve4hhCoUF05RDak8UCskVU2L3H06TXNw8pI8CkuZFMxTsNtv
	 iCFHPm4dcGwpMC9lOrs0SNVLEwjI/TZjQu07W9aRrCUYm+t0JkhPC8PMXmfyVsF1svGiu
	 HdorJN6t8xk69cLezylBH5ulYDlY+Dm6W2l+7IhVUVvNZzQZpY3cszjgYymuwAOO43NrR
	 BGONYwK20ZkRjlvmTmwnJD3JYR5gvJ41f0riQS2+QR1x5Pp9UUO7/MG2A15xTzQfq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
	b=nk+owEl8ScKjJnel7WK1krevXnwZJGOcy5YTLzh+7knKRe0gLqg/lYCatGPAJ6Wwjd9m
	 vCNvP6CvsoqvBoglGLdq2EaxG1gOvcC8GPW7uMIs9vQSqnD/dW9cOpXC84AdzshWumk+q
	 HNeT9LjkYWiIMHCxMNtYJvjkIpLZ9YXnUN3PT2NC7CSKvFaUmhGQO2U/jfGIFUKhIYvu7
	 hsFc3zYcQhxW3hpUNgo6Z6beMym9inralpKrEKKwReFplGN2jIchZ8Fw0l/fa2vKy9lEc
	 dguOYI5lsfeo4CGukVMeQpa+EiOyPc7BzEP5ig1H5X1Xop3N0ptT9UaFBTyJSXP90rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gy8t/Iyr";
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E19606A690
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E19606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gy8t/Iyr
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8650c6922d4so776343a34.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606990; x=1798211790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
        b=gy8t/IyrfPlXjao16O2U7ABqUzJUmYLCZQHCMaoZASSOmmKGilPyn8NJKCR23TKr+T
         bG0eCAOVGoO7duAwikNlIHWeL/ECh7rq6cuf1hBYUy2fyeMWdGWMM5OGpV+rK4lrbGZf
         +0+2mUjgm3O/0GLNKbvGJjALOblgyy/K8H/o4ft12f4/c9G8thWLZwhUXMRy2++NtutH
         ECAgfbf7TDbrgqffwAHVqQvB+tAr3hQFj1HOxwD2ZJ/P3XjhGPvrJO+MIq4Ku+wUJXPk
         e7l/5lDSQuIlOmx/oQcrWcbq0a6IqVLVWFCl0xrnGSFYibpciSQQzfItcU586I3CC7UO
         9wJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606990; x=1798211790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
        b=iUqkehUSkGU7VMFm4OQL6fW+9ASSOrPLp0roFMtY+ac8rhAI+3Q3JH/H6SgitKn82d
         03rfB+sPu008bKnh5nh9tjSd5Psvo8ey/ed/9CW+XHUFGxY9+2o+Y5uF6Pdl8RbGv6+9
         ZKvFx9G83RNznxE9/4Smr0wNhD6rUzKdfzq5b/Kl2VPlQbuDcGWg3WGtan8CaKsB4bHD
         shE5lLtHMkov4HLpt0LcLdIZhKVOQvOwXs4nF8AKM69FKDAuims1iSku7Ig/ZCyfyf7U
         99EJFY2PBPCFVshcVscdoNvh7MTKJEycpSGy7SMNjpBqJkwsm+kgy55eQWsOWbtDSxvT
         z83A==
X-Forwarded-Encrypted: i=1; AL+hErF8Hq/0/EhpHJddmqHhrq3u+y64bz0CNNProxssmLS99Z0P0awxPdZ3r5M0qiz0DQkFeygDdgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgtX9Rwh9sY2oARrmQKg9sJ8huCOp4ue05+drB+0cvHrWmRRL2
	T7AplQJA4vzYaG89HXIyTOiU4JinaRcQzHJsoiL51ttQqISY6B1sXds3+vTGVrimUjB4+w==
X-Gm-Gg: AZFdTZfweFLDXk7pxudrn51JiA5qk5irwIzU3NtnJ2z3gKJLuIvdE/cPh3Ru4oro64H
	uLcCq0kVBwTUaFL/DNuvtKS8ZAZfj3VGfFlQe8e7V7AJPRZli07+QIRyCnSs4kv+1DLQJsZJ2z3
	05qlHXYkhjEGtw4swDDSstvUh52jvQrOBESCJWRBDMatzm6KMFrml6cyzjoCskkfXx87T6H4YdH
	wCEvvI+qEWVdaM5WccHhQDyEYwPk90zLXZ9eMuU297UQ+TB8Qu0388pKNPuuoYzIxHuKGrC65XP
	lzPFjl5Kmal+3OBBhHAKp2o1CP1YOeRjx8wnfz/4fr2H/vSnuLfbRKAORm6/Xi6JKdpLb++P2ad
	Q/7Y6haOYC4mQYj2kx06LXCsE1R3LrZ2cBe6H9pMmYCWjHlUJRQKN6haV90h8Fk3BsgoFcPEr2Z
	MbU1sQqAlxK5ID7GydJuqA7e0rs74R/OkOi7L+bJbGYyENV3NnbJ7QH7rhdEqBGZnSpn1AjoTJw
	2ZzOIwnriR0vekOyiyncch+n9rHgtnlxmub2A2w2MqB2966MijGOnyYHoapGWYeqLpPht4z1/bQ
	Qla3PhQ3Jjj86QpvW9omXUM177RsHZbrR8yGf3QtQ9Jc55WpNrgZiqlUqtt4d3QYAc8leGhI3Mc
	d0zlxmiYGoUEnyHsRuOUKZLPc+dagmvFYb54rnDoCNDUDIGojJpnRD/0L8ELKgS5ViagWTuMnA3
	RPrDqy6FJrMisErvDZmQaEPGAe9vLexJSrktl/Q4bVrDYe6paf/wLczXIh8AkC
X-Received: by 2002:a05:6830:2e02:b0:864:4f11:4e35 with SMTP id 46e09a7af769-866303f8ec8mr4374054a34.14.1797606990184;
        Fri, 18 Dec 2026 07:16:30 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:29 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/7] ublk: don't skip a completed flush data request in ublk_cancel_cmd()
Date: Fri, 18 Dec 2026 16:24:34 +0100
Message-ID: <9172bc9fe8c44aecff68be1e6528be57c880ee58.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

ublk_cancel_cmd() doesn't cancel a command whose request is started,
because task work may be queued for it. A flush data request stays
started after ublk ends it, while it waits for its post-flush, and
ublk server can fetch its tag again meanwhile. The cancel callback
then skips that command each time io_uring retries.

So killing ublk server while emulated FUA writes are running hangs for
ever: the commands of these tags are never canceled, ublk char device
isn't released, the requests owned by the dead server aren't aborted,
and the post-flush isn't issued while flush data requests are in
flight:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of ublk server>

No task work can be queued for a request which ublk has ended, and
such a request is MQ_RQ_COMPLETE since the previous patch. Skip the
command only if its request is in flight.

Fixes: f40139fde527 ("ublk: fix race between io_uring_cmd_complete_in_task and ublk_cancel_cmd")
Cc: stable@vger.kernel.org
Reported-by: Jens Axboe <axboe@kernel.dk>
Closes: https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d3459f11c695..6a39464c275b 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2879,17 +2879,20 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 		return;
 
 	/*
-	 * Don't try to cancel this command if the request is started for
+	 * Don't try to cancel this command if the request is in flight for
 	 * avoiding race between io_uring_cmd_done() and
 	 * io_uring_cmd_complete_in_task().
 	 *
-	 * Either the started request will be aborted via __ublk_abort_rq(),
-	 * then this uring_cmd is canceled next time, or it will be done in
+	 * Either the request will be aborted via __ublk_abort_rq(), then
+	 * this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * A completed request isn't in the way: ublk has ended it, and it
+	 * may wait for a post-flush while this command is fetched again.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
-- 
2.56.1

